---
name: rust
description: >-
  Primary entry point for Rust development. Use this for general Rust questions, 
  architectural guidance, or when you need to decide which specialized Rust skill 
  (like async, error handling, or macros) is most appropriate for a task.
license: MIT
version: 1.0.0
---

# Rust Development Master Skill

## Overview
This skill acts as a central hub and "activator" for a collection of specialized Rust skills. It provides a high-level overview of idiomatic Rust development and helps route tasks to the most relevant specialized guidance.

## When to Use
- **General Rust Inquiry**: When you have a broad question about Rust syntax, ecosystem, or best practices.
- **Skill Discovery**: When you aren't sure which specific Rust skill to use for a particular problem.
- **Project Setup**: When starting a new Rust project and needing guidance on structure and tool selection.

## Specialized Rust Skills
Depending on your specific needs, you should activate one of the following specialized skills:

| Skill | Activate when... |
|-------|------------------|
| `ownership-borrowing` | Dealing with borrow checker errors (`move`, `borrow`), lifetimes, or memory safety. |
| `error-handling` | Implementing `Result`, `Option`, or using crates like `anyhow` and `thiserror`. |
| `async-rust` | Working with `async/await`, the `Tokio` runtime, or high-concurrency I/O. |
| `metaprogramming-macros` | Creating or debugging `macro_rules!` or procedural macros (derive, attribute). |
| `unsafe-rust` | Handling raw pointers, FFI with C, or building unsafe abstractions. |
| `rust-design-patterns` | Implementing patterns like Newtype, Typestate, Builder, or RAII. |
| `serde-serialization` | Serializing/deserializing data with `Serde` (JSON, YAML, etc.). |
| `testing-and-benchmarking` | Writing unit/integration tests or performance benchmarks with `Criterion`. |
| `clippy-lint-remediation` | Performing a code audit, cleaning up warnings, or improving idiomaticity. |

## Core Principles
1. **Safety First**: Prioritize safe Rust over `unsafe` unless absolutely necessary for FFI or performance.
2. **Zero-Cost Abstractions**: Use Rust's powerful type system to catch errors at compile time without runtime overhead.
3. **Idiomaticity**: Follow the "Rust Way" (using Clippy, standard library traits, and established patterns).

## Getting Started
If you are new to a task, start by asking for an overview here. If the task involves a specific domain (e.g., "How do I handle JSON?"), immediately activate the corresponding skill (e.g., `activate_skill(name="serde-serialization")`).
