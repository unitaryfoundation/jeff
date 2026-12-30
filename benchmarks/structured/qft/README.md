# qft

This program applies the quantum Fourier transform (QFT) to `n` qubits in the
all-zero state. It measures the transformed register in conventional bit order.

| Program Type                    | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                                     | Arb. Size | Composite |
| ------------------------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | -------------------------------------------------------------- | --------- | --------- |
| Quantum Fourier Transform (QFT) | ✔️       | ❌      | ✔️     | ✔️     | ❌    | ❌    | ❌       | ❌    | [Nielsen and Chuang](https://doi.org/10.1017/CBO9780511976667) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
