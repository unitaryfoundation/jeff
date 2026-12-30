# vqe

This variational quantum eigensolver (VQE) estimates the ground-state energy of
an open Ising chain of `n` qubits. Each run starts with zero angles and performs
one optimization sweep of a depth-one [VQE ansatz](../vqe-ansatz/README.md).

The program takes one training shot per measurement basis and shift. It branches
on the basis index and selects each angle update from the measured energies. It
returns fresh $Z$- and $X$-basis samples for evaluating the energy.

| Program Type | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                               | arbitrary-size |
| ------------ | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | ---------------------------------------- | -------------- |
| VQE          | ✔️                       | ❌                        | ✔️                     | ✔️                       | ✔️                                          | ☑️                                  | ❌                       | ✔️          | [Paper](https://arxiv.org/abs/1304.3061) | ✔️             |
