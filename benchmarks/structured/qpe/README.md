# qpe

This benchmark program implements Quantum Phase Estimation (QPE) for a phase
gate with eigenphase $3/16$ in turns. It uses `n - 1` query qubits and one
eigenstate qubit.

| Program Type                   | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                                     | arbitrary-size |
| ------------------------------ | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | -------------------------------------------------------------- | -------------- |
| Quantum Phase Estimation (QPE) | ✔️                       | ❌                        | ✔️                     | ✔️                       | ☑️                                          | ❌                                  | ❌                       | ❌          | [Nielsen and Chuang](https://doi.org/10.1017/CBO9780511976667) | ✔️             |

## Constraints & Concerns

- The size parameter `n` must be at least 2.
