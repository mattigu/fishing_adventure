module Types.State where

import Types.Location
import Types.Item

import qualified Data.Map as Map

data State = State {
    currentLocation :: Location,
    -- [Item] or separate inventory type
    nameToLocation :: Map.Map String Location,
    nameToItem :: Map.Map String Item
}

initState :: IO State
initState = do
    let startLocation = home

    -- Lists for automatic Map generation
    let locations = [home, lake, cell, prison_corridor, abandoned_cell, staircase, hall, kitchen, streets]
    let items = [fishing_rod]

    return State {
        currentLocation = startLocation,
        nameToLocation = Map.fromList $ map (\loc -> (locName loc, loc)) locations,
        nameToItem = Map.fromList $ map (\item -> (itemName item, item)) items
    }
