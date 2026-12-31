# qaoa

This program applies two layers of the quantum approximate optimization
algorithm (QAOA) for MaxCut on an unweighted cycle of `n` vertices. The measured
bits assign vertices to the two sides of the cut.

Supply `gammas` and `betas` in that order. Each array contains two
double-precision angles in radians, one per layer.

| Program Type                | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                               | arbitrary-size |
| --------------------------- | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | ---------------------------------------- | -------------- |
| QAOA with Fixed Repetitions | ✔️                       | ❌                        | ✔️                     | ✔️                       | ❌                                          | ❌                                  | ❌                       | ❌          | [Paper](https://arxiv.org/abs/1411.4028) | ✔️             |
