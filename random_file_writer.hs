import System.IO
import System.CPUTime
import Data.Char

-- Gera um nome de arquivo aleatório baseado no tempo atual
generateRandomName :: IO String
generateRandomName = do
    currentTime <- getCPUTime
    let randomChars = take 10 $ show currentTime
    return $ "random_" ++ randomChars ++ ".txt"

-- Lê entrada do usuário até que uma linha vazia seja digitada
readUserInput :: IO String
readUserInput = do
    putStrLn "Digite seu conteúdo (pressione Enter em uma linha vazia para terminar):"
    lines <- readLines []
    return $ unlines lines
  where
    readLines acc = do
        line <- getLine
        if null line
            then return (reverse acc)
            else readLines (line:acc)

main :: IO ()
main = do
    content <- readUserInput
    fileName <- generateRandomName
    writeFile fileName content
    putStrLn $ "Conteúdo salvo no arquivo: " ++ fileName