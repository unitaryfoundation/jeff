# toffoli-heavy

This program prepares `n` triples of data qubits in uniform superposition. For
each triple, it allocates an ancilla, computes a partial product, uses it to
update the target, then uncomputes and frees the ancilla. The target gives the
parity of the number of triples in state $|111\rangle$.

| Program Type           | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                | arbitrary-size |
| ---------------------- | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | ----------------------------------------- | -------------- |
| Toffoli-heavy Circuits | ✔️                       | ❌                        | ✔️                     | ❌                       | ❌                                          | ❌                                  | ✔️                       | ❌          | [Paper](https://arxiv.org/abs/1904.01671) | ✔️             |
