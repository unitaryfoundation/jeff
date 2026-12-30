# iqft

This benchmark program is an implementation of the semiclassical Quantum Fourier
Transform, called Iterative Quantum Fourier Transform (iQFT) in the benchmark
table. It measures and resets one qubit per iteration and uses earlier
measurement results for phase corrections. The size parameter `n` is the number
of result bits.

| Program Type                               | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                                                 | Arb. Size | Composite |
| ------------------------------------------ | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | -------------------------------------------------------------------------- | --------- | --------- |
| Iterative Quantum Fourier Transform (iQFT) | ✔️       | ❌      | ❌     | ✔️     | ❌    | ❌    | ❌       | ✔️    | [Paper](https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.76.3228) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
