# Random File Writer in Haskell

This program reads user input from stdin and saves it to a file with a randomly generated name.

## How it works

1. The program prompts the user to enter text
2. It reads all input until EOF (Ctrl+D on Unix/Linux, Ctrl+Z on Windows)
3. It generates a random filename in the format: `random_YYYYMMDD_HHMMSS_ABCDEabcde.txt`
   - `YYYYMMDD_HHMMSS`: Current timestamp for uniqueness
   - `ABCDE`: 5 random uppercase letters
   - `abcde`: 8 random lowercase letters
4. It saves the user input to the randomly named file
5. It prints the name of the file where the content was saved

## Dependencies

- GHC (Glasgow Haskell Compiler)
- Standard Haskell libraries (System.IO, System.Random, Data.Time)

## How to run

```bash
# Compile the program
ghc random_file_writer.hs

# Run the executable
./random_file_writer
```

Then enter your text and press Ctrl+D (or Ctrl+Z on Windows) to save it to a randomly named file.