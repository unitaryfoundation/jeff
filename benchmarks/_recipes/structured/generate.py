#!/usr/bin/env python3

# /// script
# requires-python = ">=3.11.5"
# dependencies = [
#     "mqt-core @ git+https://github.com/munich-quantum-toolkit/core.git@d8edebb29bfd97664d4dc8a30257d38604f3d995",
# ]
# ///

"""Generate the structured benchmark programs with MQT Core."""

from argparse import ArgumentParser
from collections.abc import Iterator
from fractions import Fraction
from pathlib import Path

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


def programs(n: int) -> Iterator[tuple[str, QCProgram]]:
    """Create the scalable structured benchmarks for n."""
    yield (
        "block-encoding",
        block_encoding.BlockEncoding(block_encoding.Options(data_qubits=n)).generate(),
    )
    yield "fan-out", fan_out.FanOut(fan_out.Options(controls=n)).generate()
    yield (
        "ghz-linear",
        ghz.GHZ(ghz.Options(qubits=n, topology=ghz.Topology.LINEAR)).generate(),
    )
    yield (
        "ghz-star",
        ghz.GHZ(ghz.Options(qubits=n, topology=ghz.Topology.STAR)).generate(),
    )
    yield (
        "grover",
        grover.Grover(grover.Options(marked_bitstring="1" * (n - 1))).generate(),
    )
    yield (
        "grover-weak-measurement",
        grover_weak_measurement.Grover(
            grover_weak_measurement.Options(marked_bitstring="1" * (n - 1))
        ).generate(),
    )
    yield (
        "logical-state-preparation",
        logical_state_preparation.LogicalStatePreparation(
            logical_state_preparation.Options(distance=n)
        ).generate(),
    )
    if n >= 5:
        yield "mbqc", mbqc.MBQC(mbqc.Options(qubits=n)).generate()
    yield "qaoa", qaoa.QAOA(qaoa.Options(qubits=n, depth=2)).generate()
    yield (
        "qft",
        qft.QFT(
            qft.Options(
                qubits=n,
                period_exponent=n,
                method=qft.Method.STANDARD,
            )
        ).generate(),
    )
    yield (
        "qpe",
        qpe.QPE(
            qpe.Options(
                precision=n - 1,
                phase=Fraction(3, 16),
                method=qpe.Method.STANDARD,
            )
        ).generate(),
    )
    yield (
        "iqft",
        qft.QFT(
            qft.Options(
                qubits=n,
                period_exponent=n,
                method=qft.Method.SEMICLASSICAL,
            )
        ).generate(),
    )
    yield (
        "iqpe",
        qpe.QPE(
            qpe.Options(
                precision=n,
                phase=Fraction(3, 16),
                method=qpe.Method.ITERATIVE,
            )
        ).generate(),
    )
    yield (
        "multiplexer",
        multiplexer.Multiplexer(multiplexer.Options(qubits=n)).generate(),
    )
    yield (
        "qft-adder-quantum",
        qft_adder.QFTAdder(
            qft_adder.Options(
                addend="+" * n,
                accumulator=f"{1:0{n}b}",
                method=qft_adder.Method.REGISTER,
                overflow=qft_adder.Overflow.WRAP,
            )
        ).generate(),
    )
    yield (
        "qft-adder-classical",
        qft_adder.QFTAdder(
            qft_adder.Options(
                addend=f"{5:0{n}b}",
                accumulator=f"{1:0{n}b}",
                method=qft_adder.Method.CONSTANT,
                overflow=qft_adder.Overflow.WRAP,
            )
        ).generate(),
    )
    yield (
        "controlled-multiplication-modulo-n",
        modular_multiplier.ModularMultiplier(
            modular_multiplier.Options(
                multiplier=f"{3:0{n}b}",
                modulus=f"{(1 << (n - 1)) + 1:0{n}b}",
                multiplicand="+" * n,
                control="+",
            )
        ).generate(),
    )
    yield (
        "repeat-until-success",
        repeat_until_success.RepeatUntilSuccess(
            repeat_until_success.Options(data_qubits=n)
        ).generate(),
    )
    if n % 2:
        yield (
            "syndrome-measurement-and-correction",
            syndrome_measurement_and_correction.SyndromeMeasurementAndCorrection(
                syndrome_measurement_and_correction.Options(data_qubits=n)
            ).generate(),
        )
    yield (
        "toffoli-heavy",
        toffoli_heavy.ToffoliHeavy(toffoli_heavy.Options(triples=n)).generate(),
    )
    yield "vqe", vqe.VQE(vqe.Options(qubits=n)).generate()
    yield (
        "vqe-ansatz",
        vqe_ansatz.VQEAnsatz(vqe_ansatz.Options(qubits=n, depth=2)).generate(),
    )
    yield "xas", xas.XAS(xas.Options(sites=n)).generate()


def write_program(
    slug: str, program: QCProgram, size: int | str | None = None, *, reference: bool
) -> None:
    """Write a binary jeff program and optionally its QC MLIR reference."""
    directory = OUTPUT_DIRECTORY / slug
    directory.mkdir(parents=True, exist_ok=True)
    name = slug if size is None else f"{slug}_{size}"
    # Compilation consumes the QC program.
    qc_ir = program.ir if reference else None
    compile_program(program, output=OutputFormat.JEFF).write(directory / f"{name}.jeff")
    if qc_ir is not None:
        (directory / f"{slug}.qc.mlir").write_text(qc_ir, encoding="utf-8")


def main() -> None:
    """Generate the requested sizes and the examples with independent parameters."""
    parser = ArgumentParser(description=__doc__)
    parser.add_argument(
        "n",
        metavar="N",
        nargs="*",
        type=int,
        default=[3, 5, 7],
        help="sizes from 3 through 63 (default: 3 5 7)",
    )
    args = parser.parse_args()
    if any(not 3 <= n <= 63 for n in args.n):
        parser.error("N must be between 3 and 63")

    for n in args.n:
        for slug, program in programs(n):
            reference_size = 5 if slug == "mbqc" else 3
            write_program(slug, program, n, reference=n == reference_size)

        problem = qae.Problem(good_states=["1" * n], amplitude=0.2)
        for index in range(3):
            options = qae.Options(problem=problem, method=qae.MaximumLikelihood(index))
            write_program(
                "ml-qae",
                qae.QAE(options).generate(),
                f"{n}_round_{index}",
                reference=n == 3 and index == 2,
            )

    for levels in (1, 2, 3):
        distillation = magic_state_distillation.Options(levels=levels)
        write_program(
            "magic-state-distillation",
            magic_state_distillation.MagicStateDistillation(distillation).generate(),
            levels,
            reference=levels == 2,
        )
    for number in (15, 21, 35):
        write_program(
            "shor",
            shor.Shor(shor.Options(number=number)).generate(),
            number,
            reference=number == 15,
        )
    write_program(
        "teleportation", teleportation.Teleportation().generate(), reference=True
    )


if __name__ == "__main__":
    main()
