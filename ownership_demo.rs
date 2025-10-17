// Rust Ownership Demonstration
// This program shows how Rust's ownership system works

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile error:
    // println!("{}", s1); // Error: value borrowed here after move
    
    println!("s2: {}", s2);
    
    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3 is moved into the function
    // s3 is no longer valid here
    
    let x = 5;
    make_copy(x); // x is copied (not moved) because i32 implements Copy trait
    println!("x is still valid after function call: {}", x); // This works fine
    
    // Example 3: Functions returning values
    println!("\n=== Example 3: Functions Returning Values ===");
    let s4 = gives_ownership(); // Function returns ownership
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // Function takes and returns ownership
    println!("s4: {}, s6: {}", s4, s6);
    
    // Example 4: References and borrowing
    println!("\n=== Example 4: References and Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // &s7 creates a reference to s7
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid
    
    // Example 5: Mutable references
    println!("\n=== Example 5: Mutable References ===");
    let mut s8 = String::from("hello");
    println!("Before modification: {}", s8);
    change(&mut s8); // Pass a mutable reference
    println!("After modification: {}", s8);
    
    // Example 6: Multiple references
    println!("\n=== Example 6: Multiple References ===");
    let mut s9 = String::from("hello");
    {
        let r1 = &mut s9;
        // println!("{}", r1); // Uncommenting this would cause an error
        // because we're trying to borrow after a mutable borrow
    } // r1 goes out of scope here
    
    let r2 = &s9; // Now we can create an immutable reference
    let r3 = &s9; // Multiple immutable references are allowed
    println!("r2: {}, r3: {}", r2, r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Owned string value: {}", some_string);
} // some_string goes out of scope and is dropped

// Function that works with a copy (not move) for types that implement Copy trait
fn make_copy(some_integer: i32) {
    println!("Copied integer value: {}", some_integer);
} // some_integer goes out of scope, but nothing special happens

// Function that returns ownership
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // Return ownership to caller
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to caller
}

// Function that calculates length using a reference
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // Reference goes out of scope, nothing happens

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // Append to the string
}