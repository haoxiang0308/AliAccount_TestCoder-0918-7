// F# program to process a list of numbers

open System

// Function to process a list of numbers
let processNumbers numbers =
    printfn "Original list: %A" numbers
    
    // Filter positive numbers
    let positiveNumbers = List.filter (fun x -> x > 0) numbers
    printfn "Positive numbers: %A" positiveNumbers
    
    // Square each number
    let squaredNumbers = List.map (fun x -> x * x) numbers
    printfn "Squared numbers: %A" squaredNumbers
    
    // Calculate sum
    let sum = List.sum numbers
    printfn "Sum: %d" sum
    
    // Calculate average
    let average = 
        if List.length numbers > 0 then
            float (List.sum numbers) / float (List.length numbers)
        else
            0.0
    printfn "Average: %.2f" average
    
    // Find maximum and minimum
    let max = 
        if List.length numbers > 0 then
            List.max numbers
        else
            0
    let min = 
        if List.length numbers > 0 then
            List.min numbers
        else
            0
    printfn "Max: %d, Min: %d" max min
    
    // Return processed results
    (positiveNumbers, squaredNumbers, sum, average, max, min)

// Example usage
let sampleNumbers = [1; -3; 5; 8; -2; 10; 6; -1; 4; 7]
let results = processNumbers sampleNumbers

// Additional processing: count even numbers
let evenCount = List.filter (fun x -> x % 2 = 0) sampleNumbers |> List.length
printfn "Count of even numbers: %d" evenCount

// Create a new list with only odd numbers
let oddNumbers = List.filter (fun x -> x % 2 <> 0) sampleNumbers
printfn "Odd numbers: %A" oddNumbers