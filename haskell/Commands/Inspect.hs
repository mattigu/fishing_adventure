module Commands.Inspect where

import Types.State
import Types.Location
import Types.Item
import Types.Inventory
import Types.WorldEntity
import Types.Object

import qualified Data.Map as Map

inspect :: String -> State -> IO ()
inspect name state
  | Just itm <- Map.lookup name (nameToItem state),
    isInInventory itm (inventory state) || isEntityInLocation itm here =
   print(itm)

  | Just obj <- Map.lookup name (nameToObject state),
    isEntityInLocation obj here =
    print(obj)

  | Just per <- Map.lookup name (nameToPerson state),
    isEntityInLocation per here =
    print(per)

  | Map.member name (nameToItem state) || Map.member name (nameToObject state) =
      putStrLn "You can't see that here."

  | otherwise =
      putStrLn "No such item or object exists."
  where
    here = currentLocation state
