// F# program to process a list of numbers

open System
open System.IO

// Function to process a list of numbers (example: calculate sum, average, and square each number)
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)  // Convert to float for averaging
    let squared = List.map (fun x -> x * x) numbers
    (sum, average, squared)

// Example list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let sum, average, squared = processNumbers numbers

// Create a random filename
let random = Random()
let fileName = sprintf "output_%d.txt" (random.Next(10000, 99999))

// Format the output
let output = 
    sprintf "Original numbers: %A\nSum: %d\nAverage: %f\nSquared numbers: %A" 
            numbers sum average squared

// Write the output to the file
File.WriteAllText(fileName, output)

printfn "Processed numbers and saved to %s" fileName
printfn "Original numbers: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %f" average
printfn "Squared numbers: %A" squared