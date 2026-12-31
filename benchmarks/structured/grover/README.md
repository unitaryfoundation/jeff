# grover

This program uses Grover's algorithm to search for the all-ones string on
`n - 1` search qubits. The phase oracle uses no flag qubit.

| Program Type              | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                      | arbitrary-size |
| ------------------------- | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | ----------------------------------------------- | -------------- |
| Grover's Search Algorithm | ✔️                       | ❌                        | ✔️                     | ❌                       | ❌                                          | ❌                                  | ❌                       | ❌          | [Paper](https://arxiv.org/abs/quant-ph/9605043) | ✔️             |

## Constraints & Concerns

- The size parameter `n` must be at least 3.
