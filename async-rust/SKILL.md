---
name: async-rust
description: >-
  Best practices for asynchronous Rust development, including async/await syntax, 
  Tokio runtime usage, Send/Sync requirements, and avoiding common pitfalls.
license: MIT
version: 1.0.0
---

# Asynchronous Rust

## Overview
Asynchronous programming in Rust allows for high-concurrency tasks without the overhead of one-thread-per-connection. This skill focuses on using the `Tokio` runtime and writing correct, performant async code.

## When to Use
Activate this skill when:
- Implementing web servers or network clients.
- Troubleshooting errors like `future cannot be sent between threads safely`.
- Managing shared state across async tasks using `Arc` and `Mutex`.
- Optimizing performance for I/O-bound workloads.

## Instructions

### 1. Concurrency vs Parallelism
- **`tokio::spawn`**: Use this to run tasks concurrently on the runtime's thread pool. Tasks must be `'static` and `Send`.
- **`join!` and `select!`**: Use `join!` to wait for multiple futures to complete. Use `select!` to wait for the *first* future to complete (e.g., handling timeouts or cancellation).

### 2. State Management
- **`Arc<T>`**: Use for shared ownership across threads.
- **`tokio::sync::Mutex`**: Use this instead of `std::sync::Mutex` if you need to hold the lock across an `.await` point.
- **`std::sync::Mutex`**: Prefer this for synchronous, short-lived locks that are *not* held across `.await` points, as it is faster.

### 3. Avoiding Pitfalls
- **Never Block**: Do not use blocking I/O (`std::fs`, `std::net`) inside an `async` function. Use `tokio::fs` or `tokio::task::spawn_blocking`.
- **Async Lifetimes**: Be careful with references in async blocks. The compiler often requires `move` closures to ensure data lives long enough for the future.
- **Send/Sync**: If a future is not `Send`, ensure you aren't holding non-`Send` types (like `RefCell` or `Rc`) across an `.await` point.

## Examples

### Scenario: Shared Async State
**Requirement**: Increment a counter from multiple concurrent tasks.
**Implementation**:
```rust
use std::sync::Arc;
use tokio::sync::Mutex;

#[tokio::main]
async fn main() {
    let counter = Arc::new(Mutex::new(0));
    let mut handles = vec![];

    for _ in 0..10 {
        let counter = Arc::clone(&counter);
        let handle = tokio::spawn(async move {
            let mut lock = counter.lock().await;
            *lock += 1;
        });
        handles.push(handle);
    }

    for handle in handles {
        handle.await.unwrap();
    }
}
```

### Scenario: Handling Timeouts
**Requirement**: Perform a request but time out after 5 seconds.
**Implementation**:
```rust
use tokio::time::{timeout, Duration};

async fn do_request() { /* ... */ }

async fn run() {
    match timeout(Duration::from_secs(5), do_request()).await {
        Ok(_) => println!("Success"),
        Err(_) => println!("Request timed out"),
    }
}
```

## Notes
- Async functions return a `Future` which does nothing until `.await`ed.
- Use `tokio::task::spawn_blocking` for CPU-intensive tasks to avoid starving the async executor.
