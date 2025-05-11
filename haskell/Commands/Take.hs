module Commands.Take where

import Types.State
import Types.Location
import Types.Item
import Types.Inventory
import Types.WorldEntity

import qualified Data.Map as Map

takeItem :: String -> State -> IO State
takeItem name state =
    case item of
        Just item | isEntityInLocation item here && isVisible item -> do
            let updatedLocation = deleteItemFromLocation item here
            let updatedInventory = addItem item inv
            putStrLn $ "Picked up " ++ name
            let updatedState = updateLocations updatedLocation state
            return updatedState {currentLocation = updatedLocation, inventory = updatedInventory}

        Just _ -> do
            putStrLn "Item is not here"
            return state

        Nothing -> do
            putStrLn "Item doesn't exist"
            return state

    where
        here = currentLocation state
        item = Map.lookup name (nameToItem state)
        inv = inventory state


