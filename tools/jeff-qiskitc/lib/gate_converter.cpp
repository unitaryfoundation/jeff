#include "gate_converter.h"

#include "capnp/jeff.capnp.h"
#include "error.h"

#include <kj/array.h>
#include <qiskit.h>

#include <algorithm>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <memory>
#include <span>
#include <utility>
#include <variant>
#include <vector>

namespace jeff_to_qiskit {

namespace {
// QkCircuit has no notion of gate powers, and expanding them would change the structure of the
// program, so only a power of 1 is supported. `power` defaults to 0, which, matching the Rust
// reader (impl/rs/src/reader/optype/qubit.rs), means 1.
void rejectPower(jeff::QubitGate::Reader gate, const char* context) {
    uint8_t power = gate.getPower() == 0 ? 1 : gate.getPower();
    if (power != 1) {
        jeff_qiskitc::fail("{}: gates with power {} are not supported", context, power);
    }
}
} // namespace

WellKnownGate::WellKnownGate(jeff::QubitGate::Reader gate) : sourceGate(gate) {}

void WellKnownGate::operandCounts(uint32_t* numQubits, uint32_t* numParams) const {
    rejectPower(sourceGate, "WellKnownGate::operandCounts");
    QkGate qkGate{};
    if (!toGate(&qkGate)) {
        jeff_qiskitc::fail(
            "WellKnownGate::operandCounts: unrecognized wellKnown value or no matching QkGate");
    }
    QkGate baseGate{};
    uncontrolledGate(&baseGate);
    *numQubits = qk_gate_num_qubits(qkGate);
    *numParams = qk_gate_num_params(baseGate);
}

bool WellKnownGate::uncontrolledGate(QkGate* gate) const {
    const auto* wellKnownIt =
        std::ranges::find(WELL_KNOWN_GATES, sourceGate.getWellKnown(), &WellKnownGateEntry::first);
    if (wellKnownIt == WELL_KNOWN_GATES.end()) {
        return false;
    }
    *gate = wellKnownIt->second;

    if (sourceGate.getAdjoint()) {
        const auto* adjointIt = std::ranges::find(ADJOINT_GATES, *gate, &AdjointGateEntry::first);
        if (adjointIt != ADJOINT_GATES.end()) {
            *gate = adjointIt->second;
        }
    }
    return true;
}

bool WellKnownGate::toGate(QkGate* gate) const {
    QkGate baseGate{};
    if (!uncontrolledGate(&baseGate)) {
        return false;
    }

    uint8_t controlQubits = sourceGate.getControlQubits();
    if (controlQubits == 0) {
        *gate = baseGate;
        return true;
    }

    const auto* controlledIt = std::ranges::find(
        CONTROLLED_GATES, std::pair{controlQubits, baseGate}, &ControlledGateEntry::first);
    if (controlledIt == CONTROLLED_GATES.end()) {
        return false;
    }
    *gate = controlledIt->second;
    return true;
}

void WellKnownGate::applyAdjoint(std::vector<double>& params) const {
    if (!sourceGate.getAdjoint()) {
        return;
    }
    // The parametrized well-known gates (gphase, r1, rx, ry, rz and their controlled forms) are
    // inverted by negating their angles. U(θ, φ, λ)† = U(-θ, -λ, -φ) additionally swaps φ and λ.
    for (double& param : params) {
        param = -param;
    }
    if (sourceGate.getWellKnown() == jeff::WellKnownGate::U) {
        std::swap(params[1], params[2]);
    }
}

void WellKnownGate::emit(QkCircuit* circuit, std::vector<uint32_t> qubits,
                         std::vector<double> params) const {
    rejectPower(sourceGate, "WellKnownGate::emit");
    QkGate qkGate{};
    if (!toGate(&qkGate)) {
        jeff_qiskitc::fail(
            "WellKnownGate::emit: unrecognized wellKnown value or no matching QkGate");
    }

    if (qubits.size() != qk_gate_num_qubits(qkGate)) {
        jeff_qiskitc::fail("WellKnownGate::emit: expected {} qubits for this QkGate, got {}",
                           qk_gate_num_qubits(qkGate), qubits.size());
    }
    QkGate baseGate{};
    uncontrolledGate(&baseGate);
    if (params.size() != qk_gate_num_params(baseGate)) {
        jeff_qiskitc::fail("WellKnownGate::emit: expected {} params for this gate, got {}",
                           qk_gate_num_params(baseGate), params.size());
    }

    applyAdjoint(params);
    // Qiskit's CU(θ, φ, λ, γ) adds a phase γ when the control is |1>; jeff's controlled u has
    // none, so it is CU(θ, φ, λ, 0).
    if (qkGate == QkGate_CU) {
        params.push_back(0.0);
    }

    // Qiskit keeps a circuit's global phase as an attribute rather than an instruction, so an
    // uncontrolled gphase is added to it. The attribute only ever holds numbers here, since this
    // converter is what builds the circuit.
    if (qkGate == QkGate_GlobalPhase) {
        QkParam* current = qk_circuit_global_phase(circuit);
        QkParam* phase = qk_param_from_double(qk_param_as_real(current) + params[0]);
        qk_circuit_set_global_phase(circuit, phase);
        qk_param_free(phase);
        qk_param_free(current);
        return;
    }

    uint8_t controlQubits = sourceGate.getControlQubits();
    std::ranges::rotate(qubits, qubits.end() - controlQubits);
    qk_circuit_gate(circuit, qkGate, qubits.data(), params.empty() ? nullptr : params.data());
}

PauliProductRotationGate::PauliProductRotationGate(jeff::QubitGate::Reader gate)
    : sourceGate(gate) {}

void PauliProductRotationGate::operandCounts(uint32_t* numQubits, uint32_t* numParams) const {
    if (sourceGate.getControlQubits() != 0) {
        jeff_qiskitc::fail("PauliProductRotationGate::operandCounts: controlled Pauli product "
                           "rotation has no QkCircuit equivalent");
    }
    rejectPower(sourceGate, "PauliProductRotationGate::operandCounts");
    *numQubits = sourceGate.getPpr().getPauliString().size();
    *numParams = 1;
}

void PauliProductRotationGate::emit(QkCircuit* circuit, const std::vector<uint32_t>& qubits,
                                    const std::vector<double>& params) const {
    if (sourceGate.getControlQubits() != 0) {
        jeff_qiskitc::fail("PauliProductRotationGate::emit: controlled Pauli product rotation "
                           "has no QkCircuit equivalent");
    }
    if (params.size() != 1) {
        jeff_qiskitc::fail("PauliProductRotationGate::emit: expected exactly 1 param (the "
                           "rotation angle), got {}",
                           params.size());
    }

    rejectPower(sourceGate, "PauliProductRotationGate::emit");

    double angle = params[0];
    if (sourceGate.getAdjoint()) {
        angle = -angle;
    }
    // jeff's ppr is exp(iθP), Qiskit's is exp(-iθ/2·P).
    angle = -2.0 * angle;

    auto pauliString = sourceGate.getPpr().getPauliString();
    if (qubits.size() != pauliString.size()) {
        jeff_qiskitc::fail(
            "PauliProductRotationGate::emit: expected {} qubits for this ppr, got {}",
            pauliString.size(), qubits.size());
    }
    auto z = kj::heapArray<bool>(pauliString.size());
    auto x = kj::heapArray<bool>(pauliString.size());

    for (uint32_t i = 0; i < pauliString.size(); i++) {
        const auto pauli = pauliString[i];
        z[i] = pauli == jeff::Pauli::Z || pauli == jeff::Pauli::Y;
        x[i] = pauli == jeff::Pauli::X || pauli == jeff::Pauli::Y;
    }

    std::unique_ptr<QkParam, decltype(&qk_param_free)> angleParam(qk_param_from_double(angle),
                                                                  qk_param_free);
    QkPauliProductRotation rotation{
        .z = z.begin(),
        .x = x.begin(),
        .len = pauliString.size(),
        .angle = angleParam.get(),
    };
    qk_circuit_pauli_product_rotation(circuit, &rotation, qubits.data());
}

QubitGate::QubitGate(jeff::QubitGate::Reader gate)
    : sourceGate([&]() -> std::variant<WellKnownGate, PauliProductRotationGate> {
          if (gate.isWellKnown()) {
              return WellKnownGate(gate);
          }
          if (gate.isPpr()) {
              return PauliProductRotationGate(gate);
          }
          jeff_qiskitc::fail("QubitGate: unhandled gate (custom gate, not wellKnown or ppr)");
      }()) {}

void QubitGate::operandCounts(uint32_t* numQubits, uint32_t* numParams) const {
    std::visit([&](const auto& g) { g.operandCounts(numQubits, numParams); }, sourceGate);
}

void QubitGate::emit(QkCircuit* circuit, std::vector<uint32_t> qubits,
                     std::vector<double> params) const {
    std::visit([&](const auto& g) { g.emit(circuit, std::move(qubits), std::move(params)); },
               sourceGate);
}
} // namespace jeff_to_qiskit

