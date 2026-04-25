---
name: testing-and-benchmarking
description: >-
  Best practices for writing unit tests, integration tests, and performance 
  benchmarks in Rust. Includes guidance on cargo test and criterion.
license: MIT
version: 1.0.0
---

# Testing and Benchmarking

## Overview
Quality and performance are core to the Rust ecosystem. This skill provides a playbook for verifying correctness and measuring performance using idiomatic tools.

## When to Use
Activate this skill when:
- Adding tests to a new or existing module.
- Organizing integration tests in the `tests/` directory.
- Benchmarking performance-critical code.
- Using mocking libraries or test doubles.

## Instructions

### 1. Unit Testing
- **Location**: Place unit tests in the same file as the code being tested, inside a `#[cfg(test)] mod tests` block.
- **Privacy**: Unit tests can test private functions.
- **Assertions**: Use `assert!`, `assert_eq!`, and `assert_ne!`. For custom error messages, use the optional format string.

### 2. Integration Testing
- **Location**: Place integration tests in the `tests/` directory at the root of the crate.
- **Privacy**: Integration tests can only test the public API of the library.
- **Common Logic**: If multiple integration tests share setup code, put it in `tests/common/mod.rs` to avoid it being treated as a separate test crate.

### 3. Benchmarking with Criterion
- **Setup**: Add `criterion` to `[dev-dependencies]` and define a benchmark in the `benches/` directory.
- **Measurement**: Use `c.bench_function` to measure execution time.
- **Avoid Optimizing Away**: Use `std::hint::black_box` to prevent the compiler from optimizing away code that doesn't have side effects during a benchmark.

### 4. Advanced Testing
- **`#[should_panic]`**: Use for testing error conditions that result in a panic.
- **Property-Based Testing**: Consider using `proptest` or `quickcheck` for testing with a wide range of generated inputs.

## Examples

### Scenario: Unit Test with Error Handling
**Implementation**:
```rust
#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_addition() {
        assert_eq!(add(2, 2), 4);
    }

    #[test]
    #[should_panic(expected = "division by zero")]
    fn test_panic() {
        divide(10, 0);
    }
}
```

### Scenario: Basic Benchmark
**Implementation**:
```rust
use criterion::{black_box, criterion_group, criterion_main, Criterion};

fn fibonacci(n: u64) -> u64 {
    match n {
        0 => 1,
        1 => 1,
        n => fibonacci(n - 1) + fibonacci(n - 2),
    }
}

fn criterion_benchmark(c: &mut Criterion) {
    c.bench_function("fib 20", |b| b.iter(|| fibonacci(black_box(20))));
}

criterion_group!(benches, criterion_benchmark);
criterion_main!(benches);
```

## Notes
- Run tests with `cargo test`.
- Use `cargo test -- --nocapture` to see `println!` output from passing tests.
- Benchmarking usually requires the `nightly` toolchain if using the built-in `test::Bencher`, but `criterion` works on `stable`.
