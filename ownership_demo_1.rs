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
        let s3 = String::from("inner scope");
        println!("s3: {}", s3);
    } // s3 goes out of scope here and is dropped

    // Demonstrating ownership transfer with functions
    let s4 = String::from("hello from main");
    println!("Before function call: {}", s4);
    
    // s4's ownership is moved to the function
    take_ownership(s4);
    
    // println!("After function call: {}", s4); // This would cause a compile error!
    
    // Demonstrating borrowing - allows using value without taking ownership
    let s5 = String::from("hello world");
    let len = calculate_length(&s5); // &s5 creates a reference
    println!("The length of '{}' is {}.", s5, len); // s5 is still valid here
    
    // Demonstrating mutable borrowing
    let mut s6 = String::from("hello");
    println!("Before mutation: {}", s6);
    change(&mut s6); // Pass mutable reference
    println!("After mutation: {}", s6);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("String received: {}", some_string);
    // some_string goes out of scope here, and is dropped
}

// Function that takes a reference (borrows) instead of taking ownership
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't get dropped when this function ends
}

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // Modify the original string through the reference
}