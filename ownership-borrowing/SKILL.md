---
name: ownership-borrowing
description: >-
  Provides guidance and diagnostic workflows for resolving Rust borrow checker errors, 
  understanding ownership transitions, and managing lifetimes and memory safety.
license: MIT
version: 1.0.0
---

# Ownership and Borrowing

## Overview
Rust's memory management system is built on a set of rules called ownership. These rules govern how memory is allocated and deallocated without a garbage collector. This skill helps identify and resolve common issues related to these rules.

## When to Use
Activate this skill when:
- Encountering compiler errors like `borrow of moved value`, `cannot borrow as mutable`, or `value does not live long enough`.
- Refactoring code that requires restructuring how data is shared across functions or threads.
- Troubleshooting complex lifetime issues in structs or traits.

## Instructions

### 1. Diagnose the Error
When a borrow checker error occurs, perform the following analysis:
- **Identify the Owner**: Determine which variable owns the memory and when it is dropped.
- **Trace the Move**: If the error is a "move" error, find where the value was transferred. Check if the value implements `Copy`.
- **Map the Borrows**: List all active references (mutable and immutable) to the data at the point of failure.
- **Calculate Lifetimes**: Identify the scope of each reference and compare it to the owner's lifetime.

### 2. Apply Idiomatic Fixes
Depending on the diagnosis, recommend one of the following strategies:
- **Cloning**: Use `.clone()` if the cost is acceptable and the value implements `Clone`.
- **Restructuring**: Move the logic to avoid simultaneous mutable and immutable borrows. Often, this means ending a borrow earlier by placing it in a smaller scope (e.g., using `{}`).
- **References**: Pass references (`&T` or `&mut T`) instead of transferring ownership if the function doesn't need to keep the data.
- **Smart Pointers**: Suggest `Rc<T>` or `Arc<T>` for shared ownership, and `RefCell<T>` or `Mutex<T>` for interior mutability when compile-time borrowing is too restrictive.
- **Lifetimes**: If data is stored in a struct, ensure appropriate lifetime annotations (`'a`) are used and consistent across implementation blocks.

### 3. Verification
- After applying a fix, check if any *new* borrow checker errors are introduced.
- Ensure the fix doesn't unnecessarily degrade performance (e.g., excessive cloning).

## Examples

### Scenario: Borrow of Moved Value
**Problem**:
```rust
let s1 = String::from("hello");
let s2 = s1;
println!("{}", s1); // Error: borrow of moved value: `s1`
```
**Fix Strategy**:
Recommend using a reference or cloning:
```rust
let s1 = String::from("hello");
let s2 = &s1; // Borrow instead of move
println!("{}", s1); // Valid
```

### Scenario: Mutable Borrow while Immutable exists
**Problem**:
```rust
let mut x = 5;
let y = &x;
let z = &mut x; // Error: cannot borrow `x` as mutable because it is also borrowed as immutable
println!("{}", y);
```
**Fix Strategy**:
Restrict the scope of the immutable borrow:
```rust
let mut x = 5;
{
    let y = &x;
    println!("{}", y);
} // y's scope ends here
let z = &mut x; // Valid
```

## Notes
- Primitive types (integers, booleans, etc.) implement `Copy` and are copied instead of moved.
- Borrows must always be valid (no dangling references).
- You can have either one mutable reference OR any number of immutable references at a time.
