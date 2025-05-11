module Types.WorldEntity where

import Types.Item
import Types.Location
import Types.Object
import Types.Person

import qualified Data.Set as Set

class WorldEntity a where
    isEntityInLocation :: a -> Location -> Bool
    name :: a -> String
-- Should also add delete/updates to sets here.

instance WorldEntity Item where
    isEntityInLocation item loc =
        Set.member item (items loc)
    name item =
        itemName item

instance WorldEntity Object where
    isEntityInLocation object loc =
        Set.member object (objects loc)
    name object =
        objectName object

instance WorldEntity Person where
    isEntityInLocation person loc =
        Set.member person (persons loc)
    name person =
        personName person

