module Utils.ListEntitys where

import Types.Location
import Types.Item
import Types.Object
import Types.WorldEntity

import qualified Data.Set as Set

listEntitys:: Location -> IO ()
listEntitys location = do
    let names = map name objList ++ map name itemList ++ (map name personList)
    mapM_ putStrLn names
    where
        objList = Set.toList $ objects location
        itemList = Set.toList $ items location
        personList = Set.toList $ persons location

