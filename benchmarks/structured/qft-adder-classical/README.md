# qft-adder-classical

This benchmark program implements the constant-input form of the QFT adder. It
adds the classical value $5$ to an `n`-qubit accumulator initialized to $1$ and
returns the sum modulo $2^n$.

| Program Type                                 | StatIter | DynIter | DynIdx | DynVal | CCond | QCond | DynAlloc | Reuse | References                                                   | Arb. Size | Composite |
| -------------------------------------------- | -------- | ------- | ------ | ------ | ----- | ----- | -------- | ----- | ------------------------------------------------------------ | --------- | --------- |
| QFT adder (classical input, single register) | ✔️       | ❌      | ✔️     | ✔️     | ❌    | ❌    | ❌       | ❌    | [Beauregard](https://arxiv.org/abs/quant-ph/0205095), Fig. 3 | ✔️        | ❌        |

## Constraints & Concerns

- The size parameter `n` must be at least 3.

[Feature definitions](../README.md#feature-matrix)
