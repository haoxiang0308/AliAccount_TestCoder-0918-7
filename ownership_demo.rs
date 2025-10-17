// Rust Ownership Demonstration
// This code shows how Rust's ownership system works

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s = String::from("hello"); // s comes into scope
        println!("Value of s: {}", s); // s is valid here
    } // s goes out of scope and is dropped

    // Example 2: Moving ownership
    println!("\n=== Example 2: Moving Ownership ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1's value is moved to s2, s1 is no longer valid
        // println!("{}", s1); // This would cause a compile error!
        println!("s2 = {}", s2);
    }

    // Example 3: Cloning to avoid move
    println!("\n=== Example 3: Cloning to avoid move ===");
    {
        let s1 = String::from("hello");
        let s2 = s1.clone(); // Deep copy is made
        println!("s1 = {}, s2 = {}", s1, s2); // Both are valid
    }

    // Example 4: Functions and ownership
    println!("\n=== Example 4: Functions and Ownership ===");
    {
        let s = String::from("hello"); // s comes into scope
        takes_ownership(s); // s's value moves into the function...
        // ... and is no longer valid here
        
        let x = 5; // x comes into scope
        makes_copy(x); // x would move into the function,
        // but i32 implements Copy, so x is still valid
        println!("x is still valid after function call: {}", x);
    }

    // Example 5: Return values and scope
    println!("\n=== Example 5: Return Values and Scope ===");
    {
        let s1 = gives_ownership(); // gives_ownership moves its return value into s1
        let s2 = String::from("hello"); // s2 comes into scope
        let s3 = takes_and_gives_back(s2); // s2 is moved into takes_and_gives_back,
        // which also moves its return value into s3
        println!("s1 = {}, s3 = {}", s1, s3);
        // s2 is no longer valid here because it was moved
    }

    // Example 6: References and borrowing
    println!("\n=== Example 6: References and Borrowing ===");
    {
        let s1 = String::from("hello");
        let len = calculate_length(&s1); // &s1 creates a reference to s1
        println!("The length of '{}' is {}.", s1, len); // s1 is still valid here
    }

    // Example 7: Mutable references
    println!("\n=== Example 7: Mutable References ===");
    {
        let mut s = String::from("hello");
        println!("Before modification: {}", s);
        change(&mut s); // Pass a mutable reference
        println!("After modification: {}", s);
    }
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("String taken by ownership: {}", some_string);
} // some_string goes out of scope and `drop` is called

// Function that takes a copy of a value that implements Copy trait
fn makes_copy(some_integer: i32) {
    println!("Integer taken by copy: {}", some_integer);
} // some_integer goes out of scope, but nothing special happens

// Function that gives ownership by returning a value
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // some_string is returned and moves out to the calling function
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // a_string is returned and moves out to the calling function
}

// Function that calculates length by borrowing (using a reference)
fn calculate_length(s: &String) -> usize { // s is a reference to a String
    s.len() // We can use the reference just like the original value
} // s goes out of scope, but since it doesn't have ownership of what it refers to,
  // nothing happens

// Function that modifies a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // We can modify the value through the mutable reference
}