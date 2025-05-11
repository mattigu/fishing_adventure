module Commands.Use where

import Types.State
import Types.Location
import Types.Item
import Types.Inventory
import Types.WorldEntity
import Utils.PrintUtils

import qualified Data.Map as Map

use :: String -> String -> State -> IO State
use name obj state =
    case item of
        Just item | (isInInventory item inv) && (obj == " ") -> do
            putStrLn $ "Used " ++ name
            newState <- useItem name state
            return newState
        Just item | (isInInventory item inv) && isHere -> do
            putStrLn $ "Used " ++ name ++ " on " ++ obj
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
    let text = [
            "It's a good day. You pull fish after fish with no sign of stopping.",
            "After a few hours you cast your fishing rod one last time.",
            "",
            "A fish catches instantly but something is wrong. The fish is extremely strong. You fight for several minutes,",
            "but refusing to let go, you get pulled inside the water.",
            "",
            "You crossed the line with fishing today, human. You'll stay here until the king has time to proceed with your execution."]
    printLines text
    return state{ currentLocation = cell, inventory = deleteItem fishing_rod $ inventory state}

useItemOn "cabinet key" "cabinet" state = do
    let text = ["a"]
    printLines text
    return state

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
            "It's a cabinet key.",
            "You pick it up."]
    printLines text
    return state{ inventory = addItem cabinet_key $ deleteItem cake $ inventory state}

useItem item state = do return state
