# xas

This program samples the normalized dipole correlation of an `n`-site ring at
$t=\pi/6$. Two Hadamard tests return one bit each for the real and imaginary
parts. For each bit, count zero as $+1$ and one as $-1$.

| Program Type                  | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                                                                         | arbitrary-size |
| ----------------------------- | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | -------------------------------------------------------------------------------------------------- | -------------- |
| X-Ray Absorption Spectroscopy | ✔️                       | ❌                        | ✔️                     | ✔️                       | ❌                                          | ❌                                  | ❌                       | ❌          | [Paper](https://arxiv.org/abs/2405.11015), [Tutorial](https://pennylane.ai/qml/demos/tutorial_xas) | ✔️             |
