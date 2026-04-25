# Rust Skills

A collection of Agent Skills for Rust development, following the [Agent Skills](https://agentskills.io) open standard. These skills provide specialized domain expertise and procedural guidance for AI agents to assist with Rust programming tasks.

## Skills

| Skill | Description |
|-------|-------------|
| [`rust`](./rust/SKILL.md) | **Master Activator**: Primary entry point and router for all specialized Rust skills. |
| [`ownership-borrowing`](./ownership-borrowing/SKILL.md) | Guidance for resolving borrow checker errors and managing memory safety. |
| [`error-handling`](./error-handling/SKILL.md) | Idiomatic usage of Result, Option, anyhow, and thiserror. |
| [`async-rust`](./async-rust/SKILL.md) | Best practices for async/await, Tokio, and managing concurrency. |
| [`metaprogramming-macros`](./metaprogramming-macros/SKILL.md) | Authoring and debugging declarative and procedural macros. |
| [`unsafe-rust`](./unsafe-rust/SKILL.md) | Safe handling of raw pointers, FFI, and unsafe abstractions. |
| [`testing-and-benchmarking`](./testing-and-benchmarking/SKILL.md) | Best practices for unit tests, integration tests, and benchmarking. |
| [`rust-design-patterns`](./rust-design-patterns/SKILL.md) | Idiomatic patterns like Newtype, Typestate, and Builder. |
| [`clippy-lint-remediation`](./clippy-lint-remediation/SKILL.md) | Structured workflow for code cleanup and idiomaticity using Clippy. |
| [`serde-serialization`](./serde-serialization/SKILL.md) | Handling complex data transformations and JSON mapping with Serde. |

## Installation

To package and install all skills in this repository to your local Gemini CLI workspace, run the provided activator script:

```bash
./install_all.sh
```

After installation, you **must** reload the skills in your active Gemini CLI session:

```bash
/skills reload
```

## Usage

These skills are intended to be discovered and activated by AI agents based on the triggers defined in their respective `SKILL.md` files. The `rust` skill serves as the primary gateway for discovery.
