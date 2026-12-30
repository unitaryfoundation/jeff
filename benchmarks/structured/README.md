# Structured Benchmark Programs

This collection covers every benchmark in Table IV of
[Why Are We Unrolling? The Importance of Structured Quantum Programs for Compilation](https://arxiv.org/html/2609.16171v1).
The two GHZ topologies have separate entries. Use the binary `.jeff` files for
benchmarking.

## Benchmark Program Tracker

### Implemented Benchmark Programs

The numbers in the table give the size parameter defined in each program's
README. Shor's algorithm uses the modulus, and magic state distillation uses the
number of levels. Teleportation has a fixed size. ML-QAE has three independent
circuits per size.

The QC MLIR files are representative examples for **inspection only**. QC is one
of the MLIR dialects in the
[MQT Compiler Collection (`mqt-cc`)](https://mqt.readthedocs.io/projects/core/en/latest/mlir/index.html),
which is part of [MQT Core](https://github.com/munich-quantum-toolkit/core).

| Program                                                                                | `jeff`                                                                                                                                                                                                                                                              | QC MLIR reference                                                                      |
| -------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------- |
| [Quantum Teleportation](./teleportation/README.md)                                     | [✔️](./teleportation/teleportation.jeff)                                                                                                                                                                                                                            | [✔️](./teleportation/teleportation.qc.mlir)                                            |
| [Grover's Search Algorithm](./grover/README.md)                                        | [3](./grover/grover_3.jeff), [5](./grover/grover_5.jeff), [7](./grover/grover_7.jeff)                                                                                                                                                                               | [3](./grover/grover.qc.mlir)                                                           |
| [GHZ State Preparation (linear)](./ghz-linear/README.md)                               | [3](./ghz-linear/ghz-linear_3.jeff), [5](./ghz-linear/ghz-linear_5.jeff), [7](./ghz-linear/ghz-linear_7.jeff)                                                                                                                                                       | [3](./ghz-linear/ghz-linear.qc.mlir)                                                   |
| [GHZ State Preparation (star)](./ghz-star/README.md)                                   | [3](./ghz-star/ghz-star_3.jeff), [5](./ghz-star/ghz-star_5.jeff), [7](./ghz-star/ghz-star_7.jeff)                                                                                                                                                                   | [3](./ghz-star/ghz-star.qc.mlir)                                                       |
| [Quantum Fourier Transform (QFT)](./qft/README.md)                                     | [3](./qft/qft_3.jeff), [5](./qft/qft_5.jeff), [7](./qft/qft_7.jeff)                                                                                                                                                                                                 | [3](./qft/qft.qc.mlir)                                                                 |
| [Quantum Phase Estimation (QPE)](./qpe/README.md)                                      | [3](./qpe/qpe_3.jeff), [5](./qpe/qpe_5.jeff), [7](./qpe/qpe_7.jeff)                                                                                                                                                                                                 | [3](./qpe/qpe.qc.mlir)                                                                 |
| [Iterative Quantum Fourier Transform (iQFT)](./iqft/README.md)                         | [3](./iqft/iqft_3.jeff), [5](./iqft/iqft_5.jeff), [7](./iqft/iqft_7.jeff)                                                                                                                                                                                           | [3](./iqft/iqft.qc.mlir)                                                               |
| [Iterative Quantum Phase Estimation (iQPE)](./iqpe/README.md)                          | [3](./iqpe/iqpe_3.jeff), [5](./iqpe/iqpe_5.jeff), [7](./iqpe/iqpe_7.jeff)                                                                                                                                                                                           | [3](./iqpe/iqpe.qc.mlir)                                                               |
| [Quantum Multiplexer](./multiplexer/README.md)                                         | [3](./multiplexer/multiplexer_3.jeff), [5](./multiplexer/multiplexer_5.jeff), [7](./multiplexer/multiplexer_7.jeff)                                                                                                                                                 | [3](./multiplexer/multiplexer.qc.mlir)                                                 |
| [QFT adder (quantum input, two registers)](./qft-adder-quantum/README.md)              | [3](./qft-adder-quantum/qft-adder-quantum_3.jeff), [5](./qft-adder-quantum/qft-adder-quantum_5.jeff), [7](./qft-adder-quantum/qft-adder-quantum_7.jeff)                                                                                                             | [3](./qft-adder-quantum/qft-adder-quantum.qc.mlir)                                     |
| [QFT adder (classical input, single register)](./qft-adder-classical/README.md)        | [3](./qft-adder-classical/qft-adder-classical_3.jeff), [5](./qft-adder-classical/qft-adder-classical_5.jeff), [7](./qft-adder-classical/qft-adder-classical_7.jeff)                                                                                                 | [3](./qft-adder-classical/qft-adder-classical.qc.mlir)                                 |
| [Controlled multiplication modulo N](./controlled-multiplication-modulo-n/README.md)   | [3](./controlled-multiplication-modulo-n/controlled-multiplication-modulo-n_3.jeff), [5](./controlled-multiplication-modulo-n/controlled-multiplication-modulo-n_5.jeff), [7](./controlled-multiplication-modulo-n/controlled-multiplication-modulo-n_7.jeff)       | [3](./controlled-multiplication-modulo-n/controlled-multiplication-modulo-n.qc.mlir)   |
| [Repeat-Until-Success](./repeat-until-success/README.md)                               | [3](./repeat-until-success/repeat-until-success_3.jeff), [5](./repeat-until-success/repeat-until-success_5.jeff), [7](./repeat-until-success/repeat-until-success_7.jeff)                                                                                           | [3](./repeat-until-success/repeat-until-success.qc.mlir)                               |
| [Block Encoding](./block-encoding/README.md)                                           | [3](./block-encoding/block-encoding_3.jeff), [5](./block-encoding/block-encoding_5.jeff), [7](./block-encoding/block-encoding_7.jeff)                                                                                                                               | [3](./block-encoding/block-encoding.qc.mlir)                                           |
| [Grover's Search with Weak Measurement](./grover-weak-measurement/README.md)           | [3](./grover-weak-measurement/grover-weak-measurement_3.jeff), [5](./grover-weak-measurement/grover-weak-measurement_5.jeff), [7](./grover-weak-measurement/grover-weak-measurement_7.jeff)                                                                         | [3](./grover-weak-measurement/grover-weak-measurement.qc.mlir)                         |
| [Shor's Algorithm](./shor/README.md)                                                   | [15](./shor/shor_15.jeff), [21](./shor/shor_21.jeff), [35](./shor/shor_35.jeff)                                                                                                                                                                                     | [15](./shor/shor.qc.mlir)                                                              |
| [X-Ray Absorption Spectroscopy](./xas/README.md)                                       | [3](./xas/xas_3.jeff), [5](./xas/xas_5.jeff), [7](./xas/xas_7.jeff)                                                                                                                                                                                                 | [3](./xas/xas.qc.mlir)                                                                 |
| [ML-QAE](./ml-qae/README.md)                                                           | [3, 5, 7 (three rounds each)](./ml-qae/README.md)                                                                                                                                                                                                                   | [3, round 2](./ml-qae/ml-qae.qc.mlir)                                                  |
| [Toffoli-heavy Circuits](./toffoli-heavy/README.md)                                    | [3](./toffoli-heavy/toffoli-heavy_3.jeff), [5](./toffoli-heavy/toffoli-heavy_5.jeff), [7](./toffoli-heavy/toffoli-heavy_7.jeff)                                                                                                                                     | [3](./toffoli-heavy/toffoli-heavy.qc.mlir)                                             |
| [Parallelization with quantum fan-out](./fan-out/README.md)                            | [3](./fan-out/fan-out_3.jeff), [5](./fan-out/fan-out_5.jeff), [7](./fan-out/fan-out_7.jeff)                                                                                                                                                                         | [3](./fan-out/fan-out.qc.mlir)                                                         |
| [Magic State Distillation](./magic-state-distillation/README.md)                       | [1](./magic-state-distillation/magic-state-distillation_1.jeff), [2](./magic-state-distillation/magic-state-distillation_2.jeff), [3](./magic-state-distillation/magic-state-distillation_3.jeff)                                                                   | [2](./magic-state-distillation/magic-state-distillation.qc.mlir)                       |
| [Logical State Preparation](./logical-state-preparation/README.md)                     | [3](./logical-state-preparation/logical-state-preparation_3.jeff), [5](./logical-state-preparation/logical-state-preparation_5.jeff), [7](./logical-state-preparation/logical-state-preparation_7.jeff)                                                             | [3](./logical-state-preparation/logical-state-preparation.qc.mlir)                     |
| [Syndrome Measurement and Correction](./syndrome-measurement-and-correction/README.md) | [3](./syndrome-measurement-and-correction/syndrome-measurement-and-correction_3.jeff), [5](./syndrome-measurement-and-correction/syndrome-measurement-and-correction_5.jeff), [7](./syndrome-measurement-and-correction/syndrome-measurement-and-correction_7.jeff) | [3](./syndrome-measurement-and-correction/syndrome-measurement-and-correction.qc.mlir) |
| [QAOA with Fixed Repetitions](./qaoa/README.md)                                        | [3](./qaoa/qaoa_3.jeff), [5](./qaoa/qaoa_5.jeff), [7](./qaoa/qaoa_7.jeff)                                                                                                                                                                                           | [3](./qaoa/qaoa.qc.mlir)                                                               |
| [VQE Ansatz with Fixed Repetitions](./vqe-ansatz/README.md)                            | [3](./vqe-ansatz/vqe-ansatz_3.jeff), [5](./vqe-ansatz/vqe-ansatz_5.jeff), [7](./vqe-ansatz/vqe-ansatz_7.jeff)                                                                                                                                                       | [3](./vqe-ansatz/vqe-ansatz.qc.mlir)                                                   |
| [VQE](./vqe/README.md)                                                                 | [3](./vqe/vqe_3.jeff), [5](./vqe/vqe_5.jeff), [7](./vqe/vqe_7.jeff)                                                                                                                                                                                                 | [3](./vqe/vqe.qc.mlir)                                                                 |
| [Measurement-based quantum computation](./mbqc/README.md)                              | [5](./mbqc/mbqc_5.jeff), [7](./mbqc/mbqc_7.jeff)                                                                                                                                                                                                                    | [5](./mbqc/mbqc.qc.mlir)                                                               |

> [!NOTE]
> Additional benchmarks will be added on a rolling basis.

### Feature Matrix

The matrix describes the checked-in `.jeff` programs. Table IV describes the
algorithms, so a particular implementation can use different features. For
example, ML-QAE fits the estimate on the host. Full VQE updates the angles
inside the program.

✔️ marks a feature present in the program and ❌ marks an absent feature. In the
conditional columns, `select` means the program chooses between values without
branching on that condition. For example, VQE branches on the basis index and
uses a selection to update the angles from measured energies.

| Program Type                                 | StatIter | DynIter | DynIdx | DynVal | CCond    | QCond    | DynAlloc | Reuse | References                                                                                                         | Arb. Size | Composite |
| -------------------------------------------- | -------- | ------- | ------ | ------ | -------- | -------- | -------- | ----- | ------------------------------------------------------------------------------------------------------------------ | --------- | --------- |
| Quantum Teleportation                        | ❌       | ❌      | ❌     | ❌     | ❌       | ✔️       | ❌       | ❌    | [Paper](https://doi.org/10.1103/PhysRevLett.70.1895)                                                               | ❌        | ❌        |
| Grover's Search Algorithm                    | ✔️       | ❌      | ✔️     | ❌     | ❌       | ❌       | ❌       | ❌    | [Paper](https://arxiv.org/abs/quant-ph/9605043)                                                                    | ✔️        | ❌        |
| GHZ State Preparation (linear)               | ✔️       | ❌      | ✔️     | ❌     | ❌       | ❌       | ❌       | ❌    | [Wikipedia](https://en.wikipedia.org/wiki/GHZ_state)                                                               | ✔️        | ❌        |
| GHZ State Preparation (star)                 | ✔️       | ❌      | ✔️     | ❌     | ❌       | ❌       | ❌       | ❌    | [Wikipedia](https://en.wikipedia.org/wiki/GHZ_state)                                                               | ✔️        | ❌        |
| Quantum Fourier Transform (QFT)              | ✔️       | ❌      | ✔️     | ✔️     | ❌       | ❌       | ❌       | ❌    | [Nielsen and Chuang](https://doi.org/10.1017/CBO9780511976667)                                                     | ✔️        | ❌        |
| Quantum Phase Estimation (QPE)               | ✔️       | ❌      | ✔️     | ✔️     | `select` | ❌       | ❌       | ❌    | [Nielsen and Chuang](https://doi.org/10.1017/CBO9780511976667)                                                     | ✔️        | ❌        |
| Iterative Quantum Fourier Transform (iQFT)   | ✔️       | ❌      | ❌     | ✔️     | ❌       | ❌       | ❌       | ✔️    | [Paper](https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.76.3228)                                         | ✔️        | ❌        |
| Iterative Quantum Phase Estimation (iQPE)    | ✔️       | ❌      | ❌     | ✔️     | `select` | ❌       | ❌       | ✔️    | [Paper](https://arxiv.org/abs/quant-ph/0610214)                                                                    | ✔️        | ❌        |
| Quantum Multiplexer                          | ✔️       | ❌      | ✔️     | ✔️     | ❌       | ❌       | ❌       | ❌    | [Paper](https://arxiv.org/abs/quant-ph/0410066)                                                                    | ✔️        | ❌        |
| QFT adder (quantum input, two registers)     | ✔️       | ❌      | ✔️     | ✔️     | ❌       | ❌       | ❌       | ❌    | [Draper](https://arxiv.org/abs/quant-ph/0008033)                                                                   | ✔️        | ❌        |
| QFT adder (classical input, single register) | ✔️       | ❌      | ✔️     | ✔️     | ❌       | ❌       | ❌       | ❌    | [Beauregard](https://arxiv.org/abs/quant-ph/0205095), Fig. 3                                                       | ✔️        | ❌        |
| Controlled multiplication modulo N           | ✔️       | ❌      | ✔️     | ✔️     | ❌       | ❌       | ❌       | ❌    | [Beauregard](https://arxiv.org/abs/quant-ph/0205095), Fig. 6                                                       | ✔️        | ❌        |
| Repeat-Until-Success                         | ✔️       | ✔️      | ✔️     | ❌     | ❌       | ✔️       | ❌       | ✔️    | [Paper](https://arxiv.org/abs/1311.1074)                                                                           | ✔️        | ✔️        |
| Block Encoding                               | ✔️       | ❌      | ✔️     | ❌     | ❌       | ✔️       | ❌       | ❌    | [Low and Chuang](https://arxiv.org/abs/1610.06546), [Gilyén et al.](https://arxiv.org/abs/1806.01838)              | ✔️        | ✔️        |
| Grover's Search with Weak Measurement        | ❌       | ✔️      | ❌     | ❌     | ❌       | ✔️       | ❌       | ✔️    | [Andrés-Martínez and Heunen](https://arxiv.org/abs/2009.08832)                                                     | ✔️        | ❌        |
| Shor's Algorithm                             | ✔️       | ❌      | ✔️     | ✔️     | ❌       | ❌       | ❌       | ✔️    | [Shor](https://arxiv.org/abs/quant-ph/9508027), [Beauregard](https://arxiv.org/abs/quant-ph/0205095)               | ✔️        | ✔️        |
| X-Ray Absorption Spectroscopy                | ✔️       | ❌      | ✔️     | ✔️     | ❌       | ❌       | ❌       | ❌    | [Fomichev et al.](https://arxiv.org/abs/2405.11015)                                                                | ✔️        | ❌        |
| ML-QAE                                       | ✔️       | ❌      | ✔️     | ❌     | ❌       | ❌       | ❌       | ❌    | [Paper](https://arxiv.org/abs/1904.10246)                                                                          | ✔️        | ❌        |
| Toffoli-heavy Circuits                       | ✔️       | ❌      | ✔️     | ❌     | ❌       | ❌       | ✔️       | ❌    | [Podolskii and Sherstov](https://arxiv.org/abs/1711.10661), [Baker et al.](https://arxiv.org/abs/1904.01671)       | ✔️        | ❌        |
| Parallelization with quantum fan-out         | ✔️       | ❌      | ✔️     | ❌     | ❌       | ❌       | ❌       | ❌    | [Høyer and Špalek](https://arxiv.org/abs/quant-ph/0208043)                                                         | ✔️        | ❌        |
| Magic State Distillation                     | ❌       | ❌      | ❌     | ❌     | ❌       | ✔️       | ❌       | ✔️    | [Litinski](https://arxiv.org/abs/1905.06903)                                                                       | ✔️        | ✔️        |
| Logical State Preparation                    | ✔️       | ✔️      | ✔️     | ❌     | ❌       | ✔️       | ❌       | ❌    | [Dennis et al.](https://arxiv.org/abs/quant-ph/0110143)                                                            | ✔️        | ✔️        |
| Syndrome Measurement and Correction          | ✔️       | ❌      | ✔️     | ❌     | ❌       | ✔️       | ❌       | ❌    | [Roffe](https://arxiv.org/abs/1907.11157), [Liepelt et al.](https://arxiv.org/abs/2308.08909)                      | ✔️        | ✔️        |
| QAOA with Fixed Repetitions                  | ✔️       | ❌      | ✔️     | ✔️     | ❌       | ❌       | ❌       | ❌    | [Paper](https://arxiv.org/abs/1411.4028)                                                                           | ✔️        | ❌        |
| VQE Ansatz with Fixed Repetitions            | ✔️       | ❌      | ✔️     | ✔️     | ❌       | ❌       | ❌       | ❌    | [Paper](https://arxiv.org/abs/1304.3061)                                                                           | ✔️        | ❌        |
| VQE                                          | ✔️       | ❌      | ✔️     | ✔️     | ✔️       | `select` | ❌       | ✔️    | [Paper](https://arxiv.org/abs/1304.3061)                                                                           | ✔️        | ✔️        |
| Measurement-based quantum computation        | ✔️       | ❌      | ✔️     | ✔️     | ❌       | ✔️       | ❌       | ❌    | [Raussendorf et al.](https://arxiv.org/abs/quant-ph/0301052), [Alexander et al.](https://arxiv.org/abs/1605.08053) | ✔️        | ✔️        |

#### Category Details

| Feature   | Meaning                                                                                                           |
| --------- | ----------------------------------------------------------------------------------------------------------------- |
| StatIter  | Loop bounds are known before execution, including bounds derived from enclosing loop indices.                     |
| DynIter   | A loop bound or termination condition depends on a runtime result.                                                |
| DynIdx    | A nonconstant index selects a qubit, including during readout. Indexing only a classical register does not count. |
| DynVal    | A gate uses a runtime input or a computed parameter, such as a rotation angle.                                    |
| CCond     | A condition uses only classical inputs, constants, or loop indices.                                               |
| QCond     | A branch, loop continuation, or selection depends on a measurement. Arithmetic feedback alone does not count.     |
| DynAlloc  | The program allocates qubits inside a loop or conditional.                                                        |
| Reuse     | The program uses a measured qubit again after a reset, a correction, or a known outcome.                          |
| Arb. Size | The generator can create different sizes within implementation limits. Each binary has a fixed size.              |
| Composite | The program combines at least two of these constructs — `for`, `while`, `switch`, and function calls.             |

## Generate Other Sizes

Run the [generation script](../_recipes/structured/generate.py) with
[`just`](https://just.systems/) and [`uv`](https://docs.astral.sh/uv/) from the
repository root. The recipe pins an MQT Core revision. The first run builds it
from source and requires a C++20 compiler.

```console
just generate-benchmarks 9
```

With no arguments, `just generate-benchmarks` regenerates the entire collection
including the QC MLIR references. The default sizes are 3, 5, and 7. To select
other sizes, pass one or more integers from 3 through 63. The common range is
limited by the register width of the modular multiplier and the search width of
Grover's algorithm.

Measurement-based quantum computation requires at least five qubits. The
repetition code requires an odd number of data qubits. The recipe skips these
programs for unsupported sizes. It always generates teleportation, distillation
levels 1, 2, and 3, and Shor instances for 15, 21, and 35.

[QAOA](./qaoa/README.md) and the [VQE ansatz](./vqe-ansatz/README.md) take
rotation angles as inputs. Their READMEs describe the arrays to supply at
execution time.
