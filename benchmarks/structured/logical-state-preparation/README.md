# logical-state-preparation

This program prepares logical zero in a planar surface code of distance `n`. It
uses ideal syndrome measurements without additional verification rounds. The
first defect in each column determines where the correction scan starts. The
result is zero if decoding succeeds.

| Program Type              | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                              | arbitrary-size |
| ------------------------- | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | ------------------------------------------------------- | -------------- |
| Logical State Preparation | ✔️                       | ✔️                        | ✔️                     | ❌                       | ❌                                          | ✔️                                  | ❌                       | ❌          | [Dennis et al.](https://arxiv.org/abs/quant-ph/0110143) | ✔️             |
