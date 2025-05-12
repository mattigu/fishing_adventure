module Commands.Move where

import System.Exit (exitSuccess)

import Types.State
import Types.Location
import Types.Fact
import Commands.Look
import Utils.PrintUtils

import qualified Data.Map as Map

go :: String -> State -> IO State
go direction state = do
    case targetLocation of
        --  First ending condition
        Just targetLocation | not $ isFactTrue WentFishing $ facts state -> do
            putStrLn "Are you sure you want to go fishing today"
            answer <- askYesNo
            case answer of
                "yes" -> do
                    putStrLn ""
                    newState <- go "n" state{ facts = addFact WentFishing $ facts state }
                    return newState
                "no" -> do
                    printLines ["You decide to take a day off and stay home. Nothing unusual happens that day.",
                        "THE END - Lazy ending"]
                    exitSuccess
        -- Normal use case
        Just targetLocation -> do
            return state {currentLocation = targetLocation}
        _ -> do
            putStr "Can''t go that way\n"
            return state

    where
        startLocation = currentLocation state
        targetLocationName = case Map.lookup direction (paths startLocation) of
            Just name -> name
            _ -> ""
        targetLocation = Map.lookup targetLocationName (nameToLocation state)
