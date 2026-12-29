// Tests for both jeff <-> QkCircuit directions (jeffToQiskitC,
// qiskitCToJeff). Each test builds one gate/ppr op directly and checks
// the single result -- no round-tripping through the other direction.
//
// Covers every gate in WELL_KNOWN_GATES/CONTROLLED_GATES plus a
// few Pauli product rotations, one test case per gate.
//
//   cmake --build build --target jeff_qiskitc_tests
//   ./build/tests/jeff_qiskitc_tests
//   --gtest_filter='*WellKnownGateTest*:*PauliProductRotationTest*'

#include "capnp/jeff.capnp.h"
#include "gate_converter.h"
#include "jeff_qiskitc.h"
#include "test_utils.h"

#include <capnp/common.h>
#include <capnp/message.h>
#include <capnp/serialize.h>
#include <gtest/gtest.h>
#include <kj/array.h>
#include <qiskit.h>

#include <algorithm>
#include <cstdint>
#include <functional>
#include <memory>
#include <ostream>
#include <span>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

namespace jeff_qiskitc_test {
namespace {

std::string gateName(QkGate gate) {
    const auto* entry = std::ranges::find(GATE_NAMES, gate, &GateNameEntry::second);
    if (entry == GATE_NAMES.end()) {
        throw std::out_of_range("Unknown Qiskit gate");
    }
    return std::string(entry->first);
}

// Builds a jeff::Module with one function: numQubits qubit allocs, one
// FloatOp.const64 per entry in params, then a single QubitGate op
// (configured by configureGate) consuming all of them.
//
// The returned Reader borrows from `message`, which must outlive it.
jeff::Module::Reader
buildSingleGateModule(capnp::MessageBuilder& message, uint32_t numQubits,
                      const std::vector<double>& params,
                      const std::function<void(jeff::QubitGate::Builder)>& configureGate) {
    auto numFloats = static_cast<uint32_t>(params.size());
    uint32_t numValues = (numQubits * 2) + numFloats;
    uint32_t numOps = numQubits + numFloats + 1;

    jeff::Module::Builder mod = message.initRoot<jeff::Module>();
    mod.setVersion(jeff::SCHEMA_VERSION_MAJOR);
    mod.setVersionMinor(jeff::SCHEMA_VERSION_MINOR);
    mod.setVersionPatch(jeff::SCHEMA_VERSION_PATCH);
    mod.setEntrypoint(0);
    mod.initStrings(1).set(0, "gate_conversion_test");

    jeff::Function::Builder fn = mod.initFunctions(1)[0];
    fn.setName(0);
    jeff::Function::Definition::Builder def = fn.initDefinition();

    auto values = def.initValues(numValues);
    for (uint32_t i = 0; i < numQubits * 2; i++) {
        values[i].initType().setQubit();
    }
    for (uint32_t i = 0; i < numFloats; i++) {
        values[(numQubits * 2) + i].initType().setFloat(jeff::FloatPrecision::FLOAT64);
    }

    jeff::Region::Builder body = def.initBody();
    body.initSources(0);
    body.initTargets(0);
    auto operations = body.initOperations(numOps);

    uint32_t opIdx = 0;
    uint32_t nextValue = 0;

    std::vector<uint32_t> inputQubits(numQubits);
    for (uint32_t q = 0; q < numQubits; q++) {
        jeff::Op::Builder op = operations[opIdx++];
        op.initInputs(0);
        op.initOutputs(1).set(0, nextValue);
        op.getInstruction().initQubit().setAlloc();
        inputQubits[q] = nextValue++;
    }

    std::vector<uint32_t> inputFloats(numFloats);
    for (uint32_t i = 0; i < numFloats; i++) {
        jeff::Op::Builder op = operations[opIdx++];
        op.initInputs(0);
        op.initOutputs(1).set(0, nextValue);
        op.getInstruction().initFloat().setConst64(params[i]);
        inputFloats[i] = nextValue++;
    }

    jeff::Op::Builder gateOp = operations[opIdx++];
    gateOp.initInputs(numQubits + numFloats);
    for (uint32_t q = 0; q < numQubits; q++) {
        gateOp.getInputs().set(q, inputQubits[q]);
    }
    for (uint32_t i = 0; i < numFloats; i++) {
        gateOp.getInputs().set(numQubits + i, inputFloats[i]);
    }

    gateOp.initOutputs(numQubits);
    for (uint32_t q = 0; q < numQubits; q++) {
        gateOp.getOutputs().set(q, nextValue++);
    }

    configureGate(gateOp.getInstruction().initQubit().initGate());

    return mod.asReader();
}

// Builds a QkCircuit with numQubits qubits and one qkGate instruction
// on physical qubits {0..numQubits-1} ({controls..., targets...}).
CircuitPtr buildSingleGateCircuit(QkGate qkGate, uint32_t numQubits,
                                  const std::vector<double>& params) {
    CircuitPtr qc(qk_circuit_new(numQubits, 0));
    std::vector<uint32_t> qubits(numQubits);
    for (uint32_t i = 0; i < numQubits; i++) {
        qubits[i] = i;
    }
    qk_circuit_gate(qc.get(), qkGate, qubits.data(), params.empty() ? nullptr : params.data());
    return qc;
}

// Distinct, nonzero test values.
std::vector<double> testParams(uint32_t numParams) {
    std::vector<double> params(numParams);
    for (uint32_t i = 0; i < numParams; i++) {
        params[i] = 0.5 + i;
    }
    return params;
}

//===--------------------------------------------------------------------===//
// Well-known gates
//===--------------------------------------------------------------------===//

struct GateCase {
    jeff::WellKnownGate wellKnown;
    uint8_t controlQubits;
    QkGate qkGate;
};

// CMake's gtest_discover_tests names each ctest entry after the printed
// parameter, so without this the test names are raw byte dumps.
std::ostream& operator<<(std::ostream& os, const GateCase& gateCase) {
    return os << gateName(gateCase.qkGate) << "_c" << static_cast<uint32_t>(gateCase.controlQubits);
}

class WellKnownGateTest : public ::testing::TestWithParam<GateCase> {};

// Every gate in WELL_KNOWN_GATES uncontrolled, plus every entry of
// CONTROLLED_GATES whose base gate has a jeff WellKnownGate equivalent
// (Sdg, SX, U1, U3, ... don't, so they're left out). CU is also left out:
// it has a parameter jeff's controlled u doesn't, so it has its own tests.
std::vector<GateCase> wellKnownGateCases() {
    std::vector<GateCase> cases;
    cases.reserve(WELL_KNOWN_GATES.size() + CONTROLLED_GATES.size());
    for (const auto& [wellKnown, qkGate] : WELL_KNOWN_GATES) {
        cases.push_back({.wellKnown = wellKnown, .controlQubits = 0, .qkGate = qkGate});
    }
    for (const auto& [key, controlledGate] : CONTROLLED_GATES) {
        if (controlledGate == QkGate_CU) {
            continue;
        }
        const auto& [controlQubits, baseGate] = key;
        const auto* wellKnownIt =
            std::ranges::find(WELL_KNOWN_GATES, baseGate, &WellKnownGateEntry::second);
        if (wellKnownIt == WELL_KNOWN_GATES.end()) {
            continue;
        }
        cases.push_back({
            .wellKnown = wellKnownIt->first,
            .controlQubits = controlQubits,
            .qkGate = controlledGate,
        });
    }
    // Keep test names in alphabetical order.
    std::ranges::sort(cases, [](const GateCase& a, const GateCase& b) {
        return std::make_pair(gateName(a.qkGate), a.controlQubits) <
               std::make_pair(gateName(b.qkGate), b.controlQubits);
    });
    return cases;
}

std::string gateCaseName(const ::testing::TestParamInfo<GateCase>& info) {
    return gateName(info.param.qkGate) + "_c" + std::to_string(info.param.controlQubits);
}

// jeffToQiskitC: a wellKnown gate maps to the expected QkGate, with the
// right name, qubit order, and params. The exception is gphase, which becomes
// the circuit's global phase attribute rather than an instruction.
TEST_P(WellKnownGateTest, JeffToQiskit) {
    const GateCase& gateCase = GetParam();
    const std::string name = gateName(gateCase.qkGate);

    const uint32_t numQubits = qk_gate_num_qubits(gateCase.qkGate);
    const uint32_t numTargets = numQubits - gateCase.controlQubits;
    const std::vector<double> params = testParams(qk_gate_num_params(gateCase.qkGate));

    capnp::MallocMessageBuilder message;
    jeff::Module::Reader mod =
        buildSingleGateModule(message, numQubits, params, [&](jeff::QubitGate::Builder gate) {
            gate.setWellKnown(gateCase.wellKnown);
            gate.setControlQubits(gateCase.controlQubits);
            gate.setAdjoint(false);
            gate.setPower(1);
        });

    const CircuitPtr circuit(jeffToQiskitC(mod));

    EXPECT_EQ(qk_circuit_num_qubits(circuit.get()), numQubits);

    if (gateCase.qkGate == QkGate_GlobalPhase) {
        EXPECT_EQ(qk_circuit_num_instructions(circuit.get()), 0U);
        expectSamePhase(globalPhaseOf(circuit.get()), params[0]);
        return;
    }

    ASSERT_EQ(qk_circuit_num_instructions(circuit.get()), 1U);

    const ScopedInstruction inst(circuit.get(), 0);
    EXPECT_EQ(std::string(inst.name()), name);
    ASSERT_EQ(inst.qubits().size(), numQubits);

    // jeff orders qubits {targets..., controls...}; Qiskit wants
    // {controls..., targets...}.
    for (uint32_t i = 0; i < gateCase.controlQubits; i++) {
        EXPECT_EQ(inst.qubits()[i], numTargets + i) << "control " << i;
    }
    for (uint32_t i = 0; i < numTargets; i++) {
        EXPECT_EQ(inst.qubits()[gateCase.controlQubits + i], i) << "target " << i;
    }

    ASSERT_EQ(inst.params().size(), params.size());
    for (uint32_t i = 0; i < params.size(); i++) {
        EXPECT_EQ(qk_param_as_real(inst.params()[i]), params[i]) << "param " << i;
    }
}

// qiskitCToJeff: a QkGate produces the expected wellKnown value, with the
// alloc/const64/gate ops in the right slots and order.
TEST_P(WellKnownGateTest, QiskitToJeff) {
    const GateCase& gateCase = GetParam();

    const uint32_t numQubits = qk_gate_num_qubits(gateCase.qkGate);
    const uint32_t numTargets = numQubits - gateCase.controlQubits;
    const std::vector<double> params = testParams(qk_gate_num_params(gateCase.qkGate));
    const auto numParams = static_cast<uint32_t>(params.size());

    const CircuitPtr circuit = buildSingleGateCircuit(gateCase.qkGate, numQubits, params);
    kj::Array<capnp::word> serialized = qiskitCToJeff(circuit.get());

    capnp::FlatArrayMessageReader reader(serialized.asPtr());
    jeff::Module::Reader mod = reader.getRoot<jeff::Module>();

    auto operations = mod.getFunctions()[0].getDefinition().getBody().getOperations();
    ASSERT_EQ(operations.size(), numQubits + numParams + 1) << "allocs + param consts + gate";

    // operations[0..numQubits) are the qubit allocs, output q = physical qubit q.
    std::vector<uint32_t> qubitValues(numQubits);
    for (uint32_t q = 0; q < numQubits; q++) {
        qubitValues[q] = operations[q].getOutputs()[0];
    }

    std::vector<uint32_t> floatValues(numParams);
    for (uint32_t i = 0; i < numParams; i++) {
        SCOPED_TRACE("param " + std::to_string(i));
        jeff::Op::Reader op = operations[numQubits + i];
        floatValues[i] = op.getOutputs()[0];
        auto instr = op.getInstruction();
        ASSERT_TRUE(instr.isFloat());
        ASSERT_TRUE(instr.getFloat().isConst64());
        EXPECT_EQ(instr.getFloat().getConst64(), params[i]);
    }

    jeff::Op::Reader gateOp = operations[numQubits + numParams];
    auto instr = gateOp.getInstruction();
    ASSERT_TRUE(instr.isQubit());
    ASSERT_TRUE(instr.getQubit().isGate());

    jeff::QubitGate::Reader gate = instr.getQubit().getGate();
    ASSERT_TRUE(gate.isWellKnown());
    EXPECT_EQ(gate.getWellKnown(), gateCase.wellKnown);
    EXPECT_EQ(gate.getControlQubits(), gateCase.controlQubits);
    EXPECT_FALSE(gate.getAdjoint());
    EXPECT_EQ(gate.getPower(), 1);

    auto inputs = gateOp.getInputs();
    ASSERT_EQ(inputs.size(), numQubits + numParams);

    // Qiskit built {controls..., targets...}; jeff wants {targets..., controls...}.
    for (uint32_t i = 0; i < numTargets; i++) {
        EXPECT_EQ(inputs[i], qubitValues[gateCase.controlQubits + i]) << "target " << i;
    }
    for (uint32_t i = 0; i < gateCase.controlQubits; i++) {
        EXPECT_EQ(inputs[numTargets + i], qubitValues[i]) << "control " << i;
    }
    for (uint32_t i = 0; i < numParams; i++) {
        EXPECT_EQ(inputs[numQubits + i], floatValues[i]) << "float input " << i;
    }
}

INSTANTIATE_TEST_SUITE_P(Gates, WellKnownGateTest, ::testing::ValuesIn(wellKnownGateCases()),
                         gateCaseName);

//===--------------------------------------------------------------------===//
// Pauli product rotations
//===--------------------------------------------------------------------===//

// jeff's ppr is exp(iθP) (impl/capnp/jeff.capnp) and Qiskit's is exp(-iθ/2·P)
// (qiskit/circuit/library/generalized_gates/pauli_product_rotation.py), so the same rotation
// has θ_qiskit = -2·θ_jeff.
double jeffToQiskitAngle(double jeffAngle) { return -2.0 * jeffAngle; }

// Both angles are spelled out so each case states the convention on its own; the tests also
// check every case against jeffToQiskitAngle to catch typos in the table.
struct PprCase {
    std::string label;
    std::vector<jeff::Pauli> pauliString;
    double jeffAngle;
    double qiskitAngle;
};

std::ostream& operator<<(std::ostream& os, const PprCase& pprCase) { return os << pprCase.label; }

class PauliProductRotationTest : public ::testing::TestWithParam<PprCase> {};

void pauliToZx(jeff::Pauli pauli, bool* z, bool* x) {
    switch (pauli) {
    case jeff::Pauli::I:
        *z = false;
        *x = false;
        break;
    case jeff::Pauli::X:
        *z = false;
        *x = true;
        break;
    case jeff::Pauli::Z:
        *z = true;
        *x = false;
        break;
    case jeff::Pauli::Y:
        *z = true;
        *x = true;
        break;
    }
}

// jeffToQiskitC: a ppr gate produces a matching QkPauliProductRotation.
TEST_P(PauliProductRotationTest, JeffToQiskit) {
    const PprCase& pprCase = GetParam();
    ASSERT_DOUBLE_EQ(pprCase.qiskitAngle, jeffToQiskitAngle(pprCase.jeffAngle))
        << "test case angles disagree with the convention";
    const auto numQubits = static_cast<uint32_t>(pprCase.pauliString.size());

    capnp::MallocMessageBuilder message;
    jeff::Module::Reader mod = buildSingleGateModule(
        message, numQubits, {pprCase.jeffAngle}, [&](jeff::QubitGate::Builder gate) {
            auto pauliList = gate.initPpr().initPauliString(numQubits);
            for (uint32_t i = 0; i < numQubits; i++) {
                pauliList.set(i, pprCase.pauliString[i]);
            }
            gate.setControlQubits(0);
            gate.setAdjoint(false);
            gate.setPower(1);
        });

    const CircuitPtr circuit(jeffToQiskitC(mod));

    ASSERT_EQ(qk_circuit_num_instructions(circuit.get()), 1U);
    ASSERT_EQ(qk_circuit_instruction_kind(circuit.get(), 0), QkOperationKind_PauliProductRotation);

    QkPauliProductRotation rotation;
    qk_circuit_inst_pauli_product_rotation(circuit.get(), 0, &rotation);

    EXPECT_EQ(rotation.len, numQubits);
    const std::span z(rotation.z, rotation.len);
    const std::span x(rotation.x, rotation.len);
    for (uint32_t i = 0; i < numQubits && i < rotation.len; i++) {
        bool expectedZ = false;
        bool expectedX = false;
        pauliToZx(pprCase.pauliString[i], &expectedZ, &expectedX);
        EXPECT_EQ(z[i], expectedZ) << "z[" << i << "]";
        EXPECT_EQ(x[i], expectedX) << "x[" << i << "]";
    }
    EXPECT_DOUBLE_EQ(qk_param_as_real(rotation.angle), pprCase.qiskitAngle);

    qk_pauli_product_rotation_clear(&rotation);
}

// qiskitCToJeff: a QkPauliProductRotation produces a matching ppr gate op.
TEST_P(PauliProductRotationTest, QiskitToJeff) {
    const PprCase& pprCase = GetParam();
    ASSERT_DOUBLE_EQ(pprCase.qiskitAngle, jeffToQiskitAngle(pprCase.jeffAngle))
        << "test case angles disagree with the convention";
    const auto numQubits = static_cast<uint32_t>(pprCase.pauliString.size());

    auto z = kj::heapArray<bool>(numQubits);
    auto x = kj::heapArray<bool>(numQubits);
    for (uint32_t i = 0; i < numQubits; i++) {
        pauliToZx(pprCase.pauliString[i], &z[i], &x[i]);
    }
    std::unique_ptr<QkParam, decltype(&qk_param_free)> angleParam(
        qk_param_from_double(pprCase.qiskitAngle), qk_param_free);
    QkPauliProductRotation rotation{
        .z = z.begin(),
        .x = x.begin(),
        .len = numQubits,
        .angle = angleParam.get(),
    };

    CircuitPtr circuit(qk_circuit_new(numQubits, 0));
    std::vector<uint32_t> qubits(numQubits);
    for (uint32_t i = 0; i < numQubits; i++) {
        qubits[i] = i;
    }
    qk_circuit_pauli_product_rotation(circuit.get(), &rotation, qubits.data());

    kj::Array<capnp::word> serialized = qiskitCToJeff(circuit.get());

    capnp::FlatArrayMessageReader reader(serialized.asPtr());
    jeff::Module::Reader mod = reader.getRoot<jeff::Module>();

    auto operations = mod.getFunctions()[0].getDefinition().getBody().getOperations();
    ASSERT_EQ(operations.size(), numQubits + 2) << "allocs + angle const + ppr gate";

    std::vector<uint32_t> qubitValues(numQubits);
    for (uint32_t q = 0; q < numQubits; q++) {
        qubitValues[q] = operations[q].getOutputs()[0];
    }

    jeff::Op::Reader angleOp = operations[numQubits];
    auto angleInstr = angleOp.getInstruction();
    ASSERT_TRUE(angleInstr.isFloat());
    ASSERT_TRUE(angleInstr.getFloat().isConst64());
    EXPECT_DOUBLE_EQ(angleInstr.getFloat().getConst64(), pprCase.jeffAngle);
    const uint32_t angleValue = angleOp.getOutputs()[0];

    jeff::Op::Reader gateOp = operations[numQubits + 1];
    auto instr = gateOp.getInstruction();
    ASSERT_TRUE(instr.isQubit());
    ASSERT_TRUE(instr.getQubit().isGate());

    jeff::QubitGate::Reader gate = instr.getQubit().getGate();
    ASSERT_TRUE(gate.isPpr());
    EXPECT_EQ(gate.getControlQubits(), 0);
    EXPECT_FALSE(gate.getAdjoint());
    EXPECT_EQ(gate.getPower(), 1);

    auto resultPauli = gate.getPpr().getPauliString();
    ASSERT_EQ(resultPauli.size(), numQubits);
    for (uint32_t i = 0; i < numQubits; i++) {
        EXPECT_EQ(resultPauli[i], pprCase.pauliString[i]) << "pauliString[" << i << "]";
    }

    auto inputs = gateOp.getInputs();
    ASSERT_EQ(inputs.size(), numQubits + 1);
    for (uint32_t i = 0; i < numQubits; i++) {
        EXPECT_EQ(inputs[i], qubitValues[i]) << "qubit input " << i;
    }
    EXPECT_EQ(inputs[numQubits], angleValue) << "angle input";
}

INSTANTIATE_TEST_SUITE_P(
    Rotations, PauliProductRotationTest,
    ::testing::Values(PprCase{"III", {jeff::Pauli::I, jeff::Pauli::I, jeff::Pauli::I}, 0.7, -1.4},
                      PprCase{"IXX", {jeff::Pauli::I, jeff::Pauli::X, jeff::Pauli::X}, 1.1, -2.2},
                      PprCase{"IXZ", {jeff::Pauli::I, jeff::Pauli::X, jeff::Pauli::Z}, -0.3, 0.6},
                      PprCase{"IIY", {jeff::Pauli::I, jeff::Pauli::I, jeff::Pauli::Y}, 2.4, -4.8}),
    [](const ::testing::TestParamInfo<PprCase>& info) { return info.param.label; });

//===--------------------------------------------------------------------===//
// Adjoint gates
//===--------------------------------------------------------------------===//

struct AdjointCase {
    std::string label;
    jeff::WellKnownGate wellKnown;
    uint8_t controlQubits;
    QkGate expectedGate;
    std::vector<double> params;
    std::vector<double> expectedParams;
};

std::ostream& operator<<(std::ostream& os, const AdjointCase& adjointCase) {
    return os << adjointCase.label;
}

class JeffAdjointTest : public ::testing::TestWithParam<AdjointCase> {};

// jeffToQiskitC: an adjoint wellKnown gate maps to the QkGate and params of its inverse.
TEST_P(JeffAdjointTest, JeffToQiskit) {
    const AdjointCase& adjointCase = GetParam();
    const uint32_t numQubits = qk_gate_num_qubits(adjointCase.expectedGate);

    capnp::MallocMessageBuilder message;
    jeff::Module::Reader mod = buildSingleGateModule(
        message, numQubits, adjointCase.params, [&](jeff::QubitGate::Builder gate) {
            gate.setWellKnown(adjointCase.wellKnown);
            gate.setControlQubits(adjointCase.controlQubits);
            gate.setAdjoint(true);
            gate.setPower(1);
        });

    const CircuitPtr circuit(jeffToQiskitC(mod));

    ASSERT_EQ(qk_circuit_num_instructions(circuit.get()), 1U);
    const ScopedInstruction inst(circuit.get(), 0);
    EXPECT_EQ(std::string(inst.name()), gateName(adjointCase.expectedGate));
    ASSERT_EQ(inst.params().size(), adjointCase.expectedParams.size());
    for (uint32_t i = 0; i < inst.params().size(); i++) {
        EXPECT_EQ(qk_param_as_real(inst.params()[i]), adjointCase.expectedParams[i])
            << "param " << i;
    }
}

INSTANTIATE_TEST_SUITE_P(
    Gates, JeffAdjointTest,
    ::testing::Values(
        // Gates whose adjoint is a different QkGate.
        AdjointCase{"s", jeff::WellKnownGate::S, 0, QkGate_Sdg, {}, {}},
        AdjointCase{"t", jeff::WellKnownGate::T, 0, QkGate_Tdg, {}, {}},
        AdjointCase{"cs", jeff::WellKnownGate::S, 1, QkGate_CSdg, {}, {}},
        // Self-inverse gates.
        AdjointCase{"x", jeff::WellKnownGate::X, 0, QkGate_X, {}, {}},
        AdjointCase{"cx", jeff::WellKnownGate::X, 1, QkGate_CX, {}, {}},
        AdjointCase{"swap", jeff::WellKnownGate::SWAP, 0, QkGate_Swap, {}, {}},
        // Gates inverted by negating their angles.
        AdjointCase{"r1", jeff::WellKnownGate::R1, 0, QkGate_Phase, {0.5}, {-0.5}},
        AdjointCase{"rx", jeff::WellKnownGate::RX, 0, QkGate_RX, {0.5}, {-0.5}},
        AdjointCase{"ry", jeff::WellKnownGate::RY, 0, QkGate_RY, {0.5}, {-0.5}},
        AdjointCase{"rz", jeff::WellKnownGate::RZ, 0, QkGate_RZ, {0.5}, {-0.5}},
        AdjointCase{"crz", jeff::WellKnownGate::RZ, 1, QkGate_CRZ, {0.5}, {-0.5}},
        // U(θ, φ, λ)† = U(-θ, -λ, -φ).
        AdjointCase{"u", jeff::WellKnownGate::U, 0, QkGate_U, {0.5, 1.5, 2.5}, {-0.5, -2.5, -1.5}}),
    [](const ::testing::TestParamInfo<AdjointCase>& info) { return info.param.label; });

struct QiskitAdjointCase {
    QkGate qkGate;
    jeff::WellKnownGate wellKnown;
    uint8_t controlQubits;
};

std::ostream& operator<<(std::ostream& os, const QiskitAdjointCase& adjointCase) {
    return os << gateName(adjointCase.qkGate);
}

class QiskitAdjointTest : public ::testing::TestWithParam<QiskitAdjointCase> {};

// qiskitCToJeff: a QkGate that is the inverse of a well-known gate becomes that gate with
// `adjoint` set, and converts back to the original QkGate.
TEST_P(QiskitAdjointTest, RoundTrips) {
    const QiskitAdjointCase& adjointCase = GetParam();
    const uint32_t numQubits = qk_gate_num_qubits(adjointCase.qkGate);

    const CircuitPtr original = buildSingleGateCircuit(adjointCase.qkGate, numQubits, {});
    kj::Array<capnp::word> serialized = qiskitCToJeff(original.get());

    capnp::FlatArrayMessageReader reader(serialized.asPtr());
    jeff::Module::Reader mod = reader.getRoot<jeff::Module>();

    auto operations = mod.getFunctions()[0].getDefinition().getBody().getOperations();
    ASSERT_EQ(operations.size(), numQubits + 1) << "allocs + gate";

    jeff::QubitGate::Reader gate = operations[numQubits].getInstruction().getQubit().getGate();
    ASSERT_TRUE(gate.isWellKnown());
    EXPECT_EQ(gate.getWellKnown(), adjointCase.wellKnown);
    EXPECT_EQ(gate.getControlQubits(), adjointCase.controlQubits);
    EXPECT_TRUE(gate.getAdjoint());
    EXPECT_EQ(gate.getPower(), 1);

    const CircuitPtr roundtripped(jeffToQiskitC(mod));
    expectSameCircuit(original.get(), roundtripped.get());
}

INSTANTIATE_TEST_SUITE_P(Gates, QiskitAdjointTest,
                         ::testing::Values(QiskitAdjointCase{QkGate_Sdg, jeff::WellKnownGate::S, 0},
                                           QiskitAdjointCase{QkGate_Tdg, jeff::WellKnownGate::T, 0},
                                           QiskitAdjointCase{QkGate_CSdg, jeff::WellKnownGate::S,
                                                             1}),
                         [](const ::testing::TestParamInfo<QiskitAdjointCase>& info) {
                             return gateName(info.param.qkGate);
                         });

// jeffToQiskitC: an adjoint ppr negates its angle.
TEST(PauliProductRotationAdjointTest, NegatesAngle) {
    capnp::MallocMessageBuilder message;
    jeff::Module::Reader mod =
        buildSingleGateModule(message, 1, {0.5}, [](jeff::QubitGate::Builder gate) {
            gate.initPpr().initPauliString(1).set(0, jeff::Pauli::Z);
            gate.setAdjoint(true);
            gate.setPower(1);
        });

    const CircuitPtr circuit(jeffToQiskitC(mod));

    ASSERT_EQ(qk_circuit_num_instructions(circuit.get()), 1U);
    QkPauliProductRotation rotation;
    qk_circuit_inst_pauli_product_rotation(circuit.get(), 0, &rotation);
    // jeff 0.5, adjoint -> jeff -0.5 -> Qiskit -2·(-0.5) = 1.0.
    EXPECT_DOUBLE_EQ(qk_param_as_real(rotation.angle), 1.0);
    qk_pauli_product_rotation_clear(&rotation);
}

//===--------------------------------------------------------------------===//
// Controlled U
//
// jeff's controlled u(θ, φ, λ) has 3 parameters; Qiskit's CU(θ, φ, λ, γ) adds
// a phase γ applied only when the control is |1>. jeff's gate is CU(θ, φ, λ, 0),
// and CU(θ, φ, λ, γ) is jeff's controlled u plus r1(γ) on the control qubit.
//===--------------------------------------------------------------------===//

TEST(ControlledUTest, ControlledJeffUHasThreeParameters) {
    capnp::MallocMessageBuilder message;
    auto gate = message.initRoot<jeff::QubitGate>();
    gate.setWellKnown(jeff::WellKnownGate::U);
    gate.setControlQubits(1);
    gate.setPower(1);

    uint32_t qubits = 0;
    uint32_t params = 0;
    jeff_to_qiskit::WellKnownGate(gate.asReader()).operandCounts(&qubits, &params);

    EXPECT_EQ(qubits, 2U);
    EXPECT_EQ(params, 3U);
}

// jeffToQiskitC: a jeff controlled u (or its adjoint) becomes a CU with γ = 0.
void expectJeffControlledUConvertsTo(bool adjoint, const std::vector<double>& expected) {
    capnp::MallocMessageBuilder message;
    jeff::Module::Reader mod =
        buildSingleGateModule(message, 2, {0.5, 1.5, 2.5}, [&](jeff::QubitGate::Builder gate) {
            gate.setWellKnown(jeff::WellKnownGate::U);
            gate.setControlQubits(1);
            gate.setAdjoint(adjoint);
            gate.setPower(1);
        });

    const CircuitPtr circuit(jeffToQiskitC(mod));

    ASSERT_EQ(qk_circuit_num_instructions(circuit.get()), 1U);
    const ScopedInstruction inst(circuit.get(), 0);
    EXPECT_STREQ(inst.name(), "cu");
    // jeff orders qubits {target, control}; Qiskit wants {control, target}.
    ASSERT_EQ(inst.qubits().size(), 2U);
    EXPECT_EQ(inst.qubits()[0], 1U);
    EXPECT_EQ(inst.qubits()[1], 0U);
    ASSERT_EQ(inst.params().size(), expected.size());
    for (uint32_t i = 0; i < inst.params().size(); i++) {
        EXPECT_DOUBLE_EQ(qk_param_as_real(inst.params()[i]), expected[i]) << "param " << i;
    }
}

TEST(ControlledUTest, JeffToQiskit) {
    expectJeffControlledUConvertsTo(/*adjoint=*/false, {0.5, 1.5, 2.5, 0.0});
}

TEST(ControlledUTest, JeffAdjointToQiskit) {
    // U(θ, φ, λ)† = U(-θ, -λ, -φ), and γ stays 0.
    expectJeffControlledUConvertsTo(/*adjoint=*/true, {-0.5, -2.5, -1.5, 0.0});
}

// qiskitCToJeff: CU with γ = 0 is a single jeff controlled u with 3 floats.
TEST(ControlledUTest, QiskitWithoutPhaseToJeff) {
    const CircuitPtr circuit = buildSingleGateCircuit(QkGate_CU, 2, {0.5, 1.5, 2.5, 0.0});
    kj::Array<capnp::word> serialized = qiskitCToJeff(circuit.get());

    capnp::FlatArrayMessageReader reader(serialized.asPtr());
    auto operations =
        reader.getRoot<jeff::Module>().getFunctions()[0].getDefinition().getBody().getOperations();
    ASSERT_EQ(operations.size(), 6U) << "2 allocs + 3 param consts + controlled u";

    for (uint32_t i = 0; i < 3; i++) {
        EXPECT_DOUBLE_EQ(operations[2 + i].getInstruction().getFloat().getConst64(), 0.5 + i)
            << "param " << i;
    }

    jeff::Op::Reader uOp = operations[5];
    jeff::QubitGate::Reader gate = uOp.getInstruction().getQubit().getGate();
    EXPECT_EQ(gate.getWellKnown(), jeff::WellKnownGate::U);
    EXPECT_EQ(gate.getControlQubits(), 1);
    EXPECT_EQ(uOp.getInputs().size(), 5U) << "target, control, θ, φ, λ";
}

// qiskitCToJeff: CU with γ != 0 is a jeff controlled u with 3 floats followed by
// r1(γ) on the control qubit.
TEST(ControlledUTest, QiskitWithPhaseToJeff) {
    const CircuitPtr circuit = buildSingleGateCircuit(QkGate_CU, 2, {0.5, 1.5, 2.5, 3.5});
    kj::Array<capnp::word> serialized = qiskitCToJeff(circuit.get());

    capnp::FlatArrayMessageReader reader(serialized.asPtr());
    auto operations =
        reader.getRoot<jeff::Module>().getFunctions()[0].getDefinition().getBody().getOperations();
    ASSERT_EQ(operations.size(), 8U) << "2 allocs + 3 param consts + controlled u + γ const + r1";

    jeff::Op::Reader uOp = operations[5];
    jeff::QubitGate::Reader uGate = uOp.getInstruction().getQubit().getGate();
    EXPECT_EQ(uGate.getWellKnown(), jeff::WellKnownGate::U);
    EXPECT_EQ(uGate.getControlQubits(), 1);
    EXPECT_EQ(uOp.getInputs().size(), 5U) << "target, control, θ, φ, λ";

    jeff::Op::Reader phaseOp = operations[6];
    EXPECT_DOUBLE_EQ(phaseOp.getInstruction().getFloat().getConst64(), 3.5);

    jeff::Op::Reader r1Op = operations[7];
    jeff::QubitGate::Reader r1Gate = r1Op.getInstruction().getQubit().getGate();
    EXPECT_EQ(r1Gate.getWellKnown(), jeff::WellKnownGate::R1);
    EXPECT_EQ(r1Gate.getControlQubits(), 0);
    ASSERT_EQ(r1Op.getInputs().size(), 2U);
    // jeff's u outputs are {target, control}, so the control qubit is output 1.
    EXPECT_EQ(r1Op.getInputs()[0], uOp.getOutputs()[1]) << "r1 acts on the control qubit";
    EXPECT_EQ(r1Op.getInputs()[1], phaseOp.getOutputs()[0]) << "r1 angle is γ";
}

// Round trip: CU(θ, φ, λ, γ) comes back as CU(θ, φ, λ, 0) followed by p(γ) on the control.
TEST(ControlledUTest, RoundTripsWithPhase) {
    const CircuitPtr original = buildSingleGateCircuit(QkGate_CU, 2, {0.5, 1.5, 2.5, 3.5});
    kj::Array<capnp::word> serialized = qiskitCToJeff(original.get());

    capnp::FlatArrayMessageReader reader(serialized.asPtr());
    const CircuitPtr roundtripped(jeffToQiskitC(reader.getRoot<jeff::Module>()));

    ASSERT_EQ(qk_circuit_num_instructions(roundtripped.get()), 2U);

    const ScopedInstruction cu(roundtripped.get(), 0);
    EXPECT_STREQ(cu.name(), "cu");
    ASSERT_EQ(cu.qubits().size(), 2U);
    EXPECT_EQ(cu.qubits()[0], 0U) << "control";
    EXPECT_EQ(cu.qubits()[1], 1U) << "target";
    const std::vector<double> expected = {0.5, 1.5, 2.5, 0.0};
    ASSERT_EQ(cu.params().size(), expected.size());
    for (uint32_t i = 0; i < cu.params().size(); i++) {
        EXPECT_DOUBLE_EQ(qk_param_as_real(cu.params()[i]), expected[i]) << "param " << i;
    }

    const ScopedInstruction phase(roundtripped.get(), 1);
    EXPECT_STREQ(phase.name(), "p");
    ASSERT_EQ(phase.qubits().size(), 1U);
    EXPECT_EQ(phase.qubits()[0], 0U) << "on the control qubit";
    ASSERT_EQ(phase.params().size(), 1U);
    EXPECT_DOUBLE_EQ(qk_param_as_real(phase.params()[0]), 3.5);
}

//===--------------------------------------------------------------------===//
// Gate powers
//===--------------------------------------------------------------------===//

// `power` defaults to 0, which means 1, so a gate that never sets it converts as usual.
TEST(PowerTest, UnsetPowerCountsAsOne) {
    {
        capnp::MallocMessageBuilder message;
        jeff::Module::Reader mod =
            buildSingleGateModule(message, 1, {}, [](jeff::QubitGate::Builder gate) {
                gate.setWellKnown(jeff::WellKnownGate::H);
            });
        const CircuitPtr circuit(jeffToQiskitC(mod));
        ASSERT_EQ(qk_circuit_num_instructions(circuit.get()), 1U);
        const ScopedInstruction inst(circuit.get(), 0);
        EXPECT_STREQ(inst.name(), "h");
    }
    {
        capnp::MallocMessageBuilder message;
        jeff::Module::Reader mod =
            buildSingleGateModule(message, 1, {0.5}, [](jeff::QubitGate::Builder gate) {
                gate.initPpr().initPauliString(1).set(0, jeff::Pauli::Z);
            });
        const CircuitPtr circuit(jeffToQiskitC(mod));
        ASSERT_EQ(qk_circuit_num_instructions(circuit.get()), 1U);
        QkPauliProductRotation rotation;
        qk_circuit_inst_pauli_product_rotation(circuit.get(), 0, &rotation);
        // jeff 0.5 -> Qiskit -2·0.5 = -1.0.
        EXPECT_DOUBLE_EQ(qk_param_as_real(rotation.angle), -1.0);
        qk_pauli_product_rotation_clear(&rotation);
    }
}

TEST(PowerDeathTest, RejectsWellKnownGatePower) {
    GTEST_FLAG_SET(death_test_style, "threadsafe");
    capnp::MallocMessageBuilder message;
    jeff::Module::Reader mod =
        buildSingleGateModule(message, 1, {}, [](jeff::QubitGate::Builder gate) {
            gate.setWellKnown(jeff::WellKnownGate::T);
            gate.setPower(2);
        });
    EXPECT_EXIT({ jeffToQiskitC(mod); }, ::testing::ExitedWithCode(1), "power 2");
}

TEST(PowerDeathTest, RejectsPauliProductRotationPower) {
    GTEST_FLAG_SET(death_test_style, "threadsafe");
    capnp::MallocMessageBuilder message;
    jeff::Module::Reader mod =
        buildSingleGateModule(message, 1, {0.5}, [](jeff::QubitGate::Builder gate) {
            gate.initPpr().initPauliString(1).set(0, jeff::Pauli::Z);
            gate.setPower(3);
        });
    EXPECT_EXIT({ jeffToQiskitC(mod); }, ::testing::ExitedWithCode(1), "power 3");
}

//===--------------------------------------------------------------------===//
// Symbolic parameters
//===--------------------------------------------------------------------===//

TEST(SymbolicParameterDeathTest, RejectsSymbolicAngle) {
    GTEST_FLAG_SET(death_test_style, "threadsafe");
    CircuitPtr original(qk_circuit_new(1, 0));
    QkParam* theta = qk_param_new_symbol("theta");
    const QkParam* param = theta;
    uint32_t qubit = 0;
    qk_circuit_parameterized_gate(original.get(), QkGate_RX, &qubit, &param);
    qk_param_free(theta);

    EXPECT_EXIT({ qiskitCToJeff(original.get()); }, ::testing::ExitedWithCode(1), "symbolic");
}

TEST(SymbolicParameterDeathTest, RejectsSymbolicPprAngle) {
    GTEST_FLAG_SET(death_test_style, "threadsafe");
    bool z = true;
    bool x = false;
    std::unique_ptr<QkParam, decltype(&qk_param_free)> theta(qk_param_new_symbol("theta"),
                                                             qk_param_free);
    QkPauliProductRotation rotation{.z = &z, .x = &x, .len = 1, .angle = theta.get()};

    CircuitPtr original(qk_circuit_new(1, 0));
    uint32_t qubit = 0;
    qk_circuit_pauli_product_rotation(original.get(), &rotation, &qubit);

    EXPECT_EXIT({ qiskitCToJeff(original.get()); }, ::testing::ExitedWithCode(1), "symbolic");
}

TEST(SymbolicParameterDeathTest, RejectsSymbolicGlobalPhase) {
    GTEST_FLAG_SET(death_test_style, "threadsafe");
    CircuitPtr original(qk_circuit_new(1, 0));
    QkParam* theta = qk_param_new_symbol("theta");
    qk_circuit_set_global_phase(original.get(), theta);
    qk_param_free(theta);

    EXPECT_EXIT({ qiskitCToJeff(original.get()); }, ::testing::ExitedWithCode(1), "symbolic");
}

//===--------------------------------------------------------------------===//
// Global phase
//
// Qiskit keeps a circuit's global phase as an attribute, so jeffToQiskitC
// adds an uncontrolled gphase to it instead of emitting an instruction.
//===--------------------------------------------------------------------===//

// A module whose body is one uncontrolled gphase per entry in `phases`.
jeff::Module::Reader buildGphaseModule(capnp::MessageBuilder& message,
                                       const std::vector<double>& phases, bool adjoint) {
    const auto n = static_cast<uint32_t>(phases.size());

    jeff::Module::Builder mod = message.initRoot<jeff::Module>();
    mod.setVersion(jeff::SCHEMA_VERSION_MAJOR);
    mod.setVersionMinor(jeff::SCHEMA_VERSION_MINOR);
    mod.setVersionPatch(jeff::SCHEMA_VERSION_PATCH);
    mod.setEntrypoint(0);
    mod.initStrings(1).set(0, "gphase_test");

    jeff::Function::Builder fn = mod.initFunctions(1)[0];
    fn.setName(0);
    jeff::Function::Definition::Builder def = fn.initDefinition();

    auto values = def.initValues(n);
    jeff::Region::Builder body = def.initBody();
    body.initSources(0);
    body.initTargets(0);
    auto operations = body.initOperations(2 * n);

    for (uint32_t i = 0; i < n; i++) {
        values[i].initType().setFloat(jeff::FloatPrecision::FLOAT64);

        jeff::Op::Builder constant = operations[2 * i];
        constant.initInputs(0);
        constant.initOutputs(1).set(0, i);
        constant.getInstruction().initFloat().setConst64(phases[i]);

        jeff::Op::Builder gphase = operations[(2 * i) + 1];
        gphase.initInputs(1).set(0, i);
        gphase.initOutputs(0);
        auto gate = gphase.getInstruction().initQubit().initGate();
        gate.setWellKnown(jeff::WellKnownGate::GPHASE);
        gate.setAdjoint(adjoint);
        gate.setPower(1);
    }

    return mod.asReader();
}

TEST(GlobalPhaseTest, BecomesCircuitGlobalPhase) {
    capnp::MallocMessageBuilder message;
    const CircuitPtr circuit(jeffToQiskitC(buildGphaseModule(message, {0.37}, false)));

    EXPECT_EQ(qk_circuit_num_instructions(circuit.get()), 0U);
    expectSamePhase(globalPhaseOf(circuit.get()), 0.37);
}

TEST(GlobalPhaseTest, AdjointNegatesPhase) {
    capnp::MallocMessageBuilder message;
    const CircuitPtr circuit(jeffToQiskitC(buildGphaseModule(message, {0.5}, true)));

    EXPECT_EQ(qk_circuit_num_instructions(circuit.get()), 0U);
    // Qiskit stores -0.5 as 2π - 0.5.
    expectSamePhase(globalPhaseOf(circuit.get()), -0.5);
}

TEST(GlobalPhaseTest, PhasesAddUp) {
    capnp::MallocMessageBuilder message;
    const CircuitPtr circuit(jeffToQiskitC(buildGphaseModule(message, {0.25, 0.5}, false)));

    EXPECT_EQ(qk_circuit_num_instructions(circuit.get()), 0U);
    expectSamePhase(globalPhaseOf(circuit.get()), 0.75);
}

} // namespace
} // namespace jeff_qiskitc_test
