# block-encoding

This program encodes $(3I + X^{\otimes n})/4$ on `n` data qubits with one
ancilla. The first output bit records the ancilla measurement. If the result is
one, the program applies $Z$ to the first data qubit. The second bit records the
$X$-basis parity of the data qubits.

| Program Type   | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                                                                            | Arb. Size | Composite |
| -------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ----------------------------------------------------------------------------------------------------- | --------- | --------- |
| Block Encoding | ✔️       | ❌      | ✔️     | ❌     | ❌    | ✔️    | ❌       | ❌    | [Low and Chuang](https://arxiv.org/abs/1610.06546), [Gilyén et al.](https://arxiv.org/abs/1806.01838) | ✔️        | ✔️        |

[Feature definitions](../README.md#feature-matrix)
