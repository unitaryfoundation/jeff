//! Single-shot benchmarks with Gungraun.

mod benchmark;
mod helper;

use gungraun::main;

use groups::dummy;

mod groups {
    use gungraun::library_benchmark_group;

    use crate::benchmark::dummy::Dummy;
    use crate::helper::{sized_gungraun_benchmark, SizedBenchmark};

    sized_gungraun_benchmark!(callgrind_dummy, Dummy);
    library_benchmark_group!(name = dummy, benchmarks = [callgrind_dummy]);
}

main!(library_benchmark_groups = [dummy]);
