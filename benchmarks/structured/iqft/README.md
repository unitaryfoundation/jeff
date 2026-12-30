# iqft

This program implements the semiclassical QFT on an all-zero input with `n`
result bits. It measures and resets the same qubit in each iteration. Earlier
measurements update the next correction angle through arithmetic.

| Program Type                               | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                                                 | Arb. Size | Composite |
| ------------------------------------------ | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | -------------------------------------------------------------------------- | --------- | --------- |
| Iterative Quantum Fourier Transform (iQFT) | ✔️       | ❌      | ❌     | ✔️     | ❌    | ❌    | ❌       | ✔️    | [Paper](https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.76.3228) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
