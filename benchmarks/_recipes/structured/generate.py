#!/usr/bin/env python3

# /// script
# requires-python = ">=3.11.5"
# dependencies = [
#     "mqt-core @ git+https://github.com/munich-quantum-toolkit/core.git@a2eb17965f39852e90833b35560994d4d1993a3b",
# ]
# ///

"""Generate the structured benchmark programs with MQT Core."""

import sys
from argparse import ArgumentParser
from collections.abc import Callable
from fractions import Fraction
from pathlib import Path
from typing import Protocol, TypeVar

from mqt.core.bench import (
    block_encoding,
    fan_out,
    ghz,
    grover,
    grover_weak_measurement,
    logical_state_preparation,
    magic_state_distillation,
    mbqc,
    modular_multiplier,
    multiplexer,
    qae,
    qaoa,
    qft,
    qft_adder,
    qpe,
    repeat_until_success,
    shor,
    syndrome_measurement_and_correction,
    teleportation,
    toffoli_heavy,
    vqe,
    vqe_ansatz,
    xas,
)
from mqt.core.mlir import OutputFormat, QCProgram, compile_program

OUTPUT_DIRECTORY = Path(__file__).parents[2] / "structured"

Options = TypeVar("Options")


class Benchmark(Protocol):
    def generate(self) -> QCProgram: ...


def generate_size(n: int) -> None:
    """Generate each benchmark that supports the requested size."""

    def write(
        slug: str,
        create: Callable[[Options], Benchmark],
        options: Options,
        *,
        size: int | str = n,
        reference: bool = n == 3,
    ) -> None:
        try:
            benchmark = create(options)
        except ValueError as error:
            print(f"Skipping {slug}_{size}: {error}", file=sys.stderr)
            return
        write_program(slug, benchmark.generate(), size, reference=reference)

    write(
        "block-encoding",
        block_encoding.BlockEncoding,
        block_encoding.Options(data_qubits=n),
    )
    write("fan-out", fan_out.FanOut, fan_out.Options(controls=n))

    write("ghz-linear", ghz.GHZ, ghz.Options(qubits=n))
    write("ghz-star", ghz.GHZ, ghz.Options(qubits=n, topology=ghz.Topology.STAR))

    marked = "1" * (n - 1)
    write("grover", grover.Grover, grover.Options(marked_bitstring=marked))
    write(
        "grover-weak-measurement",
        grover_weak_measurement.Grover,
        grover_weak_measurement.Options(marked_bitstring=marked),
    )
    write(
        "logical-state-preparation",
        logical_state_preparation.LogicalStatePreparation,
        logical_state_preparation.Options(distance=n),
    )
    if n >= 5:
        write("mbqc", mbqc.MBQC, mbqc.Options(qubits=n), reference=n == 5)
    write("multiplexer", multiplexer.Multiplexer, multiplexer.Options(qubits=n))
    write("qaoa", qaoa.QAOA, qaoa.Options(qubits=n, depth=2))

    write("qft", qft.QFT, qft.Options(qubits=n, period_exponent=n))
    semiclassical = qft.Options(
        qubits=n, period_exponent=n, method=qft.Method.SEMICLASSICAL
    )
    write("iqft", qft.QFT, semiclassical)

    phase = Fraction(3, 16)
    write("qpe", qpe.QPE, qpe.Options(precision=n - 1, phase=phase))
    iterative = qpe.Options(precision=n, phase=phase, method=qpe.Method.ITERATIVE)
    write("iqpe", qpe.QPE, iterative)

    accumulator = f"{1:0{n}b}"
    quantum = qft_adder.Options(addend="+" * n, accumulator=accumulator)
    classical = qft_adder.Options(
        addend=f"{5:0{n}b}", accumulator=accumulator, method=qft_adder.Method.CONSTANT
    )
    write("qft-adder-quantum", qft_adder.QFTAdder, quantum)
    write("qft-adder-classical", qft_adder.QFTAdder, classical)

    multiplier = modular_multiplier.Options(
        multiplier=f"{3:0{n}b}",
        modulus=f"{(1 << (n - 1)) + 1:0{n}b}",
        multiplicand="+" * n,
        control="+",
    )
    write(
        "controlled-multiplication-modulo-n",
        modular_multiplier.ModularMultiplier,
        multiplier,
    )

    write(
        "repeat-until-success",
        repeat_until_success.RepeatUntilSuccess,
        repeat_until_success.Options(data_qubits=n),
    )
    if n % 2:
        write(
            "syndrome-measurement-and-correction",
            syndrome_measurement_and_correction.SyndromeMeasurementAndCorrection,
            syndrome_measurement_and_correction.Options(data_qubits=n),
        )
    write("toffoli-heavy", toffoli_heavy.ToffoliHeavy, toffoli_heavy.Options(triples=n))
    write("vqe", vqe.VQE, vqe.Options(qubits=n))
    write("vqe-ansatz", vqe_ansatz.VQEAnsatz, vqe_ansatz.Options(qubits=n, depth=2))
    write("xas", xas.XAS, xas.Options(sites=n))

    problem = qae.Problem(good_states=["1" * n], amplitude=0.2)
    for index in range(3):
        write(
            "ml-qae",
            qae.QAE,
            qae.Options(problem=problem, method=qae.MaximumLikelihood(index)),
            size=f"{n}_round_{index}",
            reference=n == 3 and index == 2,
        )


def write_program(
    slug: str, program: QCProgram, size: int | str | None = None, *, reference: bool
) -> None:
    """Write the binary program and its optional QC MLIR reference."""
    directory = OUTPUT_DIRECTORY / slug
    directory.mkdir(parents=True, exist_ok=True)
    name = slug if size is None else f"{slug}_{size}"
    # Compilation consumes the QC program.
    qc_ir = program.ir if reference else None
    compile_program(program, output=OutputFormat.JEFF).write(directory / f"{name}.jeff")
    if qc_ir is not None:
        (directory / f"{slug}.qc.mlir").write_text(qc_ir, encoding="utf-8")


def main() -> None:
    """Generate the requested sizes and the fixed examples."""
    parser = ArgumentParser(description=__doc__)
    parser.add_argument(
        "n",
        nargs="*",
        type=int,
        default=[3, 5, 7],
        help="sizes of at least 3, skipping unsupported benchmarks (default: 3 5 7)",
    )
    args = parser.parse_args()
    if any(n < 3 for n in args.n):
        parser.error("n must be at least 3")

    for n in args.n:
        generate_size(n)

    for levels in (1, 2, 3):
        distillation = magic_state_distillation.Options(levels=levels)
        write_program(
            "magic-state-distillation",
            magic_state_distillation.MagicStateDistillation(distillation).generate(),
            levels,
            reference=levels == 2,
        )

    for number in (15, 21, 35):
        circuit = shor.Shor(shor.Options(number=number))
        write_program("shor", circuit.generate(), number, reference=number == 15)

    write_program(
        "teleportation", teleportation.Teleportation().generate(), reference=True
    )


if __name__ == "__main__":
    main()
