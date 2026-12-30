# fan-out

This program distributes controlled phase gates of angle $\pi/2$ over a target
and `n - 1` clean ancillas using `n` controls. It allocates both registers
before the loops and uncomputes the fan-out before measuring the controls and
target.

| Program Type                         | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                                 | Arb. Size | Composite |
| ------------------------------------ | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ---------------------------------------------------------- | --------- | --------- |
| Parallelization with quantum fan-out | ✔️       | ❌      | ✔️     | ❌     | ❌    | ❌    | ❌       | ❌    | [Høyer and Špalek](https://arxiv.org/abs/quant-ph/0208043) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
