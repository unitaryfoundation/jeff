#pragma once

#include "capnp/jeff.capnp.h"
#include "value_map.h"

#include <capnp/list.h>
#include <qiskit.h>

#include <cstddef>
#include <cstdint>
#include <functional>
#include <optional>
#include <span>
#include <variant>

namespace jeff_qiskitc::to_qiskit {

struct ResourceCount {
    uint32_t qubits = 0;
};

inline void walkJeffOps(jeff::Region::Reader body,
                        const std::function<void(jeff::Op::Reader)>& fn) {
    for (jeff::Op::Reader op : body.getOperations()) {
        fn(op);
    }
}

// Assigns a clbit to every measurement result in `def`'s body, records it in `values`, and
// returns the number of clbits the circuit needs.
//
// jeff has no classical bits: the circuit's clbits are the int(1) values in the body's targets,
// in order. A measurement whose result is not one of them goes into a clbit that a later
// measurement overwrites (preferring one on the same qubit), or into an extra scratch clbit
// after the target clbits if there is none.
uint32_t assignClbits(jeff::Function::Definition::Reader def, ValueMap& values);

class GateOp {
  public:
    explicit GateOp(jeff::Op::Reader jeffOp);

    void build(QkCircuit* circuit, ValueMap& values) const;

    [[nodiscard]] static ResourceCount resourceCount() { return {}; }

  private:
    jeff::Op::Reader sourceOp;
};

class AllocOp {
  public:
    explicit AllocOp(jeff::Op::Reader jeffOp);

    void build(QkCircuit* circuit, ValueMap& values) const;

    [[nodiscard]] static ResourceCount resourceCount() { return {1}; }

  private:
    jeff::Op::Reader sourceOp;
};

class MeasureNdOp {
  public:
    explicit MeasureNdOp(jeff::Op::Reader jeffOp);

    void build(QkCircuit* circuit, ValueMap& values) const;

    [[nodiscard]] static ResourceCount resourceCount() { return {}; }

  private:
    jeff::Op::Reader sourceOp;
};

class QubitOp {
  public:
    explicit QubitOp(jeff::Op::Reader jeffOp);

    void build(QkCircuit* circuit, ValueMap& values) const;

    [[nodiscard]] ResourceCount resourceCount() const;

  private:
    std::variant<AllocOp, MeasureNdOp, GateOp> operation;
};

class FloatOp {
  public:
    explicit FloatOp(jeff::Op::Reader jeffOp);

    void build(QkCircuit* circuit, ValueMap& values) const;

    [[nodiscard]] static ResourceCount resourceCount() { return {}; }

  private:
    jeff::Op::Reader sourceOp;
};

// Only int.const1 is supported, as the initial value of a clbit that is never measured. It
// emits nothing: Qiskit clbits start at 0, and assignClbits rejects a constant 1 clbit.
class IntOp {
  public:
    explicit IntOp(jeff::Op::Reader jeffOp);

    void build(QkCircuit* circuit, ValueMap& values) const;

    [[nodiscard]] static ResourceCount resourceCount() { return {}; }

  private:
    jeff::Op::Reader sourceOp;
};

class Op {
  public:
    explicit Op(jeff::Op::Reader jeffOp);

    void build(QkCircuit* circuit, ValueMap& values) const;

    [[nodiscard]] ResourceCount resourceCount() const;

  private:
    std::variant<QubitOp, FloatOp, IntOp> operation;
};

} // namespace jeff_qiskitc::to_qiskit

namespace jeff_qiskitc::to_jeff {

class FloatOp {
  public:
    explicit FloatOp(double value);

    uint32_t build(capnp::List<jeff::Op>::Builder operations, uint32_t opIndex,
                   ValueMap& values) const;

  private:
    double constant;
};

class AllocOp {
  public:
    explicit AllocOp(uint32_t qubit);

    void build(jeff::Op::Builder op, ValueMap& values) const;

  private:
    uint32_t qubitIndex;
};

// The circuit's global phase, which Qiskit keeps as an attribute and jeff as a gphase op:
// a float constant followed by an uncontrolled gphase.
class GlobalPhaseOp {
  public:
    explicit GlobalPhaseOp(double phase);

    static constexpr uint32_t numJeffOps() { return 2; }
    static constexpr uint32_t numJeffValues() { return 1; }
    void build(capnp::List<jeff::Op>::Builder operations, uint32_t opStart, ValueMap& values) const;

  private:
    double globalPhase;
};

// Gives a clbit that no measurement writes its initial value, an int.const1 false, so that it
// still has an int(1) value among the targets.
class ClbitInitOp {
  public:
    explicit ClbitInitOp(uint32_t clbit);

    void build(jeff::Op::Builder op, ValueMap& values) const;

  private:
    uint32_t clbitIndex;
};

class MeasureNdOp {
  public:
    explicit MeasureNdOp(const QkCircuitInstruction& inst);

    [[nodiscard]] static uint32_t numJeffOps();
    [[nodiscard]] static uint32_t numJeffValues();
    void build(capnp::List<jeff::Op>::Builder operations, uint32_t opStart, ValueMap& values) const;

  private:
    uint32_t qubit;
    uint32_t clbit;
};

class WellKnownOp {
  public:
    explicit WellKnownOp(const QkCircuitInstruction& inst);

    [[nodiscard]] uint32_t numJeffOps() const;
    [[nodiscard]] uint32_t numJeffValues() const;
    void build(capnp::List<jeff::Op>::Builder operations, uint32_t opStart, ValueMap& values) const;

  private:
    std::span<const uint32_t> qubits;
    std::span<const QkParam* const> params;
    QkGate qkGate;
};

class PPROp {
  public:
    PPROp(const QkCircuit* circuit, size_t index, const QkCircuitInstruction& inst);

    [[nodiscard]] static uint32_t numJeffOps();
    [[nodiscard]] uint32_t numJeffValues() const;
    void build(capnp::List<jeff::Op>::Builder operations, uint32_t opStart, ValueMap& values) const;

  private:
    const QkCircuit* sourceCircuit;
    size_t instructionIndex;
    std::span<const uint32_t> qubits;
};

class Op {
  public:
    Op(const QkCircuit* circuit, size_t index);
    ~Op();
    Op(const Op&) = delete;
    Op& operator=(const Op&) = delete;

    [[nodiscard]] uint32_t numJeffOps() const;
    [[nodiscard]] uint32_t numJeffValues() const;
    void build(capnp::List<jeff::Op>::Builder operations, uint32_t opStart, ValueMap& values) const;

    // The clbit this instruction writes, if it is a measurement.
    [[nodiscard]] std::optional<uint32_t> measuredClbit() const;

  private:
    // The operation borrows its qubit and parameter arrays from this instruction.
    QkCircuitInstruction instruction;
    std::variant<WellKnownOp, PPROp, MeasureNdOp> operation;
};

} // namespace jeff_qiskitc::to_jeff
