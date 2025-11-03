import System.Random
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
mapAndSaveRandomFile :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
mapAndSaveRandomFile f xs = do
    randomName <- generateRandomFileName
    let result = map f xs
    writeFile randomName (intercalate "\n" (map show result))
    putStrLn $ "Resultado guardado en: " ++ randomName

-- Genera un nombre de archivo aleatorio
generateRandomFileName :: IO String
generateRandomFileName = do
    randomPart <- randomIO :: IO Int
    return $ "output_" ++ show randomPart ++ ".txt"

-- Ejemplo de uso
main :: IO ()
main = do
    let numbers = [1, 2, 3, 4, 5]
    mapAndSaveRandomFile (^2) numbers  -- Aplica la función de elevar al cuadrado a la lista de números