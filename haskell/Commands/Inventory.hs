module Commands.Inventory where

import Types.State
import Types.Inventory

showInventory :: State -> IO ()
showInventory state = do
    print(inventory state)