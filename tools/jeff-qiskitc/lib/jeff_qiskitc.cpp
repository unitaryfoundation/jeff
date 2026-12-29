#include "jeff_qiskitc.h"

#include "capnp/jeff.capnp.h"
#include "circuit_converter.h"
#include "error.h"
#include "gate_converter.h"
#include "jeff_qiskitc_version.h"
#include "value_map.h"

#include <capnp/common.h>
#include <capnp/message.h>
#include <capnp/serialize.h>
#include <kj/array.h>
#include <kj/io.h>
#include <qiskit.h>

#ifdef __APPLE__
#include <sys/fcntl.h>
#else
#include <fcntl.h>
#endif

#include <cerrno>
#include <cstddef>
#include <cstdint>
#include <cstring>
#include <deque>
#include <optional>
#include <string>
#include <vector>

QkCircuit* jeffToQiskitC(jeff::Module::Reader mod) {
    jeff::Function::Reader fn = mod.getFunctions()[mod.getEntrypoint()];
    jeff::Function::Definition::Reader def = fn.getDefinition();
    jeff::Region::Reader body = def.getBody();

    jeff_to_qiskit::ValueMap values(def.getValues().size());

    uint32_t numQubits = 0;
    jeff_to_qiskit::walkJeffOps(body, [&](jeff::Op::Reader op) {
        numQubits += jeff_to_qiskit::Op(op).resourceCount().qubits;
    });
    uint32_t numClbits = jeff_to_qiskit::assignClbits(def, values);

    QkCircuit* circuit = qk_circuit_new(numQubits, numClbits);

    jeff_to_qiskit::walkJeffOps(
        body, [&](jeff::Op::Reader op) { jeff_to_qiskit::Op(op).build(circuit, values); });

    return circuit;
}

namespace {
kj::AutoCloseFd openFile(const std::string& path, int flags, const char* context) {
    // POSIX open takes the creation mode as a variadic argument.
    // NOLINTNEXTLINE(cppcoreguidelines-pro-type-vararg)
    const int fd = open(path.c_str(), flags, 0644);
    if (fd < 0) {
        jeff_qiskitc::fail("{}: failed to open \"{}\": {}", context, path, std::strerror(errno));
    }
    return kj::AutoCloseFd(fd);
}

void buildQiskitCToJeffMessage(const QkCircuit* circuit, capnp::MessageBuilder& message) {
    uint32_t numQubits = qk_circuit_num_qubits(circuit);
    uint32_t numClbits = qk_circuit_num_clbits(circuit);
    size_t numInstructions = qk_circuit_num_instructions(circuit);

    std::deque<qiskit_to_jeff::Op> ops;
    std::vector<bool> measured(numClbits, false);

    uint32_t numValues = numQubits; // one alloc-produced Value per qubit
    uint32_t numOps = numQubits;    // one alloc Op per qubit
    for (size_t i = 0; i < numInstructions; i++) {
        qiskit_to_jeff::Op& op = ops.emplace_back(circuit, i);
        numValues += op.numJeffValues();
        numOps += op.numJeffOps();
        if (std::optional<uint32_t> clbit = op.measuredClbit()) {
            measured.at(*clbit) = true;
        }
    }

    // A clbit no measurement writes still needs an int(1) value among the targets.
    std::vector<uint32_t> unmeasuredClbits;
    for (uint32_t c = 0; c < numClbits; c++) {
        if (!measured[c]) {
            unmeasuredClbits.push_back(c);
        }
    }
    numValues += static_cast<uint32_t>(unmeasuredClbits.size());
    numOps += static_cast<uint32_t>(unmeasuredClbits.size());

    QkParam* globalPhaseParam = qk_circuit_global_phase(circuit);
    double globalPhase = qiskit_to_jeff::readParam(globalPhaseParam, "qiskitCToJeff: global phase");
    qk_param_free(globalPhaseParam);
    if (globalPhase != 0.0) {
        numValues += qiskit_to_jeff::GlobalPhaseOp::numJeffValues();
        numOps += qiskit_to_jeff::GlobalPhaseOp::numJeffOps();
    }

    jeff::Module::Builder mod = message.initRoot<jeff::Module>();
    mod.setVersion(jeff::SCHEMA_VERSION_MAJOR);
    mod.setVersionMinor(jeff::SCHEMA_VERSION_MINOR);
    mod.setVersionPatch(jeff::SCHEMA_VERSION_PATCH);
    mod.setEntrypoint(0);
    mod.setTool(JEFF_QISKITC_TOOL_NAME);
    mod.setToolVersion(JEFF_QISKITC_VERSION);
    mod.initStrings(1).set(0, "from_qkcircuit");

    jeff::Function::Builder fn = mod.initFunctions(1)[0];
    fn.setName(0);
    jeff::Function::Definition::Builder def = fn.initDefinition();

    jeff::Region::Builder body = def.initBody();
    body.initSources(0);
    auto operations = body.initOperations(numOps);

    auto valuesList = def.initValues(numValues);
    qiskit_to_jeff::ValueMap valueMap(valuesList, numQubits, numClbits);

    uint32_t opIdx = 0;
    for (uint32_t q = 0; q < numQubits; q++) {
        qiskit_to_jeff::AllocOp(q).build(operations[opIdx++], valueMap);
    }
    for (uint32_t c : unmeasuredClbits) {
        qiskit_to_jeff::ClbitInitOp(c).build(operations[opIdx++], valueMap);
    }
    if (globalPhase != 0.0) {
        qiskit_to_jeff::GlobalPhaseOp(globalPhase).build(operations, opIdx, valueMap);
        opIdx += qiskit_to_jeff::GlobalPhaseOp::numJeffOps();
    }

    for (const qiskit_to_jeff::Op& op : ops) {
        op.build(operations, opIdx, valueMap);
        opIdx += op.numJeffOps();
    }

    std::vector<uint32_t> targets = valueMap.targets();
    body.initTargets(static_cast<unsigned int>(targets.size()));
    for (size_t i = 0; i < targets.size(); i++) {
        body.getTargets().set(i, targets[i]);
    }
}
} // namespace

kj::Array<capnp::word> qiskitCToJeff(const QkCircuit* circuit) {
    capnp::MallocMessageBuilder message;
    buildQiskitCToJeffMessage(circuit, message);
    return capnp::messageToFlatArray(message);
}

QkCircuit* jeffFileToQiskitC(const std::string& path) {
    capnp::StreamFdMessageReader reader{openFile(path, O_RDONLY, "jeffFileToQiskitC")};
    jeff::Module::Reader mod = reader.getRoot<jeff::Module>();
    return jeffToQiskitC(mod);
}

void qiskitCToJeffFile(const QkCircuit* circuit, const std::string& path) {
    capnp::MallocMessageBuilder message;
    buildQiskitCToJeffMessage(circuit, message);

    const auto fd = openFile(path, O_WRONLY | O_CREAT | O_TRUNC, "qiskitCToJeffFile");
    capnp::writeMessageToFd(fd, message);
}
