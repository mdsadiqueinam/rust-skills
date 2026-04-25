---
name: unsafe-rust
description: >-
  Guidelines for writing and auditing unsafe Rust code, managing raw pointers, 
  and implementing Foreign Function Interface (FFI) with C.
license: MIT
version: 1.0.0
---

# Unsafe Rust and FFI

## Overview
`unsafe` Rust provides an escape hatch from the compiler's strict safety checks. It is necessary for low-level systems programming, performance optimizations, and FFI. This skill ensures `unsafe` is used correctly and minimally.

## When to Use
Activate this skill when:
- Dereferencing raw pointers (`*const T`, `*mut T`).
- Calling an `unsafe` function (including C functions via FFI).
- Accessing or modifying a mutable static variable.
- Implementing an `unsafe` trait.
- Performing certain performance-critical operations that bypass safety checks (e.g., `get_unchecked`).

## Instructions

### 1. The Golden Rule
- **Safety Documentation**: Every `unsafe` block SHOULD be accompanied by a `// SAFETY:` comment explaining why the invariants are upheld and why the operation is actually safe.
- **Minimization**: Wrap `unsafe` code in a safe abstraction whenever possible.

### 2. Raw Pointer Management
- **Validity**: Ensure a pointer is non-null and properly aligned before dereferencing.
- **Aliasing**: Be extremely careful not to create a mutable reference (`&mut T`) that aliases with any other reference to the same data.

### 3. Foreign Function Interface (FFI)
- **`extern "C"`**: Use this block to declare functions from C libraries.
- **Data Layout**: Use `#[repr(C)]` on structs that are passed to or from C code to ensure layout compatibility.
- **Ownership**: Remember that C doesn't know about Rust's ownership. You must manually manage memory allocated by C (usually via a custom `Drop` implementation).

### 4. Auditing Tools
- **Miri**: Use the Miri interpreter (`cargo miri test`) to detect Undefined Behavior (UB) such as use-after-free, unaligned access, and data races in your `unsafe` code.

## Examples

### Scenario: Dereferencing a Raw Pointer
**Requirement**: Safely read from a raw memory address.
**Implementation**:
```rust
let x = 5;
let r = &x as *const i32;

// SAFETY: r is derived from a valid reference to x, which is still in scope.
unsafe {
    println!("r points to: {}", *r);
}
```

### Scenario: Simple FFI Call
**Requirement**: Call the C `abs` function.
**Implementation**:
```rust
extern "C" {
    fn abs(input: i32) -> i32;
}

fn main() {
    // SAFETY: abs is a pure function from the standard C library and is safe for all i32 inputs.
    let absolute = unsafe { abs(-42) };
    assert_eq!(absolute, 42);
}
```

## Notes
- `unsafe` does not turn off the borrow checker; it only gives you access to specific "unsafe superpowers."
- Avoid `unsafe` if a safe alternative exists, even if it has a small performance cost.
