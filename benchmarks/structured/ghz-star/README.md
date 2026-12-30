# ghz-star

This benchmark program is an implementation of GHZ state preparation that sets
up a fully entangled state by applying `CX` gates in a star-like layout to
`q[0]` and each other qubit through a `for` loop.

| Program Type                 | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                           | Arb. Size | Composite |
| ---------------------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ---------------------------------------------------- | --------- | --------- |
| GHZ State Preparation (star) | ✔️       | ❌      | ✔️     | ❌     | ❌    | ❌    | ❌       | ❌    | [Wikipedia](https://en.wikipedia.org/wiki/GHZ_state) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
