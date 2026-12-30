# grover-weak-measurement

This program searches for the all-ones string on `n - 1` search qubits. After
each Grover iteration it weakly measures the marked-state predicate with a probe
of strength $\kappa=2^{-(n-1)/2}$. Outcome zero leaves the probe ready for
another iteration. Outcome one ends the search.

| Program Type                          | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                                                | arbitrary-size |
| ------------------------------------- | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | ------------------------------------------------------------------------- | -------------- |
| Grover's Search with Weak Measurement | ❌                       | ✔️                        | ❌                     | ❌                       | ❌                                          | ✔️                                  | ❌                       | ✔️          | [Paper](https://iopscience.iop.org/article/10.1088/2058-9565/ac47f1/meta) | ✔️             |
