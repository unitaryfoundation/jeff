# fan-out

This program uses `n` controls, one target, and `n - 1` clean ancillas. It
distributes controlled phase gates of angle $\pi/2$ over the target and
ancillas, then uncomputes the fan-out. Both registers are allocated before the
loops.

| Program Type                         | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                                 | Arb. Size | Composite |
| ------------------------------------ | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ---------------------------------------------------------- | --------- | --------- |
| Parallelization with quantum fan-out | ✔️       | ❌      | ✔️     | ❌     | ❌    | ❌    | ❌       | ❌    | [Høyer and Špalek](https://arxiv.org/abs/quant-ph/0208043) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
