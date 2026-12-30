# ghz-star

This program prepares an `n`-qubit GHZ state. Each iteration applies a `CX` gate
from `q[0]` to the next qubit in the register.

| Program Type                 | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                           | Arb. Size | Composite |
| ---------------------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ---------------------------------------------------- | --------- | --------- |
| GHZ State Preparation (star) | ✔️       | ❌      | ✔️     | ❌     | ❌    | ❌    | ❌       | ❌    | [Wikipedia](https://en.wikipedia.org/wiki/GHZ_state) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
