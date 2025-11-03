import System.Random
import Data.Time
import Data.Time.Format
import System.IO
import Control.Monad

-- Generate a random string of specified length
generateRandomString :: Int -> IO String
generateRandomString len = do
    gen <- getStdGen
    let (randomValues, _) = splitRandom gen
    return $ take len $ map (chars !!) $ randomRs (0, length chars - 1) gen
  where
    chars = ['a'..'z'] ++ ['A'..'Z'] ++ ['0'..'9']

-- Alternative approach: split the generator to avoid reuse issues
splitRandom :: StdGen -> ([Int], StdGen)
splitRandom gen = (randomRs (0, length chars - 1) gen, gen')
  where
    chars = ['a'..'z'] ++ ['A'..'Z'] ++ ['0'..'9']
    (_, gen') = random gen

-- Better approach: use newStdGen to get a fresh generator
generateRandomString' :: Int -> IO String
generateRandomString' len = do
    gen <- newStdGen
    return $ take len $ map (chars !!) $ randomRs (0, length chars - 1) gen
  where
    chars = ['a'..'z'] ++ ['A'..'Z'] ++ ['0'..'9']

-- Generate a random filename with timestamp for uniqueness
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Get current timestamp for some uniqueness
    currentTime <- getCurrentTime
    let timeStr = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    
    -- Generate a random string
    randomStr <- generateRandomString' 8
    
    return $ "user_input_" ++ timeStr ++ "_" ++ randomStr ++ ".txt"

main :: IO ()
main = do
    putStrLn "Enter your text (press Ctrl+D or Ctrl+Z on Windows to finish):"
    
    -- Read multiple lines until EOF
    content <- getContents
    
    -- Generate a random filename
    fileName <- generateRandomFileName
    
    -- Write the content to the file
    writeFile fileName content
    
    putStrLn $ "Content saved to file: " ++ fileName