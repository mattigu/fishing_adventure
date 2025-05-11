module Utils.PrintUtils where

printLines :: [String] -> IO ()
printLines xs = putStr (unlines xs)