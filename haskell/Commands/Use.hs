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
        Just item | (isInInventory item inv) && isHere -> do
            putStrLn $ "Used " ++ name
            useItem name state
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

useItem :: String -> State -> IO State
useItem "fishing rod" state = do
    putStrLn $ "Used fishing rod 2"
    let object = Map.lookup "fishing_rod" (nameToObject state)
    return state

-- useItem "key" state = do
--     let object = Map.lookup "key" (nameToObject state)
--     return state