# toffoli-heavy

This program prepares `n` triples of data qubits in uniform superposition. For
each triple, it allocates an ancilla, computes a partial product, uses it to
update the target, then uncomputes and frees the ancilla. The target gives the
parity of the number of triples in state $|111\rangle$.

| Program Type           | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                                                                                   | Arb. Size | Composite |
| ---------------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ------------------------------------------------------------------------------------------------------------ | --------- | --------- |
| Toffoli-heavy Circuits | ✔️       | ❌      | ✔️     | ❌     | ❌    | ❌    | ✔️       | ❌    | [Podolskii and Sherstov](https://arxiv.org/abs/1711.10661), [Baker et al.](https://arxiv.org/abs/1904.01671) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
