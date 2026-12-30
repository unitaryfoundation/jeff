# logical-state-preparation

This program prepares logical zero in a planar surface code of distance `n`. It
uses ideal syndrome measurements without additional verification rounds. The
first defect in each column determines where the correction scan starts. The
result is zero if decoding succeeds.

| Program Type              | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                              | Arb. Size | Composite |
| ------------------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ------------------------------------------------------- | --------- | --------- |
| Logical State Preparation | ✔️       | ✔️      | ✔️     | ❌     | ❌    | ✔️    | ❌       | ❌    | [Dennis et al.](https://arxiv.org/abs/quant-ph/0110143) | ✔️        | ✔️        |

[Feature definitions](../README.md#feature-matrix)
