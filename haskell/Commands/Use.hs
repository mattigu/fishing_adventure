module Commands.Use where

import Types.State
import Types.Location
import Types.Item
import Types.Inventory
import Types.WorldEntity

import qualified Data.Map as Map

use :: String -> String -> State -> IO State
use name obj state =
    case item of
        Just item | (isInInventory item inv) && (obj == " ") -> do
            putStrLn $ "Used " ++ name
            useItem name state
            return state
        Just item | (isInInventory item inv) && isHere -> do
            putStrLn $ "Used " ++ name ++ " on " ++ obj
            useItemOn name obj state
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
    putStrLn $ "Used fishing rod 2"
    let item = Map.lookup "fishing rod" (nameToItem state)
    let object = Map.lookup "water" (nameToObject state)
    return state

useItemOn name obj state = do
    putStrLn $ name ++ obj
    return state

useItem :: String -> State -> IO State
useItem item state = do return state
