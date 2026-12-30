# syndrome-measurement-and-correction

This program encodes half of a Bell pair in a repetition code on an odd number
`n` of data qubits. It injects up to $(n-1)/2$ bit flips, measures the syndrome,
and corrects the errors. The scans have fixed bounds even when the error limit
is reached early. A zero result indicates successful recovery.

| Program Type                        | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                                                                    | arbitrary-size |
| ----------------------------------- | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | --------------------------------------------------------------------------------------------- | -------------- |
| Syndrome Measurement and Correction | ✔️                       | ❌                        | ✔️                     | ❌                       | ❌                                          | ✔️                                  | ❌                       | ❌          | [Roffe](https://arxiv.org/abs/1907.11157), [Liepelt et al.](https://arxiv.org/abs/2308.08909) | ✔️             |
