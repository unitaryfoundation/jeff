# vqe

This variational quantum eigensolver (VQE) estimates the ground-state energy of
an open Ising chain of `n` qubits. Each run starts with zero angles and performs
one optimization sweep of a depth-one [VQE ansatz](../vqe-ansatz/README.md).

The program takes one training shot per measurement basis and shift. It branches
on the basis index and selects each angle update from the measured energies. It
returns fresh $Z$- and $X$-basis samples for evaluating the energy.

| Program Type | StatIter | DynIter | DynIdx | DynVal | CCond | QCond    | DynAlloc | Reuse | References                               | Arb. Size | Composite |
| ------------ | -------- | ------- | ------ | ------ | ----- | -------- | -------- | ----- | ---------------------------------------- | --------- | --------- |
| VQE          | ✔️       | ❌      | ✔️     | ✔️     | ✔️    | `select` | ❌       | ✔️    | [Paper](https://arxiv.org/abs/1304.3061) | ✔️        | ✔️        |

[Feature definitions](../README.md#feature-matrix)
