#include "circuit_converter.h"

#include "capnp/jeff.capnp.h"
#include "error.h"
#include "gate_converter.h"
#include "value_map.h"

#include <capnp/list.h>
#include <qiskit.h>

#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <limits>
#include <optional>
#include <utility>
#include <variant>
#include <vector>

namespace jeff_to_qiskit {

namespace {
constexpr uint32_t UNASSIGNED = std::numeric_limits<uint32_t>::max();

struct Measurement {
    uint32_t qubit;  // Qubit identity, following the qubit through the ops.
    uint32_t result; // The int(1) measurement result value.
};

// The clbit of a measurement after `m` whose result is a target clbit, preferring one on the
// same qubit. That measurement is the clbit's final write, so anything written to the clbit
// before it is overwritten.
uint32_t overwrittenClbit(const std::vector<Measurement>& measurements, size_t m,
                          const std::vector<uint32_t>& targetClbit) {
    for (size_t later = m + 1; later < measurements.size(); later++) {
        if (measurements[later].qubit == measurements[m].qubit &&
            targetClbit.at(measurements[later].result) != UNASSIGNED) {
            return targetClbit.at(measurements[later].result);
        }
    }
    for (size_t later = m + 1; later < measurements.size(); later++) {
        if (targetClbit.at(measurements[later].result) != UNASSIGNED) {
            return targetClbit.at(measurements[later].result);
        }
    }
    return UNASSIGNED;
}
} // namespace

uint32_t assignClbits(jeff::Function::Definition::Reader def, ValueMap& values) {
    jeff::Region::Reader body = def.getBody();
    auto valueTypes = def.getValues();

    // The int(1) targets, in order, are the circuit's clbits.
    std::vector<uint32_t> targetClbit(valueTypes.size(), UNASSIGNED);
    uint32_t numClbits = 0;
    for (uint32_t value : body.getTargets()) {
        auto type = valueTypes[value].getType();
        if (!type.isInt() || type.getInt() != 1) {
            continue;
        }
        if (targetClbit.at(value) != UNASSIGNED) {
            jeff_qiskitc::fail("jeff_to_qiskit::assignClbits: int(1) value {} is returned more "
                               "than once, but a measurement can only write one clbit",
                               value);
        }
        targetClbit.at(value) = numClbits++;
    }

    // Follow each qubit through the ops: a qubit output takes the identity of the input at the
    // same position, which holds for every qubit op the converter supports.
    std::vector<uint32_t> qubitId(valueTypes.size(), UNASSIGNED);
    uint32_t numQubits = 0;
    std::vector<Measurement> measurements;
    for (jeff::Op::Reader op : body.getOperations()) {
        auto instr = op.getInstruction();
        auto inputs = op.getInputs();
        auto outputs = op.getOutputs();

        if (instr.isInt() && instr.getInt().isConst1() && instr.getInt().getConst1() &&
            targetClbit.at(outputs[0]) != UNASSIGNED) {
            jeff_qiskitc::fail("jeff_to_qiskit::assignClbits: a clbit returned as the constant 1 "
                               "has no Qiskit equivalent");
        }

        if (instr.isQubit() && instr.getQubit().isAlloc()) {
            qubitId.at(outputs[0]) = numQubits++;
            continue;
        }
        for (uint32_t i = 0; i < outputs.size() && i < inputs.size(); i++) {
            if (qubitId.at(inputs[i]) != UNASSIGNED) {
                qubitId.at(outputs[i]) = qubitId.at(inputs[i]);
            }
        }
        if (instr.isQubit() && instr.getQubit().isMeasureNd()) {
            measurements.push_back({.qubit = qubitId.at(inputs[0]), .result = outputs[1]});
        }
    }

    for (size_t m = 0; m < measurements.size(); m++) {
        uint32_t clbit = targetClbit.at(measurements[m].result);
        if (clbit == UNASSIGNED) {
            clbit = overwrittenClbit(measurements, m, targetClbit);
        }
        if (clbit == UNASSIGNED) {
            clbit = numClbits++;
        }
        values.recordClbit(measurements[m].result, clbit);
    }

    return numClbits;
}

GateOp::GateOp(jeff::Op::Reader jeffOp) : sourceOp(jeffOp) {}

void GateOp::build(QkCircuit* circuit, ValueMap& values) const {
    auto qubitGate = sourceOp.getInstruction().getQubit().getGate();
    QubitGate gate(qubitGate);

    uint32_t numQubits = 0;
    uint32_t numParams = 0;
    gate.operandCounts(&numQubits, &numParams);

    auto inputs = sourceOp.getInputs();
    std::vector<uint32_t> qubits;
    qubits.reserve(numQubits);
    for (uint32_t i = 0; i < numQubits; i++) {
        qubits.push_back(values.resolveQubit(inputs[i]));
    }

    std::vector<double> params;
    params.reserve(numParams);
    for (uint32_t i = 0; i < numParams; i++) {
        params.push_back(values.resolveFloat(inputs[numQubits + i]));
    }

    gate.emit(circuit, qubits, std::move(params));

    auto outputs = sourceOp.getOutputs();
    for (uint32_t i = 0; i < qubits.size(); i++) {
        values.recordQubit(outputs[i], qubits[i]);
    }
}

AllocOp::AllocOp(jeff::Op::Reader jeffOp) : sourceOp(jeffOp) {}

void AllocOp::build(QkCircuit* /*unused*/, ValueMap& values) const {
    values.recordQubit(sourceOp.getOutputs()[0], values.allocateQubit());
}

MeasureNdOp::MeasureNdOp(jeff::Op::Reader jeffOp) : sourceOp(jeffOp) {}

void MeasureNdOp::build(QkCircuit* circuit, ValueMap& values) const {
    std::vector<uint32_t> qubits;
    for (uint32_t value : sourceOp.getInputs()) {
        qubits.push_back(values.resolveQubit(value));
    }

    auto outputs = sourceOp.getOutputs();
    qk_circuit_measure(circuit, qubits[0], values.resolveClbit(outputs[1]));

    for (uint32_t i = 0; i < qubits.size(); i++) {
        values.recordQubit(outputs[i], qubits[i]);
    }
}

QubitOp::QubitOp(jeff::Op::Reader jeffOp)
    : operation([&]() -> std::variant<AllocOp, MeasureNdOp, GateOp> {
          auto qubitOp = jeffOp.getInstruction().getQubit();
          if (qubitOp.isAlloc()) {
              return AllocOp(jeffOp);
          }
          if (qubitOp.isMeasureNd()) {
              return MeasureNdOp(jeffOp);
          }
          if (qubitOp.isGate()) {
              return GateOp(jeffOp);
          }
          jeff_qiskitc::fail("QubitOp: unhandled QubitOp kind");
      }()) {}

void QubitOp::build(QkCircuit* circuit, ValueMap& values) const {
    std::visit([&](const auto& op) { op.build(circuit, values); }, operation);
}

ResourceCount QubitOp::resourceCount() const {
    return std::visit([](const auto& op) { return op.resourceCount(); }, operation);
}

FloatOp::FloatOp(jeff::Op::Reader jeffOp) : sourceOp(jeffOp) {}

void FloatOp::build(QkCircuit* /*unused*/, ValueMap& values) const {
    auto floatOp = sourceOp.getInstruction().getFloat();
    double value = 0.0;
    if (floatOp.isConst32()) {
        value = floatOp.getConst32();
    } else if (floatOp.isConst64()) {
        value = floatOp.getConst64();
    } else {
        jeff_qiskitc::fail(
            "FloatOp::build: unhandled FloatOp kind (only const32/const64 are supported)");
    }
    values.recordFloat(sourceOp.getOutputs()[0], value);
}

IntOp::IntOp(jeff::Op::Reader jeffOp) : sourceOp(jeffOp) {}

void IntOp::build(QkCircuit* /*unused*/, ValueMap& /*unused*/) const {
    if (!sourceOp.getInstruction().getInt().isConst1()) {
        jeff_qiskitc::fail("IntOp::build: unhandled IntOp kind (only const1 is supported)");
    }
}

Op::Op(jeff::Op::Reader jeffOp)
    : operation([&]() -> std::variant<QubitOp, FloatOp, IntOp> {
          auto instr = jeffOp.getInstruction();
          if (instr.isQubit()) {
              return QubitOp(jeffOp);
          }
          if (instr.isFloat()) {
              return FloatOp(jeffOp);
          }
          if (instr.isInt()) {
              return IntOp(jeffOp);
          }
          jeff_qiskitc::fail("Op: unhandled instruction kind");
      }()) {}

void Op::build(QkCircuit* circuit, ValueMap& values) const {
    std::visit([&](const auto& op) { op.build(circuit, values); }, operation);
}

ResourceCount Op::resourceCount() const {
    return std::visit([](const auto& op) { return op.resourceCount(); }, operation);
}

} // namespace jeff_to_qiskit

