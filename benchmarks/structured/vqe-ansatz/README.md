# vqe-ansatz

This program prepares an `n`-qubit trial state with three layers of $R_y$
rotations separated by two linear CNOT chains. Supply `thetas` as an array of
`3 * n` double-precision angles in radians, ordered by layer and then by qubit.
The program measures the trial state. For an optimization loop inside the
program, see [VQE](../vqe/README.md).

| Program Type                      | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                               | Arb. Size | Composite |
| --------------------------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ---------------------------------------- | --------- | --------- |
| VQE Ansatz with Fixed Repetitions | ✔️       | ❌      | ✔️     | ✔️     | ❌    | ❌    | ❌       | ❌    | [Paper](https://arxiv.org/abs/1304.3061) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
