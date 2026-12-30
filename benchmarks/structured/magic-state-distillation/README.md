# magic-state-distillation

The suffix gives the number of concatenated levels in Litinski's 15-to-1
circuit. Each level uses five qubits. Higher levels call the preceding level and
consume its output states through measurement-dependent corrections. The program
reports rejection and the final state check in separate bits.

| Program Type             | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                   | Arb. Size | Composite |
| ------------------------ | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | -------------------------------------------- | --------- | --------- |
| Magic State Distillation | ❌       | ❌      | ❌     | ❌     | ❌    | ✔️    | ❌       | ✔️    | [Litinski](https://arxiv.org/abs/1905.06903) | ✔️        | ✔️        |

[Feature definitions](../README.md#feature-matrix)
