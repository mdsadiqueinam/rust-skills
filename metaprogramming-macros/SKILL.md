---
name: metaprogramming-macros
description: >-
  Guidance for authoring and debugging Rust macros, including macro_rules! 
  (declarative) and procedural macros (derive, attribute, and function-like).
license: MIT
version: 1.0.0
---

# Metaprogramming and Macros

## Overview
Macros in Rust are a powerful way to write code that writes other code. They are used to reduce boilerplate and create domain-specific languages (DSLs). This skill covers both declarative and procedural macros.

## When to Use
Activate this skill when:
- Implementing repeated patterns that cannot be captured by functions or generics.
- Creating custom `#[derive]` attributes for traits.
- Troubleshooting "macro expansion" errors.
- Designing DSLs within Rust code.

## Instructions

### 1. Declarative Macros (`macro_rules!`)
- **Pattern Matching**: Use fragments like `expr`, `ident`, `path`, `ty`, and `stmt` to match input.
- **Repetitions**: Use `$(...)*` (zero or more) or `$(...)+` (one or more) with a separator.
- **Hygiene**: Remember that declarative macros are partially hygienic (they don't capture local variables from the scope where they are invoked, except for items passed in).

### 2. Procedural Macros
- **Types**:
  - **Derive Macros**: Add functionality to structs/enums via `#[derive(MyTrait)]`.
  - **Attribute Macros**: Attach to items (functions, structs) to transform them: `#[my_attr]`.
  - **Function-like Macros**: Called with a bang: `my_macro!(...)`.
- **Crates**: Use `syn` for parsing Rust code into an AST and `quote` for turning ASTs back into code.
- **TokenStream**: Procedural macros operate on `TokenStream` objects, not strings.

### 3. Debugging Macros
- **`cargo-expand`**: Use this tool to see the result of macro expansion. This is the first step in debugging any macro issue.
- **`compile_error!`**: Use this inside your macro to provide helpful error messages when invalid input is provided.

## Examples

### Scenario: Simple Declarative Macro
**Requirement**: Create a macro to simplify creating a `HashMap`.
**Implementation**:
```rust
macro_rules! map {
    ($($key:expr => $val:expr),* $(,)?) => {
        {
            let mut _map = std::collections::HashMap::new();
            $(_map.insert($key, $val);)*
            _map
        }
    };
}

let my_map = map! {
    "a" => 1,
    "b" => 2,
};
```

### Scenario: Procedural Derive Macro
**Requirement**: Auto-implement a `Describe` trait.
**Implementation (Logic)**:
```rust
#[proc_macro_derive(Describe)]
pub fn describe_derive(input: TokenStream) -> TokenStream {
    let input = parse_macro_input!(input as DeriveInput);
    let name = input.ident;
    let expanded = quote! {
        impl Describe for #name {
            fn describe(&self) {
                println!("This is a struct named {}", stringify!(#name));
            }
        }
    };
    TokenStream::from(expanded)
}
```

## Notes
- Procedural macros must reside in a separate crate with `proc-macro = true` in `Cargo.toml`.
- Keep macros simple; if logic becomes complex, consider if a function or trait can solve the problem instead.
