use criterion::{criterion_group, Criterion};

use crate::helper::*;

// -----------------------------------------------------------------------------
// Benchmark functions
// -----------------------------------------------------------------------------

pub(crate) struct Dummy {
    size: usize,
}
impl SizedBenchmark for Dummy {
    fn name() -> &'static str {
        "dummy"
    }

    fn setup(size: usize) -> Self {
        Self { size }
    }

    fn run(&self) -> impl Sized {
        // Sleep for some time
        std::thread::sleep(std::time::Duration::from_nanos(self.size as u64));
    }
}

// -----------------------------------------------------------------------------
// Criterion definitions
// -----------------------------------------------------------------------------

criterion_group! {
    name = criterion_group;
    config = Criterion::default();
    targets =
        Dummy::criterion,
}
