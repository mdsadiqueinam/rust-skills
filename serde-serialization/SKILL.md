---
name: serde-serialization
description: >-
  Expert guidance on using Serde for data serialization and deserialization. 
  Covers custom attributes, field renaming, enum handling, and custom Serializer/Deserializer implementation.
license: MIT
version: 1.0.0
---

# Serde Serialization

## Overview
Serde is the de-facto standard for serializing and deserializing Rust data structures efficiently and generically. This skill covers how to map Rust types to various formats (JSON, YAML, TOML, etc.).

## When to Use
Activate this skill when:
- Designing API requests/responses.
- Configuring applications via external files.
- Transforming data between different formats.
- Handling non-standard JSON (e.g., camelCase, optional fields, or "untagged" enums).

## Instructions

### 1. Basic Setup
- Add `serde = { version = "1.0", features = ["derive"] }` to `Cargo.toml`.
- Add `serde_json` for JSON support.
- Apply `#[derive(Serialize, Deserialize)]` to your structs and enums.

### 2. Common Attributes
- **Renaming**: Use `#[serde(rename = "name")]` for specific fields or `#[serde(rename_all = "camelCase")]` for the whole struct.
- **Skipping**: Use `#[serde(skip_serializing_if = "Option::is_none")]` for optional fields to keep the output clean.
- **Defaulting**: Use `#[serde(default)]` to use the `Default` trait for missing fields during deserialization.

### 3. Enum Handling
- **Externally Tagged (Default)**: `{"Variant": {"field": 1}}`
- **Internally Tagged**: Use `#[serde(tag = "type")]`. Result: `{"type": "Variant", "field": 1}`
- **Adjacently Tagged**: Use `#[serde(tag = "t", content = "c")]`. Result: `{"t": "Variant", "c": {"field": 1}}`
- **Untagged**: Use `#[serde(untagged)]`. Matches based on structure.

### 4. Custom Logic
- If standard attributes aren't enough, use `#[serde(with = "module")]` to point to a custom module implementing `serialize` and `deserialize` functions (e.g., for custom date formats).

## Examples

### Scenario: Mapping camelCase JSON to Snake_case Rust
**Implementation**:
```rust
use serde::{Serialize, Deserialize};

#[derive(Serialize, Deserialize, Debug)]
#[serde(rename_all = "camelCase")]
struct UserProfile {
    first_name: String,
    last_name: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    middle_name: Option<String>,
}
```

### Scenario: Untagged Enums for Flexible APIs
**Implementation**:
```rust
#[derive(Serialize, Deserialize, Debug)]
#[serde(untagged)]
enum Coordinate {
    XY { x: f64, y: f64 },
    Tuple(f64, f64),
}
```

## Notes
- Serde is extremely fast because it uses Rust's trait system and macros to generate code at compile time, avoiding runtime reflection.
- For binary formats, consider `bincode` or `postcard`.
