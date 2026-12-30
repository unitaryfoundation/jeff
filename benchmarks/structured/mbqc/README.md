# mbqc

This program prepares a linear cluster of `n` qubits, with `n` at least five.
The first four measurements implement a single-qubit rotation. Each additional
cluster qubit adds one gate teleportation step. Earlier outcomes determine the
measurement angles and final corrections. The result is zero if the corrected
state passes the final check.

| Program Type                          | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                                                                                         | Arb. Size | Composite |
| ------------------------------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ------------------------------------------------------------------------------------------------------------------ | --------- | --------- |
| Measurement-based quantum computation | ✔️       | ❌      | ✔️     | ✔️     | ❌    | ✔️    | ❌       | ❌    | [Raussendorf et al.](https://arxiv.org/abs/quant-ph/0301052), [Alexander et al.](https://arxiv.org/abs/1605.08053) | ✔️        | ✔️        |

[Feature definitions](../README.md#feature-matrix)
