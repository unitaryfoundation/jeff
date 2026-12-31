# iqpe

This benchmark program implements Iterative Quantum Phase Estimation (iQPE). It
estimates the eigenphase $3/16$ in turns to `n` bits with one reused query qubit
and one eigenstate qubit.

| Program Type                              | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                      | arbitrary-size |
| ----------------------------------------- | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | ----------------------------------------------- | -------------- |
| Iterative Quantum Phase Estimation (iQPE) | ✔️                       | ❌                        | ❌                     | ✔️                       | ☑️                                          | ❌                                  | ❌                       | ✔️          | [Paper](https://arxiv.org/abs/quant-ph/0610214) | ✔️             |
