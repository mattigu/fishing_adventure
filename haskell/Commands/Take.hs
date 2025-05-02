module Commands.Take where

import Types.State
import Types.Location
import Types.Item
import Types.Inventory

import qualified Data.Map as Map

takeItem :: String -> State -> IO State
takeItem name state = do
    case item of
        Just item | isItemInLocation item here -> do
            let updatedInventory = deleteItemFromLocation item here
            let updatedInventory = addItem item inv
            putStrLn $ "Picked up " ++ name
            return state {inventory = updatedInventory}

        Nothing -> do
            putStrLn "Can't pick that up"
            return state

    where
        here = currentLocation state
        item = Map.lookup name (nameToItem state)
        inv = inventory state


