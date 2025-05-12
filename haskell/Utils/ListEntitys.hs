module Utils.ListEntitys where

import Types.Location
import Types.Item
import Types.Object
import Types.WorldEntity
import Types.Color
import Types.State

import qualified Data.Set as Set
import qualified Data.Map as Map

listEntitys:: Location -> State -> IO ()
listEntitys location state = do
    let names = objList
    let names2 = itemList
    let names3 = personList
    let coloredNames1 = map (colorText Yellow) names
    let coloredNames2 = map (colorText Green) names2
    let coloredNames3 = map (colorText Cyan) names3
    let coloredNames = coloredNames1 ++ coloredNames2 ++ coloredNames3
    mapM_ putStrLn coloredNames
    where
        objList = Set.toList $ objects location
        itemList = Set.toList $ Set.filter filterFun $ items location
        personList = Set.toList $ persons location
        filterFun = \x -> case Map.lookup x $ nameToItem state of
            Just item ->
                isVisible item
            _ -> False

