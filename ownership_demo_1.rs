// Rust Ownership Demo
// This program demonstrates the core concepts of Rust ownership:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. There can only be one owner at a time

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // Ownership is transferred from s1 to s2
    // After this line, s1 is no longer valid
    let s2 = s1;  // s1 is moved to s2
    // println!("s1 = {}", s1);  // This would cause a compile error!
    println!("s2 = {}", s2);
    println!();

    // 2. Ownership in functions
    println!("2. Ownership in functions:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);
    
    // Ownership is moved to the function
    take_ownership(s3);
    // s3 is no longer valid here
    // println!("s3 = {}", s3);  // This would cause a compile error!
    
    let x = 5;
    println!("Before function call, x = {}", x);
    
    // x is copied (not moved) because it's an integer (Copy type)
    make_copy(x);
    println!("After function call, x = {}", x); // This works fine
    println!();

    // 3. Returning ownership
    println!("3. Returning ownership:");
    let s4 = String::from("hello");
    println!("Before function call, s4 = {}", s4);
    
    let s5 = takes_and_gives_back(s4);  // s4 is moved to function, and returned value is assigned to s5
    println!("After function call, s5 = {}", s5);
    // s4 is no longer valid here
    println!();

    // 4. References and borrowing
    println!("4. References and borrowing:");
    let s6 = String::from("hello");
    let len = calculate_length(&s6);  // Pass a reference to s6
    println!("The length of '{}' is {}.", s6, len);  // s6 is still valid
    println!();

    // 5. Mutable references
    println!("5. Mutable references:");
    let mut s7 = String::from("hello");
    println!("Before mutation: {}", s7);
    change(&mut s7);  // Pass a mutable reference
    println!("After mutation: {}", s7);
    println!();

    // 6. Multiple immutable references OR one mutable reference (but not both)
    println!("6. Borrowing rules:");
    let mut s8 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}", r1);
    println!("r2: {}", r2);
    
    // Now we can create a mutable reference (after immutable references go out of scope)
    let r3 = &mut s8;
    println!("r3: {}", r3);
    println!();

    // 7. Dangling references (this would cause a compile error if uncommented)
    println!("7. Preventing dangling references:");
    let reference_to_nothing = dangle();  // This returns a valid reference
    println!("Returned string: {}", reference_to_nothing);
    println!();
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Owned string value: {}", some_string);
    // some_string goes out of scope here and 'drop' is called
    // The memory is freed
}

// Function that works with a copy (for types that implement the Copy trait)
fn make_copy(some_integer: i32) {
    println!("Copied integer value: {}", some_integer);
    // some_integer goes out of scope, but nothing special happens since i32 implements Copy
}

// Function that takes ownership and returns it
fn takes_and_gives_back(a_string: String) -> String {
    println!("Received string: {}", a_string);
    a_string  // Return ownership of the string
}

// Function that calculates length using a reference
// This allows us to read the data without taking ownership
fn calculate_length(s: &String) -> usize {
    s.len()
}  // s is a reference, so nothing is dropped here

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}

// Function that demonstrates returning a reference correctly
fn dangle() -> String {
    let s = String::from("hello");
    
    // Instead of returning a reference to s (which would be dangling),
    // we return the owned value itself
    s
}

// Note: This function would cause a compile error if uncommented
// because it tries to return a reference to a local variable
/*
fn dangle_broken() -> &String {
    let s = String::from("hello");
    &s  // s goes out of scope here, so the reference would point to deallocated memory
}
*/