namespace qiskit_to_jeff {

FloatOp::FloatOp(double value) : constant(value) {}

uint32_t FloatOp::build(capnp::List<jeff::Op>::Builder operations, uint32_t opIndex,
                        ValueMap& values) const {
    jeff::Op::Builder op = operations[opIndex];
    op.initInputs(0);
    uint32_t v = values.allocateFloatValue();
    op.initOutputs(1).set(0, v);
    op.getInstruction().initFloat().setConst64(constant);
    return v;
}

AllocOp::AllocOp(uint32_t qubit) : qubitIndex(qubit) {}

void AllocOp::build(jeff::Op::Builder op, ValueMap& values) const {
    op.initInputs(0);
    uint32_t v = values.allocateQubitValue();
    op.initOutputs(1).set(0, v);
    op.getInstruction().initQubit().setAlloc();
    values.recordQubit(qubitIndex, v);
}

GlobalPhaseOp::GlobalPhaseOp(double phase) : globalPhase(phase) {}

void GlobalPhaseOp::build(capnp::List<jeff::Op>::Builder operations, uint32_t opStart,
                          ValueMap& values) const {
    uint32_t phaseValue = FloatOp(globalPhase).build(operations, opStart, values);

    jeff::Op::Builder op = operations[opStart + 1];
    op.initInputs(1).set(0, phaseValue);
    op.initOutputs(0);
    WellKnownGate(QkGate_GlobalPhase).emit(op);
}

ClbitInitOp::ClbitInitOp(uint32_t clbit) : clbitIndex(clbit) {}

void ClbitInitOp::build(jeff::Op::Builder op, ValueMap& values) const {
    op.initInputs(0);
    uint32_t v = values.allocateBitValue();
    op.initOutputs(1).set(0, v);
    op.getInstruction().initInt().setConst1(false);
    values.recordClbit(clbitIndex, v);
}

MeasureNdOp::MeasureNdOp(const QkCircuitInstruction& inst)
    : qubit(*inst.qubits), clbit(*inst.clbits) {}

uint32_t MeasureNdOp::numJeffOps() { return 1; }
uint32_t MeasureNdOp::numJeffValues() { return 2; }

void MeasureNdOp::build(capnp::List<jeff::Op>::Builder operations, uint32_t opStart,
                        ValueMap& values) const {
    jeff::Op::Builder op = operations[opStart];
    op.initInputs(1).set(0, values.resolveQubit(qubit));
    uint32_t qubitValue = values.allocateQubitValue();
    uint32_t clbitValue = values.allocateBitValue();
    op.initOutputs(2);
    op.getOutputs().set(0, qubitValue);
    op.getOutputs().set(1, clbitValue);
    op.getInstruction().initQubit().setMeasureNd();
    values.recordQubit(qubit, qubitValue);
    values.recordClbit(clbit, clbitValue);
}

WellKnownOp::WellKnownOp(const QkCircuitInstruction& inst)
    : qubits(inst.qubits, inst.num_qubits), params(inst.params, inst.num_params), qkGate([&] {
          const auto* qkGateIt = std::ranges::find(GATE_NAMES, inst.name, &GateNameEntry::first);
          if (qkGateIt == GATE_NAMES.end()) {
              jeff_qiskitc::fail("qiskit_to_jeff::WellKnownOp: unrecognized gate name \"{}\"",
                                 inst.name);
          }
          return qkGateIt->second;
      }()) {}

// The gate op and one float constant per parameter, plus a float constant and an r1 on the
// control qubit if the gate has a control-only phase (see WellKnownGate::controlPhase).
uint32_t WellKnownOp::numJeffOps() const {
    WellKnownGate gate(qkGate);
    return gate.numParams() + 1 + (gate.controlPhase(params) != 0.0 ? 2 : 0);
}

uint32_t WellKnownOp::numJeffValues() const {
    WellKnownGate gate(qkGate);
    return gate.numParams() + static_cast<uint32_t>(qubits.size()) +
           (gate.controlPhase(params) != 0.0 ? 2 : 0);
}

void WellKnownOp::build(capnp::List<jeff::Op>::Builder operations, uint32_t opStart,
                        ValueMap& values) const {
    WellKnownGate gate(qkGate);
    uint32_t numParams = gate.numParams();
    const auto numQubits = static_cast<uint32_t>(qubits.size());

    jeff::Op::Builder op = operations[opStart + numParams];

    op.initInputs(numQubits + numParams);
    for (uint32_t i = 0; i < numQubits; i++) {
        op.getInputs().set(i, values.resolveQubit(qubits[i]));
    }

    for (uint32_t i = 0; i < numParams; i++) {
        uint32_t v = FloatOp(readParam(params[i], "qiskit_to_jeff::WellKnownOp::build"))
                         .build(operations, opStart + i, values);
        op.getInputs().set(numQubits + i, v);
    }

    op.initOutputs(numQubits);
    for (uint32_t i = 0; i < numQubits; i++) {
        uint32_t v = values.allocateQubitValue();
        op.getOutputs().set(i, v);
        values.recordQubit(qubits[i], v);
    }

    gate.emit(op);

    double phase = gate.controlPhase(params);
    if (phase == 0.0) {
        return;
    }

    // Qiskit lists the control qubit first.
    uint32_t control = qubits[0];
    uint32_t phaseOp = opStart + numParams + 1;
    uint32_t phaseValue = FloatOp(phase).build(operations, phaseOp, values);

    jeff::Op::Builder r1 = operations[phaseOp + 1];
    r1.initInputs(2);
    r1.getInputs().set(0, values.resolveQubit(control));
    r1.getInputs().set(1, phaseValue);
    uint32_t v = values.allocateQubitValue();
    r1.initOutputs(1).set(0, v);
    values.recordQubit(control, v);
    WellKnownGate(QkGate_Phase).emit(r1);
}

PPROp::PPROp(const QkCircuit* circuit, size_t index, const QkCircuitInstruction& inst)
    : sourceCircuit(circuit), instructionIndex(index), qubits(inst.qubits, inst.num_qubits) {}

uint32_t PPROp::numJeffOps() { return 2; }
uint32_t PPROp::numJeffValues() const { return 1 + static_cast<uint32_t>(qubits.size()); }

void PPROp::build(capnp::List<jeff::Op>::Builder operations, uint32_t opStart,
                  ValueMap& values) const {
    QkPauliProductRotation rotation;
    qk_circuit_inst_pauli_product_rotation(sourceCircuit, instructionIndex, &rotation);
    PauliProductRotationGate gate(rotation);

    uint32_t angleValue = FloatOp(gate.angle()).build(operations, opStart, values);

    jeff::Op::Builder op = operations[opStart + 1];

    op.initInputs(static_cast<unsigned int>(rotation.len) + 1);
    for (size_t i = 0; i < rotation.len; i++) {
        op.getInputs().set(i, values.resolveQubit(qubits[i]));
    }

    op.getInputs().set(rotation.len, angleValue);

    op.initOutputs(static_cast<unsigned int>(rotation.len));
    for (size_t i = 0; i < rotation.len; i++) {
        uint32_t v = values.allocateQubitValue();
        op.getOutputs().set(i, v);
        values.recordQubit(qubits[i], v);
    }

    gate.emit(op);

    qk_pauli_product_rotation_clear(&rotation);
}

Op::Op(const QkCircuit* circuit, size_t index)
    : instruction([&] {
          QkCircuitInstruction i;
          qk_circuit_get_instruction(circuit, index, &i);
          return i;
      }()),
      operation([&]() -> std::variant<WellKnownOp, PPROp, MeasureNdOp> {
          QkOperationKind kind = qk_circuit_instruction_kind(circuit, index);
          if (kind == QkOperationKind_Gate) {
              return WellKnownOp(instruction);
          }
          if (kind == QkOperationKind_PauliProductRotation) {
              return PPROp(circuit, index, instruction);
          }
          if (kind == QkOperationKind_Measure) {
              return MeasureNdOp(instruction);
          }
          jeff_qiskitc::fail("qiskit_to_jeff::Op: unhandled QkOperationKind");
      }()) {}

Op::~Op() { qk_circuit_instruction_clear(&instruction); }

uint32_t Op::numJeffOps() const {
    return std::visit([](const auto& o) { return o.numJeffOps(); }, operation);
}

uint32_t Op::numJeffValues() const {
    return std::visit([](const auto& o) { return o.numJeffValues(); }, operation);
}

void Op::build(capnp::List<jeff::Op>::Builder operations, uint32_t opStart,
               ValueMap& values) const {
    std::visit([&](const auto& o) { o.build(operations, opStart, values); }, operation);
}

std::optional<uint32_t> Op::measuredClbit() const {
    if (std::holds_alternative<MeasureNdOp>(operation)) {
        return *instruction.clbits;
    }
    return std::nullopt;
}

} // namespace qiskit_to_jeff
