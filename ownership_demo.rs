// Rust Ownership Demo
// This code demonstrates the core concept of ownership in Rust

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s = String::from("hello"); // s is owner of the string data
        println!("Value of s: {}", s);
        // s goes out of scope here and is dropped automatically
    } // s is no longer valid here

    // Example 2: Move semantics
    println!("\n=== Example 2: Move Semantics ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1 is moved to s2, s1 is no longer valid
        // println!("s1: {}", s1); // This would cause a compile error!
        println!("s2: {}", s2);
    }

    // Example 3: Function ownership transfer
    println!("\n=== Example 3: Function Ownership Transfer ===");
    {
        let s3 = String::from("world");
        let len = calculate_length(s3); // s3 is moved into the function
        // println!("Value of s3: {}", s3); // This would cause a compile error!
        println!("Length is: {}", len);
    }

    // Example 4: Borrowing
    println!("\n=== Example 4: Borrowing ===");
    {
        let s4 = String::from("hello");
        let len = calculate_length_with_borrow(&s4); // s4 is borrowed, not moved
        println!("Value of s4: {}", s4); // This works because s4 wasn't moved
        println!("Length is: {}", len);
    }

    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    {
        let mut s5 = String::from("hello");
        println!("Before modification: {}", s5);
        change_string(&mut s5); // Mutably borrow s5
        println!("After modification: {}", s5);
    }

    // Example 6: Preventing multiple mutable references
    println!("\n=== Example 6: Multiple Mutable Reference Rule ===");
    {
        let mut s6 = String::from("hello");
        {
            let r1 = &mut s6; // First mutable reference
            println!("First mutable reference: {}", r1);
        } // r1 goes out of scope
        
        let r2 = &mut s6; // Now we can create another mutable reference
        println!("Second mutable reference: {}", r2);
    }
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
    // s is dropped here, and the memory is freed
}

// Function that borrows a reference to a String
fn calculate_length_with_borrow(s: &String) -> usize {
    s.len()
    // s is not dropped here because we only borrowed it
}

// Function that mutably borrows a string to modify it
fn change_string(s: &mut String) {
    s.push_str(", world!");
    // The string is modified but ownership remains with the caller
}