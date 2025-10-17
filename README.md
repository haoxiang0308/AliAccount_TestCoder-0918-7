# Rust Ownership Demo

This repository contains a Rust program that demonstrates the concept of ownership, which is a fundamental feature of the Rust programming language.

## The Code

The file `ownership_demo.rs` contains examples of:

1. Basic ownership transfer
2. Ownership with functions
3. Functions returning values
4. References and borrowing
5. Mutable references
6. Multiple references

## How to Run

To run this code, you need to have Rust installed on your system. If you don't have Rust installed, you can install it by following the instructions at https://www.rust-lang.org/tools/install

Once Rust is installed, you can run the program with:

```bash
rustc ownership_demo.rs
./ownership_demo
```

Or if you have cargo installed:

```bash
cargo run
```

## About Rust Ownership

Ownership is Rust's most unique feature. It enables Rust to make memory safety guarantees without needing a garbage collector. The ownership system has three main rules:

1. Each value in Rust has a variable that's called its owner.
2. There can only be one owner at a time.
3. When the owner goes out of scope, the value will be dropped.

This system prevents common programming errors like memory leaks, use-after-free bugs, and data races at compile time.