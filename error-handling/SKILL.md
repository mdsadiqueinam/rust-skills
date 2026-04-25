---
name: error-handling
description: >-
  Expert guidance on idiomatic Rust error handling, including Result/Option patterns, 
  custom error types, and the use of anyhow and thiserror crates.
license: MIT
version: 1.0.0
---

# Error Handling in Rust

## Overview
Rust encourages explicit error handling using the `Result<T, E>` and `Option<T>` enums. This skill provides a playbook for choosing the right strategy for reporting and recovering from errors.

## When to Use
Activate this skill when:
- Designing API error types for a library.
- Handling multiple error sources in an application.
- Deciding between `unwrap()`/`expect()` and proper propagation.
- Troubleshooting "mismatched types" involving `Result` or `Option`.

## Instructions

### 1. Strategy Selection
- **Libraries**: Use `thiserror` to define structured, descriptive error types. Avoid `anyhow` in public library APIs to allow callers to match on specific errors.
- **Applications**: Use `anyhow` for high-level error propagation where you don't need to programmatically distinguish between every error case.
- **Invariants**: Use `expect("msg")` only when a failure represents a bug in the code (invariant violation) that should never happen.

### 2. Implementation Patterns
- **Propagation**: Use the `?` operator to bubble up errors. Ensure the function return type matches the error type or can be converted via `From`.
- **Mapping**: Use `.map_err()` to transform low-level errors (e.g., `io::Error`) into domain-specific errors.
- **Context**: Use `.context()` (from `anyhow`) to add high-level information to an error chain (e.g., "Failed to load config file").
- **Option to Result**: Use `.ok_or()` or `.ok_or_else()` to convert an `Option` to a `Result` with a specific error message.

### 3. Best Practices
- Never use `unwrap()` in production-ready code unless the logic is trivially safe.
- Prefer `Result` over `panic!` for recoverable errors.
- Use `#[derive(Error, Debug)]` from `thiserror` for custom errors.

## Examples

### Scenario: Library Error Definition
**Requirement**: Define a clear error type for a parser.
**Implementation**:
```rust
use thiserror::Error;

#[derive(Error, Debug)]
pub enum ParserError {
    #[error("invalid token found at line {0}")]
    InvalidToken(usize),
    #[error("unexpected end of file")]
    UnexpectedEof,
    #[error(transparent)]
    IoError(#[from] std::io::Error),
}
```

### Scenario: Application Error Handling
**Requirement**: Load a file and parse it, handling any error.
**Implementation**:
```rust
use anyhow::{Context, Result};

fn run() -> Result<()> {
    let content = std::fs::read_to_string("config.toml")
        .context("Could not find configuration file")?;
    // ...
    Ok(())
}
```
