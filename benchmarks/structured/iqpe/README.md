# iqpe

This benchmark program implements Iterative Quantum Phase Estimation (iQPE). It
estimates the eigenphase $3/16$ in turns to `n` bits with one reused query qubit
and one eigenstate qubit.

| Program Type                              | StatIter | DynIter | DynIdx | DynVal | CCond    | QCond | DynAlloc | Reuse | References                                      | Arb. Size | Composite |
| ----------------------------------------- | -------- | ------- | ------ | ------ | -------- | ----- | -------- | ----- | ----------------------------------------------- | --------- | --------- |
| Iterative Quantum Phase Estimation (iQPE) | ✔️       | ❌      | ❌     | ✔️     | `select` | ❌    | ❌       | ✔️    | [Paper](https://arxiv.org/abs/quant-ph/0610214) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
