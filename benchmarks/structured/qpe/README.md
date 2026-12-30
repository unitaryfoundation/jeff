# qpe

This program estimates the eigenphase $3/16$ (in turns) of a phase gate using
`n - 1` query qubits and one eigenstate qubit. It applies the inverse QFT to the
query register before measurement.

| Program Type                   | StatIter | DynIter | DynIdx | DynVal | CCond    | QCond | DynAlloc | Reuse | References                                                     | Arb. Size | Composite |
| ------------------------------ | -------- | ------- | ------ | ------ | -------- | ----- | -------- | ----- | -------------------------------------------------------------- | --------- | --------- |
| Quantum Phase Estimation (QPE) | ✔️       | ❌      | ✔️     | ✔️     | `select` | ❌    | ❌       | ❌    | [Nielsen and Chuang](https://doi.org/10.1017/CBO9780511976667) | ✔️        | ❌        |

## Constraints & Concerns

- The size parameter `n` must be at least 2.

[Feature definitions](../README.md#feature-matrix)
