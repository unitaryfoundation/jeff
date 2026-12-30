#pragma once

#include <gtest/gtest.h>
#include <qiskit.h>

#include <cmath>
#include <cstddef>
#include <cstdint>
#include <functional>
#include <memory>
#include <numbers>
#include <ostream>
#include <span>
#include <string>
#include <vector>

namespace jeff_qiskitc::test {

// QkCircuit/QkCircuitInstruction are C handles that must be released
// explicitly. GoogleTest's ASSERT_* macros return early from the test body,
// which would skip a manual qk_*_free/clear call, so wrap them in RAII types
// instead.
struct CircuitDeleter {
    void operator()(QkCircuit* circuit) const { qk_circuit_free(circuit); }
};

using CircuitPtr = std::unique_ptr<QkCircuit, CircuitDeleter>;

class ScopedInstruction {
  public:
    ScopedInstruction(const QkCircuit* circuit, size_t index) {
        qk_circuit_get_instruction(circuit, index, &instruction);
    }
    ~ScopedInstruction() { qk_circuit_instruction_clear(&instruction); }

    ScopedInstruction(const ScopedInstruction&) = delete;
    ScopedInstruction& operator=(const ScopedInstruction&) = delete;

    [[nodiscard]] const char* name() const { return instruction.name; }
    [[nodiscard]] std::span<const uint32_t> qubits() const {
        return {instruction.qubits, instruction.num_qubits};
    }
    [[nodiscard]] std::span<const uint32_t> clbits() const {
        return {instruction.clbits, instruction.num_clbits};
    }
    [[nodiscard]] std::span<const QkParam* const> params() const {
        return {instruction.params, instruction.num_params};
    }

