# vqe

This variational quantum eigensolver (VQE) estimates the ground-state energy of
an open Ising chain of `n` qubits. Each run starts with zero angles and performs
one optimization sweep of a depth-one [VQE ansatz](../vqe-ansatz/README.md). It
uses one training shot per basis and shift. The loop index selects the
measurement basis, and the measured energies select each angle update. The
output contains fresh $Z$- and $X$-basis samples for evaluating the energy.

| Program Type | StatIter | DynIter | DynIdx | DynVal | CCond | QCond    | DynAlloc | Reuse | References                               | Arb. Size | Composite |
| ------------ | -------- | ------- | ------ | ------ | ----- | -------- | -------- | ----- | ---------------------------------------- | --------- | --------- |
| VQE          | ✔️       | ❌      | ✔️     | ✔️     | ✔️    | `select` | ❌       | ✔️    | [Paper](https://arxiv.org/abs/1304.3061) | ✔️        | ✔️        |

[Feature definitions](../README.md#feature-matrix)
