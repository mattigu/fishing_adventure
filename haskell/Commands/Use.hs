module Commands.Use where

import Types.State
import Types.Location
import Types.Item
import Types.Inventory
import Types.WorldEntity
import Types.Fact
import Types.Color
import Types.Object
import Utils.PrintUtils

import qualified Data.Map as Map

use :: String -> String -> State -> IO State
use name obj state =
    case item of
        Just item | (isInInventory item inv) && (obj == " ") -> do
            putStrLn $ ""
            newState <- useItem name state
            return newState
        Just item | (isInInventory item inv) && isHere -> do
            putStrLn $ ""
            newState <- useItemOn name obj state
            return newState
        Just _ -> do
            putStrLn $ "Can't use that here"
            return state
        Nothing -> do
            putStrLn $ "Item or object doesn't exist"
            return state
    where
        item = Map.lookup name (nameToItem state)
        inv = inventory state
        currLoc = currentLocation state
        object = Map.lookup obj (nameToObject state)
        isHere = case object of
            Just object -> do isEntityInLocation object currLoc
            Nothing -> do False

useItemOn :: String -> String -> State -> IO State
useItemOn "fishing rod" "water" state = do
    printLines text
    return newState{ currentLocation = cell, inventory = deleteItem fishing_rod $ inventory state }
    where
        -- updates fishing rod visibility and description
        newState = updateItems fishing_rod{isVisible=False, itemDescription=["You thought it was gone forever. It''s still as good as new."]} state
        text = [
            "It's a good day. You pull fish after fish with no sign of stopping.",
            "After a few hours you cast your fishing rod one last time.",
            "",
            "A fish catches instantly but something is wrong. The fish is extremely strong. You fight for several minutes,",
            "but refusing to let go, you get pulled inside the water.",
            "",
            "You crossed the line with fishing today, human. You'll stay here until the king has time to proceed with your execution."]

useItemOn "cell key" "door" state = do
    case isFactTrue CellUnlocked $ facts state of
        True -> do
            putStrLn "It's already open"
            return state
        _ -> do
            printLines text
            let newLocation = addPath ("n", locName prison_corridor) $ currentLocation state
            let newState = updateLocations newLocation state
            let finalState = newState { facts = addFact CellUnlocked $ facts newState }
            return finalState
    where
        text = ["You open the cell."]



useItemOn "fishing rod" "hole" state = do
    case isFactTrue GotNecklace $ facts state of
        True -> do
            putStrLn "You already checked it"
            return state
        _ -> do
            printLines text
            return state{ inventory = newInventory, facts = addFact GotNecklace $ facts state}
    where
        text = [
            "After multiple minutes of frustration you succeed. It's just a " ++ colorText Green "big tooth on a string" ++ ".",
            "Disappointed, you put it into your pocket."]
        newInventory = addItem sharktooth_necklace $ inventory state

useItemOn "cabinet key" "cabinet" state = do
    case isFactTrue CabinetUnlocked $ facts state of
        True -> do
            putStrLn "It's already unlocked"
            return state
        _ -> do
            printLines text
            return newStateFinal { currentLocation=updatedLoc, facts = addFact CabinetUnlocked $ facts state }
    where
        text = ["The cabinet opens with a quiet click."]
        currLoc = currentLocation state
        updatedLoc = addToLocation strawberry_bait currLoc
        newCabinet = cabinet{objectDescription =
            ["The fancy cabinet is filled with your strawberry flavoured " ++ colorText Green "bait" ++ ".",
            "You're happy knowing it's a hit among the fish"]}
        newState = updateLocations updatedLoc state
        newStateFinal = updateObjects newCabinet newState

useItemOn "fishing rod" "trash pile" state = do
    let inv = inventory state
    case (not (isFactTrue TriedFishingLever $ facts state)) of
        True -> do
            printLines [
                "You were too weak and your aim isn't that great, you must lock in and use some force and focus. Try again"]
            let newFacts = addFact TriedFishingLever $ facts state
            return state{ facts=newFacts }
        False -> do
            if isInInventory lever inv then do
                printLines [
                    "There's nothing to catch."]
                return state
            else do
                printLines [
                    "The hook perfectly wraps around the " ++ colorText Green "lever" ++ " and you pull it down.",
                    "You you acquire " ++ colorText Green "lever" ++ "."]
                return state{inventory = addItem lever $ inventory state}

useItemOn name obj state = do
    putStrLn $ name ++ obj
    return state

useItem :: String -> State -> IO State
useItem "cake" state = do
    let text = [
            "",
            "You start eating the fishiest cake of your life, both literally and metaphorically.",
            "You nearly chip your tooth on something hard.",
            "",
            "It's a " ++ colorText Green "cabinet key",
            "You pick it up."]
    printLines text
    return state{ inventory = addItem cabinet_key $ deleteItem cake $ inventory state}

useItem "fish costume" state = do
    printLines text
    return state { facts = addFact WearingCostume $ facts state }
    where
        text = ["It's a tight fit but you manage to put it on."]

useItem item state = do return state
