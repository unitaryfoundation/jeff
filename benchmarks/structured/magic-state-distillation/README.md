# magic-state-distillation

This program implements Litinski's 15-to-1 magic state distillation circuit. The
filename gives the number of concatenated levels. Each level uses five qubits.
Higher levels consume the preceding level's output states through
measurement-dependent corrections. Separate bits report rejection and the final
state check.

| Program Type             | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                   | arbitrary-size |
| ------------------------ | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | -------------------------------------------- | -------------- |
| Magic State Distillation | ❌                       | ❌                        | ❌                     | ❌                       | ❌                                          | ✔️                                  | ❌                       | ✔️          | [Litinski](https://arxiv.org/abs/1905.06903) | ✔️             |
