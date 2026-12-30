# ml-qae

These circuits implement maximum-likelihood quantum amplitude estimation
(ML-QAE) for the all-ones string on `n` qubits. Its initial probability is
$0.2$. Rounds 0, 1, and 2 apply zero, one, and two Grover iterations,
respectively.

Run the three circuits for the same width independently. Use their counts to fit
the maximum-likelihood estimate on the host.

| Qubits | Round 0                               | Round 1                               | Round 2                               |
| ------ | ------------------------------------- | ------------------------------------- | ------------------------------------- |
| 3      | [3, round 0](./ml-qae_3_round_0.jeff) | [3, round 1](./ml-qae_3_round_1.jeff) | [3, round 2](./ml-qae_3_round_2.jeff) |
| 5      | [5, round 0](./ml-qae_5_round_0.jeff) | [5, round 1](./ml-qae_5_round_1.jeff) | [5, round 2](./ml-qae_5_round_2.jeff) |
| 7      | [7, round 0](./ml-qae_7_round_0.jeff) | [7, round 1](./ml-qae_7_round_1.jeff) | [7, round 2](./ml-qae_7_round_2.jeff) |

| Program Type | statically-bounded loops | dynamically-bounded loops | dynamic qubit indexing | dynamic classical values | conditionals on originally classical values | conditionals on measurement results | dynamic qubit allocation | qubit reuse | references                                | arbitrary-size |
| ------------ | ------------------------ | ------------------------- | ---------------------- | ------------------------ | ------------------------------------------- | ----------------------------------- | ------------------------ | ----------- | ----------------------------------------- | -------------- |
| ML-QAE       | ✔️                       | ❌                        | ✔️                     | ❌                       | ❌                                          | ❌                                  | ❌                       | ❌          | [Paper](https://arxiv.org/abs/1904.10246) | ✔️             |
