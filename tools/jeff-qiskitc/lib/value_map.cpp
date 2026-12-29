#include "value_map.h"

#include "capnp/jeff.capnp.h"
#include "error.h"

#include <capnp/list.h>

#include <cstddef>
#include <cstdint>
#include <limits>
#include <vector>

namespace {
// Marks a clbit or value that has not been recorded yet.
constexpr uint32_t UNSET = std::numeric_limits<uint32_t>::max();
} // namespace

namespace jeff_to_qiskit {

ValueMap::ValueMap(size_t numValues)
    : valueToQubit(numValues), valueToClbit(numValues, UNSET), valueToFloat(numValues) {}

uint32_t ValueMap::allocateQubit() { return nextQubitIndex++; }

uint32_t ValueMap::resolveQubit(uint32_t value) const { return valueToQubit.at(value); }

void ValueMap::recordQubit(uint32_t value, uint32_t qubit) { valueToQubit.at(value) = qubit; }

uint32_t ValueMap::resolveClbit(uint32_t value) const {
    uint32_t clbit = valueToClbit.at(value);
    if (clbit == UNSET) {
        jeff_qiskitc::fail("jeff_to_qiskit::ValueMap::resolveClbit: no clbit for value {}", value);
    }
    return clbit;
}

void ValueMap::recordClbit(uint32_t value, uint32_t clbit) { valueToClbit.at(value) = clbit; }

void ValueMap::recordFloat(uint32_t value, double f) { valueToFloat.at(value) = f; }

double ValueMap::resolveFloat(uint32_t value) const { return valueToFloat.at(value); }

} // namespace jeff_to_qiskit

namespace qiskit_to_jeff {

ValueMap::ValueMap(capnp::List<jeff::Value>::Builder values, uint32_t numQubits, uint32_t numClbits)
    : valueList(values), qubitToValue(numQubits), clbitToValue(numClbits, UNSET) {}

uint32_t ValueMap::allocateQubitValue() {
    uint32_t v = nextValue++;
    valueList[v].initType().setQubit();
    return v;
}

uint32_t ValueMap::allocateBitValue() {
    uint32_t v = nextValue++;
    valueList[v].initType().setInt(1);
    return v;
}

uint32_t ValueMap::allocateFloatValue() {
    uint32_t v = nextValue++;
    valueList[v].initType().setFloat(jeff::FloatPrecision::FLOAT64);
    return v;
}

uint32_t ValueMap::resolveQubit(uint32_t qubit) const { return qubitToValue.at(qubit); }

void ValueMap::recordQubit(uint32_t qubit, uint32_t value) { qubitToValue.at(qubit) = value; }

uint32_t ValueMap::resolveClbit(uint32_t clbit) const {
    uint32_t value = clbitToValue.at(clbit);
    if (value == UNSET) {
        jeff_qiskitc::fail("qiskit_to_jeff::ValueMap::resolveClbit: no value for clbit {}", clbit);
    }
    return value;
}

void ValueMap::recordClbit(uint32_t clbit, uint32_t value) { clbitToValue.at(clbit) = value; }

std::vector<uint32_t> ValueMap::targets() const {
    std::vector<uint32_t> result;
    result.reserve(qubitToValue.size() + clbitToValue.size());
    for (size_t q = 0; q < qubitToValue.size(); q++) {
        result.push_back(resolveQubit(q));
    }
    for (size_t c = 0; c < clbitToValue.size(); c++) {
        result.push_back(resolveClbit(c));
    }
    return result;
}

} // namespace qiskit_to_jeff
