module Types.Location where

import Types.Item
import Types.Object
import Types.Person
import Types.Color
import Utils.PrintUtils

import qualified Data.Map as Map
import qualified Data.Set as Set

data Location = Location {
    locName :: String,
    locDescription :: [String],
    paths :: Map.Map String String,
    items :: Set.Set String,
    objects :: Set.Set String,
    persons :: Set.Set String
}
-- Makes it possible to print(targetLocation) to get description
instance Show Location where
    show loc = unlines $ locDescription loc

deleteItemFromLocation :: String -> Location -> Location
deleteItemFromLocation item location =
    location {items = Set.delete item (items location)}

addPath:: (String, String) -> Location -> Location
addPath (direction, destination) location =
    location{
        paths = Map.insert direction destination $ paths location
    }

home :: Location
home = Location {
    locName = "Home",
    paths =
        Map.fromList
            [
                ("n", locName lake)
            ],
    items = Set.fromList $ map itemName[fishing_rod],
    objects = Set.fromList $ map objectName [],
    persons = Set.fromList $ map personName [cat],
    locDescription = [
    "Your cosy home. It''s warm inside, you wish you could stay here longer",
    "but you need to get going soon. Outside you see the sun rising over the lake."]
}

lake :: Location
lake = Location {
    locName = "Lake",
    paths =
        Map.fromList
            [
                ("s",locName home)
            ],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [water],
    persons = Set.fromList $ map personName [],
    locDescription = [
    "The lake is peaceful at this hour. The water is crystal clear.",
    "You hear a faint sound of the waves crashing and birds chirping."]
}

cell :: Location
cell = Location {
    locName = "Cell",
    paths =
        Map.fromList
            [],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [door, painting],
    persons = Set.fromList $ map personName [guard],
    locDescription = [
    "A damp underwater cell. You hear muffled echoes filling the silence.",
    "Behind the bars stands, or rather swims, a guard."]
}

prison_corridor :: Location
prison_corridor = Location {
    locName = "Prison corridor",
    paths =
        Map.fromList
            [
                ("n", locName abandoned_cell),
                ("s", locName cell),
                ("w", locName staircase)
            ],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [historical_painting],
    persons = Set.fromList $ map personName [guard],
    locDescription = [
    "The guard is firmly stuck in the narrow corridor.",
    "There is a cell north and a door to your west."]
}

abandoned_cell :: Location
abandoned_cell = Location {
    locName = "Abandoned cell",
    paths =
        Map.fromList
            [
                ("s", locName prison_corridor)
            ],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [hole],
    persons = Set.fromList $ map personName [],
    locDescription = [
    "The door to this cell are demolished as if something big crashed into them.",
    "It explains why it''s out of use and open. There is a human skeleton near the wall.",
    "Something''s sticking out of it''s stomach."]
}

staircase :: Location
staircase = Location {
    locName = "Staircase",
    paths =
        Map.fromList
            [
                ("e", locName prison_corridor),
                ("u", locName hall)
            ],
    items = Set.fromList $ map itemName [fish_costume],
    objects = Set.fromList $ map objectName [chest],
    persons = Set.fromList $ map personName [],
    locDescription = [
        "A staircase. It continues further up than you can see."]
}

hall :: Location
hall = Location {
    locName = "Hall",
    paths =
        Map.fromList
            [
                ("d", locName staircase),
                ("e", locName kitchen)
            ],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [],
    persons = Set.fromList $ map personName [],
    locDescription = [
    "A grand hall. You stand on a red carpet in a luxurious, brightly lit room.",
    "The walls are filled with multiple pictures of who you assume to be previous kings.",
    "On your west there is a massive golden door decorated with beautiful patterns.",
    "",
    "Opposite it is a regular door."]
}

kitchen :: Location
kitchen = Location {
    locName = "Kitchen",
    paths =
        Map.fromList
            [
                ("w", locName hall),
                ("n", locName streets)
            ],
    items = Set.fromList $ map itemName [rope],
    objects = Set.fromList $ map objectName [shelves, toolbox, tables],
    persons = Set.fromList $ map personName [],
    locDescription = [
        "An empty kitchen filled with various bugs, worms and other yummy fish food."]
}

fish_food_shop :: Location
fish_food_shop = Location {
    locName = "Fish food shop",
    paths =
        Map.fromList
            [
                ("e", locName market)
            ],
    -- items = Set.fromList [cake],
    -- objects = Set.fromList [],
    -- persons = Set.fromList [shady_dealer],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [],
    persons = Set.fromList $ map personName [],
    locDescription = ["Shop filled with variety of nostalgic smells and sights. They remind you of your home.",
    "Apart from regular fish food you can see jars filled with bigos and pierogies, alongside all sorts of sweets froms your homeland.",
    "You didn''t know fish liked bigos. The taste of it truly unites everyone regardless of species."
    ]
}
streets :: Location
streets = Location {
    locName = "Streets",
    paths =
        Map.fromList
            [
                ("s", locName kitchen),
                ("w", locName junkyard),
                ("n", locName market),
                ("e", locName outskirts)
            ],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [],
    persons = Set.fromList $ map personName [],
    locDescription = ["Normal fishy street. There''s a giant statue at the center."]
}

