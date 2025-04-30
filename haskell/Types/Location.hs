module Types.Location where

import Types.Item

import qualified Data.Map as Map

data Location = Location {
    locName :: String,
    locDescription :: String,
    paths :: Map.Map String Location,
    items :: [Item]
    -- npcs :: [Person]
}
-- Makes it possible to print(targetLocation) to get description
instance Show Location where
    show loc = locDescription loc


home :: Location
home = Location {
    locName = "home",
    paths =
        Map.fromList
            [
                ("n", lake)
            ],
    locDescription = "Home"
}

lake :: Location
lake = Location {
    locName = "lake",
    paths =
        Map.fromList
            [
                ("s", home)
            ],
    locDescription = "Lake"
}