module Types.State where

import Types.Inventory
import Types.Item
import Types.Location
import Types.Object
import Types.Person
import Types.Fact
import Debug.Trace (trace)

import qualified Data.Map as Map
import qualified Data.Set as Set

data State = State {
    currentLocation :: Location,
    inventory :: Inventory,
    nameToLocation :: Map.Map String Location,
    nameToItem :: Map.Map String Item,
    nameToObject :: Map.Map String Object,
    nameToPerson :: Map.Map String Person,
    facts :: Facts
}

initState :: IO State
initState = do
    let startLocation = home

    -- Lists for automatic Map generation
    let locations = [home, lake, cell, prison_corridor, abandoned_cell, staircase, hall, kitchen, streets, market, fish_food_shop, mechanic_shop,jewelry_shop, junkyard, outskirts, elevator, elevator_room, kings_chambers]
    let items = [fishing_rod, cell_key, note, schema, sharktooth_necklace, fish_costume, strawberry_bait, rope, cabinet_key, energySource, lever, cake]
    let objects = [water, door, hole, painting, historical_painting, chest, tables, shelves, toolbox, cabinet, trash_pile, statue, skeleton]
    let persons = [cat, guard, king, shady_dealer, mechanic, fancy_jeweler]

    return State {
        currentLocation = startLocation,
        inventory = Inventory Set.empty,
        facts = Facts Set.empty,
        nameToLocation = Map.fromList $ map (\loc -> (locName loc, loc)) locations,
        nameToItem = Map.fromList $ map (\item -> (itemName item, item)) items,
        nameToObject = Map.fromList $ map (\object -> (objectName object, object)) objects,
        nameToPerson = Map.fromList $ map (\person -> (personName person, person)) persons
    }


-- Updates the nameToLocation map with a location after taking an item
updateLocations :: Location -> State -> State
updateLocations newLocation state =
    state{nameToLocation = newNameToLocation}
    where
        name = locName newLocation
        newNameToLocation = Map.insert (locName newLocation) newLocation (nameToLocation state)

updateItems :: Item -> State -> State
updateItems newItem state =
    state{nameToItem = newNameToItem}
    where
        name = itemName newItem
        newNameToItem = Map.insert name newItem (nameToItem state)

updateObjects :: Object -> State -> State
updateObjects newObject state =
    state{nameToObject = newNameToObject}
    where
        name = objectName newObject
        newNameToObject = Map.insert name newObject (nameToObject state)


