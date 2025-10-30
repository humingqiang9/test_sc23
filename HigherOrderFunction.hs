{-# LANGUAGE OverloadedStrings #-}

module HigherOrderFunction where

import System.Random (randomRIO)
import Data.List (intercalate)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO


-- | Función de orden superior que aplica una función a una lista y la guarda en un archivo con nombre aleatorio
applyAndSaveRandom :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandom func xs = do
    let results = map func xs
    randomName <- generateRandomName
    let filename = randomName ++ ".txt"
    writeFile filename $ unlines $ map show results
    putStrLn $ "Archivo guardado como: " ++ filename


-- | Genera un nombre aleatorio para el archivo
generateRandomName :: IO String
generateRandomName = do
    randomPart <- randomRIO (10000, 99999)  -- Genera un número aleatorio entre 10000 y 99999
    return $ "output_" ++ show randomPart