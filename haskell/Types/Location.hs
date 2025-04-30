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
    locDescription = "Your cosy home. It''s warm inside, you wish you could stay here longer, \n\
    \but you need to get going soon. Outside you see the sun rising over the lake."
}

lake :: Location
lake = Location {
    locName = "lake",
    paths =
        Map.fromList
            [
                ("s", home)
            ],
    locDescription = "The lake is peaceful at this hour.The water is crystal clear. \n\
    \You hear a faint sound of the waves crashing and birds chirping."
}


cell :: Location
cell = Location {
    locName = "cell",
    paths =
        Map.fromList
            [],
    locDescription = "A damp underwater cell. You hear muffled echoes filling the silence. \n\
    \Behind the bars stands, or rather swims, a guard."
}

prison_corridor :: Location
prison_corridor = Location {
    locName = "prison_corridor",
    paths =
        Map.fromList
            [
                ("n", abandoned_cell),
                ("s", cell),
                ("w", staircase)
            ],
    locDescription = "The guard is firmly stuck in the narrow corridor.\n\
    \There is a cell north and a door to your west."
}

abandoned_cell :: Location
abandoned_cell = Location {
    locName = "abandoned_cell",
    paths =
        Map.fromList
            [
                ("s", prison_corridor)
            ],
    locDescription = "The door to this cell are demolished as if something big crashed into them. \n\
    \It explains why it''s out of use and open. There is a human skeleton near the wall. \n\
    \Something''s sticking out of it''s stomach."
}

staircase :: Location
staircase = Location {
    locName = "staircase",
    paths =
        Map.fromList
            [
                ("e", prison_corridor),
                ("u", hall)
            ],
    locDescription = "A staircase. It continues further up than you can see."
}

hall :: Location
hall = Location {
    locName = "hall",
    paths =
        Map.fromList
            [
                ("d", staircase),
                ("e", kitchen)
            ],
    locDescription = "A grand hall. You stand on a red carpet in a luxurious, brightly lit room. \n\
    \The walls are filled with multiple pictures of who you assume to be previous kings. \n\
    \On your west there is a massive golden door decorated with beautiful patterns. \n\

    \Opposite it is a regular door."
}

kitchen :: Location
kitchen = Location {
    locName = "kitchen",
    paths =
        Map.fromList
            [
                ("w", hall),
                ("n", streets)
            ],
    locDescription = "An empty kitchen filled with various bugs, worms and other yummy fish food."
}

streets :: Location
streets = Location {
    locName = "streets",
    paths =
        Map.fromList
            [
            ],
    locDescription = "streets"
}