namespace qiskit_to_jeff {

double readParam(const QkParam* param, const char* context) {
    // qk_param_as_real returns NAN for parameters with unbound symbols. Qiskit 2.5 has no
    // qk_param_kind to tell these apart from a bound NaN, which is just as meaningless as a gate
    // parameter, so both are rejected.
    double value = qk_param_as_real(param);
    if (std::isnan(value)) {
        jeff_qiskitc::fail("{}: symbolic parameters are not supported", context);
    }
    return value;
}

WellKnownGate::WellKnownGate(QkGate gate) : sourceGate(gate) {}

uint32_t WellKnownGate::numParams() const {
    QkGate baseGate = sourceGate;
    const auto* controlledIt =
        std::ranges::find(CONTROLLED_GATES, sourceGate, &ControlledGateEntry::second);
    if (controlledIt != CONTROLLED_GATES.end()) {
        baseGate = controlledIt->first.second;
    }
    return qk_gate_num_params(baseGate);
}

double WellKnownGate::controlPhase(std::span<const QkParam* const> params) const {
    if (sourceGate != QkGate_CU) {
        return 0.0;
    }
    return readParam(params[3], "qiskit_to_jeff::WellKnownGate::controlPhase");
}

bool WellKnownGate::toGate(jeff::QubitGate::Builder gate) const {
    uint8_t controlQubits = 0;
    QkGate baseGate = sourceGate;

    const auto* controlledIt =
        std::ranges::find(CONTROLLED_GATES, sourceGate, &ControlledGateEntry::second);
    if (controlledIt != CONTROLLED_GATES.end()) {
        controlQubits = controlledIt->first.first;
        baseGate = controlledIt->first.second;
    }

    bool adjoint = false;
    const auto* adjointIt = std::ranges::find(ADJOINT_GATES, baseGate, &AdjointGateEntry::second);
    if (adjointIt != ADJOINT_GATES.end()) {
        baseGate = adjointIt->first;
        adjoint = true;
    }

    const auto* wellKnownIt =
        std::ranges::find(WELL_KNOWN_GATES, baseGate, &WellKnownGateEntry::second);
    if (wellKnownIt == WELL_KNOWN_GATES.end()) {
        return false;
    }

    gate.setWellKnown(wellKnownIt->first);
    gate.setControlQubits(controlQubits);
    gate.setAdjoint(adjoint);
    gate.setPower(1);
    return true;
}

void WellKnownGate::emit(jeff::Op::Builder op) const {
    jeff::QubitGate::Builder gateBuilder = op.getInstruction().initQubit().initGate();
    if (!toGate(gateBuilder)) {
        jeff_qiskitc::fail("WellKnownGate::emit: QkGate has no jeff wellKnown equivalent");
    }

    // Qiskit orders a controlled gate's qubits as {controls..., targets...};
    // jeff orders them as {targets..., controls...}. Caller has already
    // populated inputs/outputs in Qiskit order, so rotate in place now
    // that controlQubits is known.
    uint8_t controlQubits = gateBuilder.getControlQubits();
    uint32_t numQubits = qk_gate_num_qubits(sourceGate);

    auto inputs = op.getInputs();
    std::vector<uint32_t> qubits(numQubits);
    for (uint32_t i = 0; i < numQubits; i++) {
        qubits[i] = inputs[i];
    }
    std::ranges::rotate(qubits, qubits.begin() + controlQubits);
    for (uint32_t i = 0; i < numQubits; i++) {
        inputs.set(i, qubits[i]);
    }

    auto outputs = op.getOutputs();
    std::vector<uint32_t> out(numQubits);
    for (uint32_t i = 0; i < numQubits; i++) {
        out[i] = outputs[i];
    }
    std::ranges::rotate(out, out.begin() + controlQubits);
    for (uint32_t i = 0; i < numQubits; i++) {
        outputs.set(i, out[i]);
    }
}

PauliProductRotationGate::PauliProductRotationGate(const QkPauliProductRotation& gate)
    : sourceGate(&gate) {}

double PauliProductRotationGate::angle() const {
    // Qiskit's ppr is exp(-iθ/2·P), jeff's is exp(iθP).
    return -readParam(sourceGate->angle, "qiskit_to_jeff::PauliProductRotationGate::angle") / 2.0;
}

void PauliProductRotationGate::emit(jeff::Op::Builder op) const {
    auto gate = op.getInstruction().initQubit().initGate();
    const std::span zBits(sourceGate->z, sourceGate->len);
    const std::span xBits(sourceGate->x, sourceGate->len);
    auto pauliString = gate.initPpr().initPauliString(static_cast<unsigned int>(sourceGate->len));
    for (size_t i = 0; i < sourceGate->len; i++) {
        bool z = zBits[i];
        bool x = xBits[i];
        jeff::Pauli pauli = jeff::Pauli::I;
        if (!z && x) {
            pauli = jeff::Pauli::X;
        } else if (z && !x) {
            pauli = jeff::Pauli::Z;
        } else if (z && x) {
            pauli = jeff::Pauli::Y;
        }
        pauliString.set(i, pauli);
    }

    gate.setControlQubits(0);
    gate.setAdjoint(false);
    gate.setPower(1);
}

} // namespace qiskit_to_jeff
