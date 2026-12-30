# shor

This program implements the order-finding part of Shor's algorithm with base
two. The filename gives the modulus. The program reuses one query qubit for
phase estimation. Earlier measurements update the phase correction for later
iterations.

| Program Type     | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                                                                           | Arb. Size | Composite |
| ---------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ---------------------------------------------------------------------------------------------------- | --------- | --------- |
| Shor's Algorithm | ✔️       | ❌      | ✔️     | ✔️     | ❌    | ❌    | ❌       | ✔️    | [Shor](https://arxiv.org/abs/quant-ph/9508027), [Beauregard](https://arxiv.org/abs/quant-ph/0205095) | ✔️        | ✔️        |

[Feature definitions](../README.md#feature-matrix)
