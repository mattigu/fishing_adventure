module Utils.PrintUtils where

printLines :: [String] -> IO ()
printLines xs = putStr (unlines xs)


askYesNo :: IO String
askYesNo = do
    putStrLn "Enter 'yes' or 'no':"
    input <- getLine
    if input == "yes" || input == "no"
        then return input
        else do
            putStrLn "Invalid input. Try again."
            askYesNo