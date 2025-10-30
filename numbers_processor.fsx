// F# program to process a list of numbers and save to a file with random name

open System
open System.IO

// Function to process a list of numbers (example: calculate squares)
let processNumbers numbers = 
    numbers |> List.map (fun x -> x * x)

// Function to generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let randomPart = String.init 8 (fun _ -> 
        let num = random.Next(0, 36)
        if num < 10 then char (48 + num) // digits 0-9
        else char (65 + num - 10)) // letters A-Z
    sprintf "output_%s%s" randomPart extension

// Main function
let processListAndSave numbers =
    printfn "Original list: %A" numbers
    
    // Process the numbers (in this example, we square each number)
    let processedNumbers = processNumbers numbers
    printfn "Processed list (squared): %A" processedNumbers
    
    // Generate a random filename
    let fileName = generateRandomFileName ".txt"
    printfn "Saving to file: %s" fileName
    
    // Save the processed numbers to the file
    let content = sprintf "Original numbers: %A\nProcessed numbers: %A" numbers processedNumbers
    File.WriteAllText(fileName, content)
    
    printfn "File saved successfully!"

// Example usage with a sample list of numbers
let sampleNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]
processListAndSave sampleNumbers

printfn "Program completed."