// Rust Ownership Demonstration
// This code shows the three main rules of ownership in Rust

fn main() {
    // Rule 1: Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // Rule 2: There can only be one owner at a time
    // When we transfer ownership, the original variable becomes invalid
    let s2 = s1; // s1's ownership is moved to s2
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // Rule 3: When the owner goes out of scope, the value will be dropped
    {
        let s3 = String::from("world");
        println!("s3: {}", s3);
        // s3 goes out of scope here and is dropped
    } // End of scope

    // s3 is no longer accessible here

    // Demonstrating ownership with functions
    let s4 = String::from("ownership");
    let len = calculate_length(s4); // s4 is moved to the function
    // println!("s4: {}", s4); // This would cause a compile error!
    println!("Length: {}", len);

    // Using references to avoid taking ownership
    let s5 = String::from("reference");
    let len2 = calculate_length_with_ref(&s5); // s5 is borrowed, not moved
    println!("s5: {} with length: {}", s5, len2); // s5 is still valid here

    // Mutable references
    let mut s6 = String::from("hello");
    println!("Before mutation: {}", s6);
    change_string(&mut s6);
    println!("After mutation: {}", s6);

    // Multiple immutable references OR one mutable reference (but not both)
    let mut s7 = String::from("test");
    let r1 = &s7; // immutable reference
    let r2 = &s7; // another immutable reference
    println!("r1 and r2: {} and {}", r1, r2);

    let r3 = &mut s7; // mutable reference - this would be an error if r1 and r2 were still in scope
    println!("r3 (mutable): {}", r3);
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
} // s goes out of scope and is dropped

// Function that takes a reference to avoid taking ownership
fn calculate_length_with_ref(s: &String) -> usize {
    s.len()
} // s is a reference, so it doesn't get dropped

// Function that modifies a string through a mutable reference
fn change_string(s: &mut String) {
    s.push_str(", world!");
}