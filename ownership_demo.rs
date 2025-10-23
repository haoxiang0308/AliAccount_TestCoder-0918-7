// Rust Ownership Demonstration
// This file demonstrates the core concepts of ownership in Rust

fn main() {
    println!("=== Rust Ownership Concepts Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic Ownership Transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After move: s1 is no longer valid\n");

    // 2. Ownership with functions
    println!("2. Ownership with Functions:");
    let s3 = String::from("world");
    println!("Before function call: s3 = {}", s3);
    
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("s3 = {}", s3); // This would cause a compile error!
    
    let x = 5; // Integer types implement Copy trait
    println!("Before function call: x = {}", x);
    make_copy(x); // x is copied, not moved
    println!("After function call: x = {} (still valid)\n", x);

    // 3. Returning values and ownership
    println!("3. Returning Values and Ownership:");
    let s4 = String::from("hello");
    println!("Original string: s4 = {}", s4);
    
    let (s5, len) = calculate_length(s4); // s4 is moved to the function
    println!("Returned string: s5 = {}, length = {}\n", s5, len);

    // 4. References and borrowing
    println!("4. References and Borrowing:");
    let s6 = String::from("Rust");
    let len = calculate_length_with_reference(&s6); // s6 is borrowed
    println!("String: s6 = {}, length = {} (s6 still owns the value)\n", s6, len);

    // 5. Mutable references
    println!("5. Mutable References:");
    let mut s7 = String::from("Hello");
    println!("Before mutation: s7 = {}", s7);
    change_string(&mut s7); // Borrow s7 as mutable
    println!("After mutation: s7 = {}\n", s7);

    // 6. Multiple references rules
    println!("6. Reference Rules:");
    let mut s8 = String::from("test");
    
    {
        let r1 = &mut s8; // First mutable reference
        println!("r1 = {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &s8; // Now we can create an immutable reference
    let r3 = &s8; // Multiple immutable references are allowed
    println!("r2 = {}, r3 = {}", r2, r3);
    
    let r4 = &mut s8; // Now we can create a mutable reference again
    println!("r4 = {}", r4);
    println!("s8 = {}", s8); // Using s8 directly still works
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy of an integer (Copy trait)
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that takes ownership and returns ownership
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len();
    (s, length) // Return both the string and its length
}

// Function that uses a reference to avoid taking ownership
fn calculate_length_with_reference(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
}

// Function that modifies a string through a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", world!"); // Append to the string
}