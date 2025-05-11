module Types.Location where
-- DON'T COPY OVER NEW ROOM DESCRIPTIONS AS I MIGHT CHANGE THE FORMATTING LATER
import Types.Item
import Types.Object
import Types.Person

import qualified Data.Map as Map
import qualified Data.Set as Set

data Location = Location {
    locName :: String,
    locDescription :: String,
    paths :: Map.Map String Location,
    items :: Set.Set Item,
    objects :: Set.Set Object,
    persons :: Set.Set Person
    -- npcs :: Set.Set NPC
}
-- Makes it possible to print(targetLocation) to get description
instance Show Location where
    show loc = locDescription loc

deleteItemFromLocation :: Item -> Location -> Location
deleteItemFromLocation item location =
    location {items = Set.delete item (items location)}


-- Descriptions should be changed to [String] which uses print lines to avoid using \n\
-- They could also be a separate type to help with coloring

home :: Location
home = Location {
    locName = "Home",
    paths =
        Map.fromList
            [
                ("n", lake)
            ],
    items = Set.fromList [fishing_rod],
    objects = Set.fromList [],
    persons = Set.fromList [cat],
    locDescription = "Your cosy home. It''s warm inside, you wish you could stay here longer, \n\
    \but you need to get going soon. Outside you see the sun rising over the lake."
}

lake :: Location
lake = Location {
    locName = "Lake",
    paths =
        Map.fromList
            [
                ("s", home)
            ],
    items = Set.fromList [],
    objects = Set.fromList [water],
    persons = Set.fromList [],
    locDescription = "The lake is peaceful at this hour.The water is crystal clear. \n\
    \You hear a faint sound of the waves crashing and birds chirping."
}


cell :: Location
cell = Location {
    locName = "Cell",
    paths =
        Map.fromList
            [],
    items = Set.fromList [],
    objects = Set.fromList [],
    persons = Set.fromList [],
    locDescription = "A damp underwater cell. You hear muffled echoes filling the silence. \n\
    \Behind the bars stands, or rather swims, a guard."
}

prison_corridor :: Location
prison_corridor = Location {
    locName = "Prison corridor",
    paths =
        Map.fromList
            [
                ("n", abandoned_cell),
                ("s", cell),
                ("w", staircase)
            ],
    items = Set.fromList [],
    objects = Set.fromList [],
    persons = Set.fromList [],
    locDescription = "The guard is firmly stuck in the narrow corridor.\n\
    \There is a cell north and a door to your west."
}

abandoned_cell :: Location
abandoned_cell = Location {
    locName = "Abandoned cell",
    paths =
        Map.fromList
            [
                ("s", prison_corridor)
            ],
    items = Set.fromList [],
    objects = Set.fromList [],
    persons = Set.fromList [],
    locDescription = "The door to this cell are demolished as if something big crashed into them. \n\
    \It explains why it''s out of use and open. There is a human skeleton near the wall. \n\
    \Something''s sticking out of it''s stomach."
}

staircase :: Location
staircase = Location {
    locName = "Staircase",
    paths =
        Map.fromList
            [
                ("e", prison_corridor),
                ("u", hall)
            ],
    items = Set.fromList [],
    objects = Set.fromList [],
    persons = Set.fromList [],
    locDescription = "A staircase. It continues further up than you can see."
}

hall :: Location
hall = Location {
    locName = "Hall",
    paths =
        Map.fromList
            [
                ("d", staircase),
                ("e", kitchen)
            ],
    items = Set.fromList [],
    objects = Set.fromList [],
    persons = Set.fromList [],
    locDescription = "A grand hall. You stand on a red carpet in a luxurious, brightly lit room. \n\
    \The walls are filled with multiple pictures of who you assume to be previous kings. \n\
    \On your west there is a massive golden door decorated with beautiful patterns. \n\

    \Opposite it is a regular door."
}

kitchen :: Location
kitchen = Location {
    locName = "Kitchen",
    paths =
        Map.fromList
            [
                ("w", hall),
                ("n", streets)
            ],
    items = Set.fromList [],
    objects = Set.fromList [],
    persons = Set.fromList [],
    locDescription = "An empty kitchen filled with various bugs, worms and other yummy fish food."
}

streets :: Location
streets = Location {
    locName = "Streets",
    paths =
        Map.fromList
            [
            ],
    items = Set.fromList [],
    objects = Set.fromList [],
    persons = Set.fromList [],
    locDescription = "streets"
}
