# fan-out

This program distributes controlled phase gates of angle $\pi/2$ over a target
and `n - 1` clean ancillas using `n` controls. It allocates both registers
before the loops and uncomputes the fan-out before measuring the controls and
target.

| Program Type                         | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                                                                          | arbitrary-size |
| ------------------------------------ | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | --------------------------------------------------------------------------------------------------- | -------------- |
| Parallelization with quantum fan-out | ✔️                       | ❌                        | ✔️                     | ❌                       | ❌                                          | ❌                                  | ❌                       | ❌          | [Hoyer and Spalek](https://www.theoryofcomputing.org/articles/v001a005/v001a005.pdf), Figs. 4 and 5 | ✔️             |
