module Utils.PossiblePaths where

import Types.State
import Types.Location

import qualified Data.Map as Map

possiblePaths :: State -> IO ()
possiblePaths state = do
    putStrLn("Possible paths:")
    mapM_ printRow (Map.toList currentLocationPaths)

    where
        currentLocationPaths = paths $ currentLocation state
        printRow (direction, location) = putStrLn $ direction ++ " - " ++"\ESC[95m\ESC[1m" ++ locName location ++"\ESC[0m"