  private:
    QkCircuitInstruction instruction{};
};

// The circuit's global phase attribute, which must be numeric.
inline double globalPhaseOf(const QkCircuit* circuit) {
    QkParam* phase = qk_circuit_global_phase(circuit);
    double value = qk_param_as_real(phase);
    qk_param_free(phase);
    return value;
}

// Phases are only defined modulo 2π, and Qiskit stores them in [0, 2π).
inline void expectSamePhase(double actual, double expected) {
    EXPECT_NEAR(std::remainder(actual - expected, 2 * std::numbers::pi), 0.0, 1e-12)
        << "phase " << actual << " vs " << expected;
}

// Circuits built only from gates this converter supports, so a lossless
// round trip is expected.
inline CircuitPtr buildBellPair() {
    CircuitPtr qc(qk_circuit_new(2, 2));
    std::vector<uint32_t> hQubits = {0};
    std::vector<uint32_t> cxQubits = {0, 1}; // {control, target}
    qk_circuit_gate(qc.get(), QkGate_H, hQubits.data(), nullptr);
    qk_circuit_gate(qc.get(), QkGate_CX, cxQubits.data(), nullptr);
    qk_circuit_measure(qc.get(), 0, 0);
    qk_circuit_measure(qc.get(), 1, 1);
    return qc;
}

inline CircuitPtr buildGhz(uint32_t n) {
    CircuitPtr qc(qk_circuit_new(n, n));
    std::vector<uint32_t> hQubits = {0};
    qk_circuit_gate(qc.get(), QkGate_H, hQubits.data(), nullptr);
    for (uint32_t i = 0; i + 1 < n; i++) {
        std::vector<uint32_t> cxQubits = {i, i + 1}; // {control, target}
        qk_circuit_gate(qc.get(), QkGate_CX, cxQubits.data(), nullptr);
    }
    for (uint32_t i = 0; i < n; i++) {
        qk_circuit_measure(qc.get(), i, i);
    }
    return qc;
}

// Standard QFT: H(i) then a controlled phase from every later qubit j,
// then a swap network to reverse qubit order.
inline CircuitPtr buildQft(uint32_t n) {
    CircuitPtr qc(qk_circuit_new(n, n));
    for (uint32_t i = 0; i < n; i++) {
        std::vector<uint32_t> hQubits = {i};
        qk_circuit_gate(qc.get(), QkGate_H, hQubits.data(), nullptr);
        for (uint32_t j = i + 1; j < n; j++) {
            double angle = std::numbers::pi / static_cast<double>(1U << (j - i));
            std::vector<uint32_t> cphaseQubits = {j, i}; // {control, target}
            qk_circuit_gate(qc.get(), QkGate_CPhase, cphaseQubits.data(), &angle);
        }
    }
    for (uint32_t i = 0; i < n / 2; i++) {
        std::vector<uint32_t> swapQubits = {i, n - 1 - i};
        qk_circuit_gate(qc.get(), QkGate_Swap, swapQubits.data(), nullptr);
    }
    for (uint32_t i = 0; i < n; i++) {
        qk_circuit_measure(qc.get(), i, i);
    }
    return qc;
}

// Circuits whose clbits are not written once each, in qubit order.

// measure(q0 -> c1), measure(q1 -> c0): the clbit order differs from the
// measurement order.
inline CircuitPtr buildSwappedMeasurements() {
    CircuitPtr qc(qk_circuit_new(2, 2));
    qk_circuit_measure(qc.get(), 0, 1);
    qk_circuit_measure(qc.get(), 1, 0);
    return qc;
}

// Clbit 1 is never written.
inline CircuitPtr buildUnmeasuredClbit() {
    CircuitPtr qc(qk_circuit_new(1, 2));
    qk_circuit_measure(qc.get(), 0, 0);
    return qc;
}

// q0 is measured into c0 twice; the first result is overwritten.
inline CircuitPtr buildRepeatedMeasurement() {
    CircuitPtr qc(qk_circuit_new(1, 1));
    std::vector<uint32_t> xQubits = {0};
    qk_circuit_measure(qc.get(), 0, 0);
    qk_circuit_gate(qc.get(), QkGate_X, xQubits.data(), nullptr);
    qk_circuit_measure(qc.get(), 0, 0);
    return qc;
}

// c0 is written by q0, then overwritten by a measurement of q1.
inline CircuitPtr buildOverwrittenClbit() {
    CircuitPtr qc(qk_circuit_new(2, 1));
    qk_circuit_measure(qc.get(), 0, 0);
    qk_circuit_measure(qc.get(), 1, 0);
    return qc;
}

// H on q0 with a global phase of 0.37.
inline CircuitPtr buildGlobalPhase() {
    CircuitPtr qc(qk_circuit_new(1, 0));
    std::vector<uint32_t> hQubits = {0};
    qk_circuit_gate(qc.get(), QkGate_H, hQubits.data(), nullptr);
    QkParam* phase = qk_param_from_double(0.37);
    qk_circuit_set_global_phase(qc.get(), phase);
    qk_param_free(phase);
    return qc;
}

// Shared by the in-memory and through-a-file round-trip tests.
struct CircuitCase {
    std::string name;
    std::function<CircuitPtr()> build;
};

// CMake's gtest_discover_tests names each ctest entry after the printed
// parameter, so without this the test names are raw byte dumps.
inline std::ostream& operator<<(std::ostream& os, const CircuitCase& circuitCase) {
    return os << circuitCase.name;
}

inline std::vector<CircuitCase> circuitCases() {
    return {
        {.name = "BellPair", .build = [] { return buildBellPair(); }},
        {.name = "GHZ10", .build = [] { return buildGhz(10); }},
        {.name = "QFT5", .build = [] { return buildQft(5); }},
        {.name = "SwappedMeasurements", .build = [] { return buildSwappedMeasurements(); }},
        {.name = "UnmeasuredClbit", .build = [] { return buildUnmeasuredClbit(); }},
        {.name = "RepeatedMeasurement", .build = [] { return buildRepeatedMeasurement(); }},
        {.name = "OverwrittenClbit", .build = [] { return buildOverwrittenClbit(); }},
        {.name = "GlobalPhase", .build = [] { return buildGlobalPhase(); }},
    };
}

inline std::string circuitCaseName(const ::testing::TestParamInfo<CircuitCase>& info) {
    return info.param.name;
}

// Checks roundtripped matches original: same qubit/clbit/instruction counts,
// global phase, and each instruction's name, qubits (in order), clbits, and params.
inline void expectSameCircuit(const QkCircuit* original, const QkCircuit* roundtripped) {
    EXPECT_EQ(qk_circuit_num_qubits(roundtripped), qk_circuit_num_qubits(original));
    EXPECT_EQ(qk_circuit_num_clbits(roundtripped), qk_circuit_num_clbits(original));
    expectSamePhase(globalPhaseOf(roundtripped), globalPhaseOf(original));
    ASSERT_EQ(qk_circuit_num_instructions(roundtripped), qk_circuit_num_instructions(original));

    for (size_t i = 0; i < qk_circuit_num_instructions(original); i++) {
        const ScopedInstruction orig(original, i);
        const ScopedInstruction rt(roundtripped, i);

        SCOPED_TRACE("instruction[" + std::to_string(i) + "] (" + orig.name() + ")");

        EXPECT_STREQ(rt.name(), orig.name());
        ASSERT_EQ(rt.qubits().size(), orig.qubits().size());
        ASSERT_EQ(rt.clbits().size(), orig.clbits().size());
        ASSERT_EQ(rt.params().size(), orig.params().size());

        for (uint32_t q = 0; q < orig.qubits().size(); q++) {
            EXPECT_EQ(rt.qubits()[q], orig.qubits()[q]) << "qubit " << q;
        }
        for (uint32_t c = 0; c < orig.clbits().size(); c++) {
            EXPECT_EQ(rt.clbits()[c], orig.clbits()[c]) << "clbit " << c;
        }
        for (uint32_t p = 0; p < orig.params().size(); p++) {
            EXPECT_EQ(qk_param_as_real(rt.params()[p]), qk_param_as_real(orig.params()[p]))
                << "param " << p;
        }
    }
}

} // namespace jeff_qiskitc::test
