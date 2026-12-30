# ghz-linear

This program prepares an `n`-qubit GHZ state. Each iteration applies a `CX` gate
from `q[i - 1]` to `q[i]` along a chain of neighboring qubits.

| Program Type                   | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                           | Arb. Size | Composite |
| ------------------------------ | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ---------------------------------------------------- | --------- | --------- |
| GHZ State Preparation (linear) | ✔️       | ❌      | ✔️     | ❌     | ❌    | ❌    | ❌       | ❌    | [Wikipedia](https://en.wikipedia.org/wiki/GHZ_state) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
