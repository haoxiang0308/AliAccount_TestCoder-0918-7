// Rust Ownership Demo
// This program demonstrates the core concept of ownership in Rust

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s = String::from("hello"); // s is owner of the string data
        println!("Value of s: {}", s);
        // s goes out of scope here and is dropped (memory is freed)
    } // s is no longer valid here
    
    // Example 2: Move semantics
    println!("\n=== Example 2: Move Semantics ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1's value is moved to s2, s1 is no longer valid
        // println!("{}", s1); // This would cause a compile error!
        println!("Value of s2: {}", s2);
    }
    
    // Example 3: Function ownership transfer
    println!("\n=== Example 3: Function Ownership Transfer ===");
    {
        let s3 = String::from("world");
        takes_ownership(s3); // s3's value is moved into the function
        // s3 is no longer valid here
        // println!("{}", s3); // This would cause a compile error!
    }
    
    // Example 4: Function returning ownership
    println!("\n=== Example 4: Function Returning Ownership ===");
    {
        let s4 = gives_ownership(); // Function returns ownership
        println!("Value received from function: {}", s4);
        
        let s5 = String::from("rust");
        let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 receives ownership
        println!("Value received after passing through function: {}", s6);
        // s5 is no longer valid here
    }
    
    // Example 5: References and borrowing
    println!("\n=== Example 5: References and Borrowing ===");
    {
        let s7 = String::from("hello");
        let len = calculate_length(&s7); // &s7 creates a reference to s7
        println!("The length of '{}' is {}.", s7, len); // s7 is still valid here
    }
    
    // Example 6: Mutable references
    println!("\n=== Example 6: Mutable References ===");
    {
        let mut s8 = String::from("hello");
        println!("Before modification: {}", s8);
        change(&mut s8); // Pass a mutable reference
        println!("After modification: {}", s8);
    }
    
    // Example 7: Preventing multiple mutable references
    println!("\n=== Example 7: Preventing Multiple Mutable References ===");
    {
        let mut s9 = String::from("hello");
        {
            let r1 = &mut s9; // First mutable reference
            println!("Inside scope with r1: {}", r1);
        } // r1 goes out of scope
        
        // Now we can create another mutable reference
        let r2 = &mut s9;
        println!("After r1 went out of scope, r2: {}", r2);
    }
}

// Function that takes ownership of a String
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here and is dropped
    // The memory is freed
}

// Function that gives ownership of a String
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // Return ownership to the caller
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to the caller
}

// Function that borrows a reference to a String (doesn't take ownership)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't get dropped when this function ends
}

// Function that modifies a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
    // some_string is a mutable reference, so we can modify the original value
}