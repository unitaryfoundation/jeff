# repeat-until-success

This benchmark program implements the Paetznick--Svore repeat-until-success
gadget with $X$ replaced by $X^{\otimes n}$. Each attempt measures and reuses
one ancilla. After success, the program returns the parity of a
$Y \otimes X^{\otimes(n-1)}$ measurement on the `n` data qubits.

| Program Type         | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                               | Arb. Size | Composite |
| -------------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ---------------------------------------- | --------- | --------- |
| Repeat-Until-Success | ✔️       | ✔️      | ✔️     | ❌     | ❌    | ✔️    | ❌       | ✔️    | [Paper](https://arxiv.org/abs/1311.1074) | ✔️        | ✔️        |

[Feature definitions](../README.md#feature-matrix)