market :: Location
market = Location {
    locName = "Market",
    paths =
        Map.fromList
            [
                ("s", locName streets),
                ("n", locName mechanic_shop),
                ("w", locName fish_food_shop),
                ("e", locName jewelry_shop)
            ],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [],
    persons = Set.fromList $ map personName [],
    locDescription = ["There are many merchant''s booths filled with a variety of things that you''ve never seen before.",
    "You see a mechanic vendor at the end of an alley, he might have what you''ve been looking for.",
    "Along the road you see fancy jewelery shop and a supermarket with signboard that says fish food"
    ]
}

mechanic_shop :: Location
mechanic_shop = Location {
    locName = "Mechanic shop",
    paths =
        Map.fromList
            [
                ("s", locName market)
            ],
    -- items = Set.fromList [energySource],
    -- objects = Set.fromList [],
    -- persons = Set.fromList [mechanic],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [],
    persons = Set.fromList $ map personName [],
    locDescription = ["It''s a tiny shop filled with gears, tools and heavy machinery.",
    "You can see a variety of batteries on the top shelf behind the seller."
    ]
}

jewelry_shop :: Location
jewelry_shop = Location {
    locName = "Jewelry shop",
    paths =
        Map.fromList
            [
                ("w", locName market)
            ],
    -- items = Set.fromList [],
    -- objects = Set.fromList [],
    -- persons = Set.fromList [fancy_jeweler],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [],
    persons = Set.fromList $ map personName [],
    locDescription = ["As soon as you walk in you are blinded by an enormous amount of shiny gems.",
    "In the center floats a betta fish of outstanding beauty."
    ]
}

junkyard :: Location
junkyard = Location {
    locName = "Junkyard",
    paths =
        Map.fromList
            [
                ("e", locName streets)
            ],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [],
    persons = Set.fromList $ map personName [],
    locDescription = ["What a ginormous \ESC[36m\ESC[1m pile of rubbish \ESC[0m. You can see something shiny on the very far tip of this mountain."]
}

elevator :: Location
elevator = Location {
    locName = "Elevator",
    paths =
        Map.fromList
            [
                ("s", locName elevator_room)
            ],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [],
    persons = Set.fromList $ map personName [],
    locDescription = [
    "You come closer to check out the out of place elevator, it has seen better days, that''s for sure.",
    "You find mulitple parts missing, it seems hopeless that this old piece of junk could ever work again, and where would it even lead?",
    "Then it strikes you, sneaking about through the kingdom gained you some precious information.",
    "You recognize the elevator as ancient means of transportation that leads to the surface!",
    "Upon closer examination you notice that mainly the energy source, the lever and the rope are missing.",
    "Maybe there actually is a way to fix this thing?"]
}

elevator_room :: Location
elevator_room = Location {
    locName = "Elevator room",
    paths =
        Map.fromList
            [
                ("s", locName outskirts),
                ("n", locName elevator)

            ],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [],
    persons = Set.fromList $ map personName [],
    locDescription = [
    "You find yourself in an old, desolated room, seemingly lost to time. You look around, but see nothing but trinkets and antiques.",
    "You''re ready to turn back, but something catches your eye ... an elevator?"
]
}

outskirts ::Location
outskirts = Location {
    locName = "outskirts",
    paths =
        Map.fromList
            [
                ("n", locName elevator_room),
                ("w", locName streets)

            ],
    -- items = Set.fromList [energySource, lever, rope, sharktooth_necklace],
    -- objects = Set.fromList [],
    -- persons = Set.fromList [],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [],
    persons = Set.fromList $ map personName [],
    locDescription = [
    "After straying a bit from the lovely town you reach the silent and barren outskirts. They say a living soul hasn''t walked these roads for years.",
    "In the distance you notice a small cottage that stands out in the middle of the nothingness."
]
}


kings_chambers ::Location
kings_chambers = Location {
    locName = "Kings chambers",
    paths =
        Map.fromList
            [

            ],
    -- items = Set.fromList [],
    -- objects = Set.fromList [],
    -- persons = Set.fromList [king],
    items = Set.fromList $ map itemName [],
    objects = Set.fromList $ map objectName [],
    persons = Set.fromList $ map personName [],
    locDescription = [
    "The golden door opens before you, you weren''t sure what to expect, but this certainly wasn''t it.",
    "You are now standing before the King himself and his court.",
    "This lavish chamber with riches beyond your comprehension on full display, will be the place your fate is decided.",
    "You feel a sense of dread as you understand the weight of the situation you''re in.\\n"
]
}
