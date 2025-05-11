module Types.WorldEntity where

import Types.Item
import Types.Location
import Types.Object
import Types.Person

import qualified Data.Set as Set

class WorldEntity a where
    isEntityInLocation :: a -> Location -> Bool
    entityName :: a -> String
    addToLocation :: a -> Location -> Location
    deleteFromLocation :: a -> Location -> Location

instance WorldEntity Item where
    isEntityInLocation item loc =
        Set.member item (items loc)
    entityName item =
        itemName item
    addToLocation item loc =
        loc{items = Set.insert item $ items loc}
    deleteFromLocation item loc =
        loc{items = Set.delete item $ items loc}

instance WorldEntity Object where
    isEntityInLocation object loc =
        Set.member object (objects loc)
    entityName object =
        objectName object
    addToLocation object loc =
        loc{objects = Set.insert object $ objects loc}
    deleteFromLocation object loc =
        loc{objects = Set.delete object $ objects loc}

instance WorldEntity Person where
    isEntityInLocation person loc =
        Set.member person (persons loc)
    entityName person =
        personName person
    addToLocation person loc =
        loc{persons = Set.insert person $ persons loc}
    deleteFromLocation person loc =
        loc{persons = Set.delete person $ persons loc}

