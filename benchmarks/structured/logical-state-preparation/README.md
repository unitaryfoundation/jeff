# logical-state-preparation

This program prepares logical zero in a planar surface code of distance `n`. It
uses ideal syndrome measurements to apply $Z$ corrections column by column. A
zero result indicates successful decoding.

| Program Type              | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                              | arbitrary-size |
| ------------------------- | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | ------------------------------------------------------- | -------------- |
| Logical State Preparation | ✔️                       | ❌                        | ✔️                     | ❌                       | ❌                                          | ✔️                                  | ❌                       | ❌          | [Dennis et al.](https://arxiv.org/abs/quant-ph/0110143) | ✔️             |
