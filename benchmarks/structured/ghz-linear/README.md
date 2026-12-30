# ghz-linear

This benchmark program is an implementation of GHZ state preparation that sets
up a fully entangled state by applying `CX` gates linearly to _nearest neighbor_
qubits through a `for` loop.

| Program Type                   | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                           | Arb. Size | Composite |
| ------------------------------ | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ---------------------------------------------------- | --------- | --------- |
| GHZ State Preparation (linear) | ✔️       | ❌      | ✔️     | ❌     | ❌    | ❌    | ❌       | ❌    | [Wikipedia](https://en.wikipedia.org/wiki/GHZ_state) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
