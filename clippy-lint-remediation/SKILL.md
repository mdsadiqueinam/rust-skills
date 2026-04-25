---
name: clippy-lint-remediation
description: >-
  A structured workflow for improving Rust code quality using Clippy. 
  Use when the user wants to "clean up" code, fix all warnings, or follow idiomatic standards.
license: MIT
version: 1.0.0
---

# Clippy Lint Remediation

## Overview
Clippy is a collection of lints to catch common mistakes and improve your Rust code. This skill provides a systematic way to apply these lints to a codebase.

## When to Use
Activate this skill when:
- The user requests a code "cleanup" or "audit."
- There are many compiler/clippy warnings in the project.
- Preparing a codebase for production or open-source release.

## Instructions

### 1. Run Initial Audit
- Execute `cargo clippy --all-targets --all-features -- -D warnings`.
- Categorize the output into:
  - **Correctness**: Bugs or potential panics.
  - **Style**: Idiomatic improvements.
  - **Performance**: Unnecessary allocations or slow patterns.
  - **Complexity**: Over-complicated code.

### 2. Systematic Fixes
- **Auto-Fix**: Start with `cargo clippy --fix --allow-dirty`. This handles the low-hanging fruit.
- **Manual Intervention**: For lints that cannot be auto-fixed, follow this priority:
  1. Address `correctness` lints first to prevent bugs.
  2. Apply `style` lints to improve readability.
  3. Evaluate `performance` lints; avoid premature optimization unless the change is simple.

### 3. Progressive Strictness
- If the codebase is already clean, suggest adding `#![warn(clippy::pedantic)]` or `#![warn(clippy::nursery)]` to the crate root for deeper analysis.
- When an idiomatic pattern is intentionally avoided, use `#[allow(clippy::lint_name)]` with a comment explaining why.

## Examples

### Scenario: Refactoring Manual Loops
**Clippy Lint**: `clippy::needless_range_loop`
**Action**: Replace manual index looping with iterators.
```rust
// Before
for i in 0..vec.len() {
    println!("{}", vec[i]);
}

// After (Clippy suggested)
for item in &vec {
    println!("{}", item);
}
```

## Notes
- Always run tests (`cargo test`) after applying clippy fixes.
- Some `pedantic` lints may be too opinionated; evaluate them case-by-case.
