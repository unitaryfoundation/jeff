# grover-weak-measurement

This program searches for the all-ones string on `n - 1` search qubits. After
each Grover iteration it weakly measures the marked-state predicate with a probe
of strength $\kappa=2^{-(n-1)/2}$. Outcome zero leaves the probe ready for
another iteration. Outcome one ends the search.

| Program Type                          | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                                     | Arb. Size | Composite |
| ------------------------------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | -------------------------------------------------------------- | --------- | --------- |
| Grover's Search with Weak Measurement | ❌       | ✔️      | ❌     | ❌     | ❌    | ✔️    | ❌       | ✔️    | [Andrés-Martínez and Heunen](https://arxiv.org/abs/2009.08832) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
