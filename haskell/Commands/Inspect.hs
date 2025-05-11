module Commands.Inspect where

import Types.State
import Types.Location
import Types.Item
import Types.Inventory
import Types.WorldEntity

import qualified Data.Map as Map

inspect :: String -> State -> IO ()
inspect name state =
    case item of
        Just item | (isInInventory item inv) || isHere -> do
            inspectItem item state
        Just _ -> do
            putStrLn $ "Can't inspect that"
        Nothing -> do
            putStrLn $ "Item or object doesn't exist"
    where                     
        item = Map.lookup name (nameToItem state)                                                  
        inv = inventory state
        currLoc = currentLocation state
        object = Map.lookup name (nameToObject state)
        isHere = case object of
            Just object -> do isEntityInLocation object currLoc
            Nothing -> do False

inspectItem :: Item -> State -> IO ()
inspectItem item state = do
    print(itemDescription item)

