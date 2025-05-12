module Commands.Take where

import Types.State
import Types.Location
import Types.Item
import Types.Inventory
import Types.WorldEntity
import Types.Color

import qualified Data.Map as Map

takeItem :: String -> State -> IO State
takeItem name state =
    case item of
        Just item | isEntityInLocation item here-> do
            putStrLn $ ""
            let updatedLocation = deleteFromLocation item here
            let updatedInventory = addItem item inv
            putStrLn $ "Picked up " ++ (colorText Green name)
            let updatedState = updateLocations updatedLocation state
            let finalState = updatedState{currentLocation = updatedLocation, inventory = updatedInventory}
            return finalState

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

