#pragma once

#include "capnp/jeff.capnp.h"

#include <capnp/list.h>

#include <cstddef>
#include <cstdint>
#include <vector>

namespace jeff_qiskitc::to_qiskit {

class ValueMap {
  public:
    explicit ValueMap(size_t numValues);

    uint32_t allocateQubit();

    [[nodiscard]] uint32_t resolveQubit(uint32_t value) const;

    void recordQubit(uint32_t value, uint32_t qubit);

    // Clbits are assigned up front by assignClbits, one per measurement result.
    [[nodiscard]] uint32_t resolveClbit(uint32_t value) const;

    void recordClbit(uint32_t value, uint32_t clbit);

    void recordFloat(uint32_t value, double f);

    [[nodiscard]] double resolveFloat(uint32_t value) const;

  private:
    std::vector<uint32_t> valueToQubit;
    std::vector<uint32_t> valueToClbit;
    std::vector<double> valueToFloat;
    uint32_t nextQubitIndex = 0;
};

} // namespace jeff_qiskitc::to_qiskit

namespace jeff_qiskitc::to_jeff {

class ValueMap {
  public:
    ValueMap(capnp::List<jeff::Value>::Builder values, uint32_t numQubits, uint32_t numClbits);

    uint32_t allocateQubitValue();
    uint32_t allocateBitValue();
    uint32_t allocateFloatValue();

    [[nodiscard]] uint32_t resolveQubit(uint32_t qubit) const;

    void recordQubit(uint32_t qubit, uint32_t value);

    [[nodiscard]] uint32_t resolveClbit(uint32_t clbit) const;

    void recordClbit(uint32_t clbit, uint32_t value);

    [[nodiscard]] std::vector<uint32_t> targets() const;

  private:
    capnp::List<jeff::Value>::Builder valueList;
    std::vector<uint32_t> qubitToValue;
    std::vector<uint32_t> clbitToValue;
    uint32_t nextValue = 0;
};

} // namespace jeff_qiskitc::to_jeff
