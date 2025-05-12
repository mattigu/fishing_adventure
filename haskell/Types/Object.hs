module Types.Object where

import Types.Color

data Object = Object {
    objectName :: String,
    objectDescription :: [String]
} deriving (Eq, Ord)

instance Show Object where
    show obj = unlines $ objectDescription obj

hole :: Object
hole = Object {
    objectName = "hole",
    objectDescription = ["Something is shining deep inside, but you can''t reach it."]
}

water :: Object
water = Object {
    objectName = "water",
    objectDescription = []
}

door :: Object
door = Object {
    objectName = "door",
    objectDescription = ["The door is locked. There is a padlock keeping it in place."]
}

painting :: Object
painting = Object {
    objectName = "painting",
    objectDescription = [
    "A painting covers the wall outside your cell. You can spot some sharks,",
    "but you''d have to get closer to see more details."]
}

historical_painting :: Object
historical_painting = Object {
    objectName = "historical painting",
    objectDescription = [
    "You take a closer look at the painting.",
    "A meticulously crafted painting portraying a battle of various fish against sharks.",
    "The army stands united under the command of the fish prince fighting bravely in the frontlines.",
    "The day marks a new era in fish history.",
    "",
    "The great shark war 1986, Leonardo da Fin-ci."]
}

skeleton :: Object
skeleton = Object {
    objectName = "skeleton",
    objectDescription = [
            "It's a human skeleton.",
            "It seems to be have been laying here for a while.",
            "It has rusty helmet that's stuck to its head.",
            "On closer inspection you see some kind of shema and an old crumpled note stuck in it's stomach"]
}

chest :: Object
chest = Object {
    objectName = "chest",
    objectDescription = [
    "A big metal chest. Inside you find what might be the prisoners'' belongings.",
    "You notice your " ++ colorText Red "fishing rod " ++ "and a " ++ colorText Red "fish costume" ++ ".",
    "Someone here was a creative criminal."]
}

tables :: Object
tables = Object {
    objectName = "tables",
    objectDescription = [
        "The tables are disorganized, with multiple items knocked over. Whoever was here left suddenly."]
}

shelves :: Object
shelves = Object {
    objectName = "shelves",
    objectDescription = [
        "Multiple cooking utensils lie on the shelves. You notice the old spoon you lost at the lake a few years ago."]
}

toolbox :: Object
toolbox = Object {
    objectName = "toolbox",
    objectDescription = [
    "Inside you find multiple knives, hammers, a " ++ colorText Red "rope" ++ " and other tools",
    "There is blood on one of the knives"]
}

cabinet :: Object
cabinet = Object {
    objectName = "cabinet",
    objectDescription = [
        "Fancy cabinet covered in floral pattern. It''s locked, you will need a key to unlock it."
    ]
}

trash_pile :: Object
trash_pile = Object {
    objectName = "trash pile",
    objectDescription = [
        "Really big pile of trash, bigger that you''ve ever seen.",
        "You start to wonder how much of water pollution is really human''s dooing, and how much is caused by its rightful inhabitants"
    ]
}