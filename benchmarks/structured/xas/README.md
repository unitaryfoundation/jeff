# xas

This program samples the normalized dipole correlation of an `n`-site ring at
$t=\pi/6$. Two Hadamard tests return one bit each for the real and imaginary
parts. For each bit, count zero as $+1$ and one as $-1$.

| Program Type                  | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                          | Arb. Size | Composite |
| ----------------------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | --------------------------------------------------- | --------- | --------- |
| X-Ray Absorption Spectroscopy | ✔️       | ❌      | ✔️     | ✔️     | ❌    | ❌    | ❌       | ❌    | [Fomichev et al.](https://arxiv.org/abs/2405.11015) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
