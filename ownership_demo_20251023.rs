// Rust Ownership Demonstration
// This program shows how Rust's ownership system works with examples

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
    takes_ownership(s3); // s3 is moved into the function
    
    // s3 is no longer valid here
    let x = 5;
    makes_copy(x); // x is copied (i32 implements Copy trait), so it's still valid
    println!("x is still valid after function call: {}", x);
    
    // Example 3: Returning values and ownership
    println!("\n=== Example 3: Returning Values and Ownership ===");
    let s4 = String::from("hello");
    let (s5, len) = calculate_length(s4);
    println!("The length of '{}' is {}.", s5, len);
    
    // Example 4: References and borrowing
    println!("\n=== Example 4: References and Borrowing ===");
    let s6 = String::from("rust");
    let len = calculate_length_with_reference(&s6); // &s6 creates a reference
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid
    
    // Example 5: Mutable references
    println!("\n=== Example 5: Mutable References ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change_string(&mut s7); // Pass a mutable reference
    println!("After modification: {}", s7);
    
    // Example 6: Preventing multiple mutable references
    println!("\n=== Example 6: Borrowing Rules ===");
    let mut s8 = String::from("hello");
    
    {
        let r1 = &mut s8; // First mutable borrow
        println!("First mutable borrow: {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &s8; // Now we can borrow immutably
    let r3 = &s8; // Multiple immutable borrows are allowed
    println!("Immutable borrows: {} and {}", r2, r3);
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("This function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (not move) because i32 implements Copy
fn makes_copy(some_integer: i32) {
    println!("This function received a copy of: {}", some_integer);
    // some_integer goes out of scope, but i32 implements Copy, so nothing special happens
}

// Function that takes ownership and returns ownership
fn calculate_length(s: String) -> (String, usize) {
    let length = s.len(); // len() returns the length of a String
    (s, length) // Return both the String and its length
}

// Function that takes a reference (borrows) instead of taking ownership
fn calculate_length_with_reference(s: &String) -> usize {
    s.len() // We can use the reference just like the original value
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that modifies a string through a mutable reference
fn change_string(some_string: &mut String) {
    some_string.push_str(", world!"); // push_str() appends a literal to a String
}