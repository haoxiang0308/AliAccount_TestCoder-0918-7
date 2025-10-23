# Rust Ownership Demo

This project contains a Rust program that demonstrates the core concepts of ownership in Rust programming language.

## File: ownership_demo.rs

The main file contains examples of:

1. **Basic Ownership Transfer**: Shows how ownership moves from one variable to another
2. **Ownership with Functions**: Demonstrates how passing values to functions transfers ownership
3. **Copy vs Move**: Shows the difference between types that implement Copy trait vs those that don't
4. **Returning Values and Ownership**: Shows how ownership can be returned from functions
5. **References and Borrowing**: Demonstrates how to use references to avoid taking ownership
6. **Mutable References**: Shows how to modify data through mutable references
7. **Reference Rules**: Explains Rust's borrowing rules (one mutable reference OR multiple immutable references)

## Key Concepts Demonstrated

- **Ownership**: Each value in Rust has a variable that's called its owner
- **Move Semantics**: When assigning a value to another variable, ownership transfers
- **Borrowing**: Using references (&) to access data without taking ownership
- **Mutable References**: Using &mut to allow modification of borrowed data
- **Borrowing Rules**: At any time, you can have either one mutable reference or any number of immutable references

## How to Run

To run this program, you need Rust installed:

```bash
# Install Rust
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# Compile and run
rustc ownership_demo.rs -o ownership_demo
./ownership_demo
```

Or with Cargo:
```bash
cargo run
```

The program will output examples of each ownership concept in action.