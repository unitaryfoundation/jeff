# shor

This program implements the order-finding part of Shor's algorithm with base
two. The filename gives the modulus. The program reuses one query qubit for
phase estimation. Earlier measurements update the phase correction for later
iterations.

| Program Type     | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                      | arbitrary-size |
| ---------------- | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | ----------------------------------------------- | -------------- |
| Shor's Algorithm | ✔️                       | ❌                        | ✔️                     | ✔️                       | ❌                                          | ❌                                  | ❌                       | ✔️          | [Paper](https://arxiv.org/abs/quant-ph/9508027) | ✔️             |
