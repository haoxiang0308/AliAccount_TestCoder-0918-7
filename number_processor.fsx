// F# program to process a list of numbers
open System

// Function to process a list of numbers
let processNumbers numbers =
    printfn "Original list: %A" numbers
    
    // Filter even numbers
    let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
    printfn "Even numbers: %A" evenNumbers
    
    // Filter odd numbers
    let oddNumbers = List.filter (fun x -> x % 2 <> 0) numbers
    printfn "Odd numbers: %A" oddNumbers
    
    // Square each number
    let squaredNumbers = List.map (fun x -> x * x) numbers
    printfn "Squared numbers: %A" squaredNumbers
    
    // Calculate sum
    let sum = List.sum numbers
    printfn "Sum of all numbers: %d" sum
    
    // Calculate average
    let average = (float (List.sum numbers)) / (float (List.length numbers))
    printfn "Average: %.2f" average
    
    // Find maximum and minimum
    let max = List.max numbers
    let min = List.min numbers
    printfn "Maximum: %d, Minimum: %d" max min
    
    // Count of numbers
    let count = List.length numbers
    printfn "Count of numbers: %d" count

// Main execution
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25; 30]
processNumbers numbers

printfn "\nProgram execution completed!"