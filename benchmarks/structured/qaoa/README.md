# qaoa

This program applies two layers of the quantum approximate optimization
algorithm (QAOA) for MaxCut on an unweighted cycle of `n` vertices. Supply
`gammas` and `betas` in that order. Each input is an array of two
double-precision angles in radians, one per layer. The measured bits assign
vertices to the two sides of the cut.

| Program Type                | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                               | Arb. Size | Composite |
| --------------------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ---------------------------------------- | --------- | --------- |
| QAOA with Fixed Repetitions | ✔️       | ❌      | ✔️     | ✔️     | ❌    | ❌    | ❌       | ❌    | [Paper](https://arxiv.org/abs/1411.4028) | ✔️        | ❌        |

[Feature definitions](../README.md#feature-matrix)
