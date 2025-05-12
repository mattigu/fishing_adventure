module Types.Inventory where

import Types.Item
import Types.Color

import qualified Data.Set as Set
import qualified Data.Coerce as Coerce


newtype Inventory = Inventory (Set.Set Item)

instance Show Inventory where
    show (Inventory items) = unlines (map (\item -> "- " ++ colorText Green (itemName item)) (Set.toList items))

-- Makes Inventory add/delete methods equivalent to set methods
addItem :: Item -> Inventory -> Inventory
addItem = Coerce.coerce Set.insert

deleteItem :: Item -> Inventory -> Inventory
deleteItem = Coerce.coerce Set.delete

isInInventory :: Item -> Inventory -> Bool
isInInventory = Coerce.coerce Set.member
