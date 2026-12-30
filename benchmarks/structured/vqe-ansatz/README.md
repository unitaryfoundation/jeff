# vqe-ansatz

This program prepares and measures an `n`-qubit trial state with three layers of
$R_y$ rotations separated by two linear CNOT chains.

Supply `thetas` as an array of `3 * n` double-precision angles in radians,
ordered by layer and then by qubit. The [full VQE benchmark](../vqe/README.md)
updates its own angles.

| Program Type                      | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                               | arbitrary-size |
| --------------------------------- | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | ---------------------------------------- | -------------- |
| VQE Ansatz with Fixed Repetitions | ✔️                       | ❌                        | ✔️                     | ✔️                       | ❌                                          | ❌                                  | ❌                       | ❌          | [Paper](https://arxiv.org/abs/1304.3061) | ✔️             |
