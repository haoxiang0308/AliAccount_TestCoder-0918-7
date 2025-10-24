// F# program to process a list of numbers

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25; 30]

// Function to filter even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers

// Function to square each number
let squaredNumbers = List.map (fun x -> x * x) numbers

// Function to calculate sum
let sum = List.sum numbers

// Function to calculate average
let average = List.average (List.map float numbers)

// Function to find maximum value
let max = List.max numbers

// Function to find minimum value
let min = List.min numbers

// Function to filter numbers greater than a threshold
let numbersGreaterThan threshold = List.filter (fun x -> x > threshold) numbers

// Display results
printfn "Original numbers: %A" numbers
printfn "Even numbers: %A" evenNumbers
printfn "Squared numbers: %A" squaredNumbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Maximum: %d" max
printfn "Minimum: %d" min
printfn "Numbers greater than 10: %A" (numbersGreaterThan 10)

// Additional processing: calculate factorial of each number (for smaller numbers)
let factorial n = 
    if n <= 1 then 1
    else [2..n] |> List.fold (*) 1

let smallNumbers = List.filter (fun x -> x <= 10) numbers
let factorials = List.map factorial smallNumbers
printfn "Factorials of numbers <= 10: %A" factorials