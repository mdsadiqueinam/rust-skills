---
name: rust-design-patterns
description: >-
  Guidance on implementing idiomatic Rust design patterns such as Newtype, 
  Typestate, Builder, and RAII (Resource Acquisition Is Initialization).
license: MIT
version: 1.0.0
---

# Rust Design Patterns

## Overview
Rust's unique features (ownership, traits, enums) enable powerful design patterns that ensure safety and expressiveness. This skill covers the most common idiomatic patterns.

## When to Use
Activate this skill when:
- Designing complex APIs that require step-by-step configuration.
- Encoding state machines into the type system (Typestate).
- Creating wrapper types for safety or clarity (Newtype).
- Managing resource lifecycles (RAII).

## Instructions

### 1. Newtype Pattern
- **Purpose**: Create a distinct type that wraps another type to provide type safety or to implement external traits on external types.
- **Implementation**: `struct MyType(InternalType);`
- **Benefit**: Prevents accidentally passing the wrong ID or unit (e.g., `Seconds` vs `Milliseconds`).

### 2. Builder Pattern
- **Purpose**: Manage the construction of objects with many optional or complex fields.
- **Implementation**: Create a companion `Builder` struct with methods that return `Self` (or `&mut Self`). Use a final `.build()` method to produce the target object.
- **Consuming vs Non-Consuming**: Decide if builder methods should take `self` (consuming) or `&mut self`.

### 3. Typestate Pattern
- **Purpose**: Use Rust's type system to enforce that an object is in a valid state for a specific operation.
- **Implementation**: Represent states as different types and transitions as methods that consume one type and return another.
- **Benefit**: Compile-time guarantee that you can't, for example, "send" a message before "connecting."

### 4. RAII (Resource Acquisition Is Initialization)
- **Purpose**: Ensure resources (files, sockets, locks) are automatically cleaned up when they go out of scope.
- **Implementation**: Implement the `Drop` trait for your type.

## Examples

### Scenario: Typestate Pattern
**Requirement**: A file that must be opened before being read.
**Implementation**:
```rust
struct ClosedFile;
struct OpenFile(std::fs::File);

impl ClosedFile {
    fn open(self) -> OpenFile {
        OpenFile(std::fs::File::open("data.txt").unwrap())
    }
}

impl OpenFile {
    fn read(self) -> String {
        // ... implementation ...
        "data".to_string()
    }
}

// Usage:
// let file = ClosedFile;
// file.read(); // Error: no method `read` on `ClosedFile`
// let open_file = file.open();
// open_file.read(); // Valid
```

### Scenario: Newtype Pattern
**Implementation**:
```rust
struct Meters(f64);
struct Inches(f64);

fn calculate_area(width: Meters, height: Meters) -> Meters {
    Meters(width.0 * height.0)
}

// calculate_area(Inches(10.0), Meters(5.0)); // Error: mismatched types
```

## Notes
- Patterns should simplify the user's life, not add unnecessary complexity.
- Typestate is particularly powerful for preventing API misuse in network protocols and drivers.
