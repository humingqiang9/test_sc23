import System.IO
import System.Random
import Control.Monad (forM_)
import Data.Time
import Data.List (intercalate)

-- Function to generate a random string
generateRandomString :: IO String
generateRandomString = do
    -- Get current time for some uniqueness
    currentTime <- getCurrentTime
    -- Generate random uppercase letters for the filename
    randomPrefix <- mapM (\_ -> randomRIO ('A','Z')) [1..5]  -- 5 random uppercase letters
    let timeStr = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    randomSuffix <- mapM (\_ -> randomRIO ('a','z')) [1..8]  -- 8 random lowercase letters
    return $ "random_" ++ timeStr ++ "_" ++ randomPrefix ++ randomSuffix ++ ".txt"

-- Main function
main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Ctrl+D para finalizar):"
    content <- getContents
    filename <- generateRandomString
    writeFile filename content
    putStrLn $ "Texto salvo no arquivo: " ++ filename