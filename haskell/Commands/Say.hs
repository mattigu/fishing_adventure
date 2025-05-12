module Commands.Say where

import Types.State
import Types.Location
import Types.Fact
import Types.Item
import Types.WorldEntity
import Types.Color
import Utils.PrintUtils


say:: String -> State -> IO State
say what state = do
    case (not (isFactTrue SaidShark $ facts state)) && (currLoc == cell) && (what == "sharks") of
        True -> do
            printLines [
                "You start shouting 'SHAAAARKS!!'",
                "",
                "In preparation the guard suddenly puffs up to several times his original size. He is now firmly",
                "stuck in the corridor between prison bars from both sides. You notice that the " ++ colorText Green "cell key" ++ " is now within your reach."]
            let updatedLocation = addToLocation cell_key currLoc
            let finalLocation = addPath ("n", locName prison_corridor) updatedLocation
            let newFacts = addFact SaidShark $ facts state
            let newState = state{ currentLocation=finalLocation, facts=newFacts }
            let finalState = updateLocations finalLocation newState
            return finalState
        False -> do
            putStrLn "It had not effect"
            return state
    where
        currLoc = currentLocation state
