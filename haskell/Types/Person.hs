module Types.Person where

data Person = Person {
    personName :: String,
    personDescription :: [String]
} deriving (Eq, Ord)


instance Show Person where
    show person = unlines $ personDescription person

cat :: Person
cat = Person {
    personName = "cat",
    personDescription = ["It''s an orange cat. It may be a dummy but you still love it."]
}

guard :: Person
guard = Person {
    personName = "guard",
    personDescription = [
    "It seems to be a pufferfish warrior. You wonder how large he gets when fighting.",
    "A key hangs on his fin. He seems very anxious, maybe you could say something to distract him."]
}

king :: Person
king = Person {
    personName = "king",
    personDescription = ["king"]
}

shady_dealer :: Person
shady_dealer = Person {
    personName = "shady dealer",
    personDescription = [
    "Looking at this fish gives you feeling of uneasiness.",
    "She has wide uncanny smile and smears of what seems to be cake on her face.",
    "You begin to wonder if the food is fish''s or from fish."]
}

mechanic :: Person
mechanic = Person {
    personName = "mechanic",
    personDescription = [
                    "Really strong fish.",
                    "As you look closer you notice his muscles moving under his skin with every subtle move.",
                    "He has tools sticking out of his belt."]
}

fancy_jeweler :: Person
fancy_jeweler = Person {
    personName = "fancy jeweler",
    personDescription = [
                    "Very shiny fish.",
                    "He constantly eyes you up and down as if you''re here to steal his goods.",
                    "He looks very pretentious with some gold scales implants and ton of jewelery on himself."]
}