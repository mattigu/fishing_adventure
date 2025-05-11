module Utils.PossiblePaths where

import Types.State
import Types.Location
import Types.Color

import qualified Data.Map as Map

possiblePaths :: State -> IO ()
possiblePaths state = do
    putStrLn("Possible paths:")
    mapM_ printRow currentLocationPaths

    where
        currentLocationPaths = Map.toList (paths $ currentLocation state)
        printRow (direction, location) =
            putStrLn $ direction ++ " - " ++ colorText Red (locName location)

