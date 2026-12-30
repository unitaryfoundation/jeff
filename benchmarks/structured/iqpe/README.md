# iqpe

This program estimates the eigenphase $3/16$ (in turns) of a phase gate to `n`
bits. It uses one eigenstate qubit and one query qubit. Each iteration measures
and resets the query qubit and updates the next correction angle from the
result.

| Program Type                              | StatIter | DynIter | DynIdx | DynVal | CCond    | QCond | DynAlloc | Reuse | References                                      | Arb. Size | Composite |
| ----------------------------------------- | -------- | ------- | ------ | ------ | -------- | ----- | -------- | ----- | ----------------------------------------------- | --------- | --------- |
| Iterative Quantum Phase Estimation (iQPE) | ✔️       | ❌      | ❌     | ✔️     | `select` | ❌    | ❌       | ✔️    | [Paper](https://arxiv.org/abs/quant-ph/0610214) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
