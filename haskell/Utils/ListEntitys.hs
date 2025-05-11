module Utils.ListEntitys where

import Types.Location
import Types.Item
import Types.Object
import Types.WorldEntity
import Types.Color

import qualified Data.Set as Set

listEntitys:: Location -> IO ()
listEntitys location = do
    let names = map entityName objList ++ map entityName itemList ++ map entityName personList
    let coloredNames = map (colorText Blue) names
    mapM_ putStrLn coloredNames
    where
        objList = Set.toList $ objects location
        itemList = Set.toList $ Set.filter isVisible $ items location
        personList = Set.toList $ persons location

