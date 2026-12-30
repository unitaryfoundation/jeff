# block-encoding

This program encodes $(3I + X^{\otimes n})/4$ on `n` data qubits with one
ancilla. The first output bit records the ancilla measurement. If the result is
one, the program applies $Z$ to the first data qubit. The second bit records the
$X$-basis parity of the data qubits.

| Program Type   | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                                                                            | arbitrary-size |
| -------------- | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | ----------------------------------------------------------------------------------------------------- | -------------- |
| Block Encoding | ✔️                       | ❌                        | ✔️                     | ❌                       | ❌                                          | ✔️                                  | ❌                       | ❌          | [Low and Chuang](https://arxiv.org/abs/1610.06546), [Gilyén et al.](https://arxiv.org/abs/1806.01838) | ✔️             |
