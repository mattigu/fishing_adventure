module Commands.Move where

import Types.State
import Types.Location

import Utils.Describe

import qualified Data.Map as Map

go :: String -> State -> IO State
go direction state = do
    case targetLocation of
        Just targetLocation -> do
            print(targetLocation)
            return state {i_am_at = targetLocation}

        Nothing -> do
            putStr "Can''t go that way"
            return state

    where
        currentLocation = i_am_at state
        targetLocation = Map.lookup direction (paths currentLocation)
