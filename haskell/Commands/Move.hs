module Commands.Move where

import Types.State
import Types.Location
import Commands.Look

import qualified Data.Map as Map

go :: String -> State -> IO State
go direction state = do
    case targetLocation of
        Just targetLocation -> do
            print(targetLocation)
            return state {currentLocation = targetLocation}
        Nothing -> do
            putStr "Can''t go that way\n"
            return state

    where
        startLocation = currentLocation state
        targetLocation = Map.lookup direction (paths startLocation)
