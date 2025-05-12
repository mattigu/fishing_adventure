module Commands.Talk where

import Types.State
import Types.Location
import Types.Person
import Types.WorldEntity
import Types.Fact
import Types.Color
import Utils.PrintUtils

import Utils.Quiz
import Utils.PrintUtils
import Types.Item
import Types.Inventory
import qualified Data.Map as Map

talk :: String -> State -> IO State
talk name state =
    case person of
        Just person | isEntityInLocation person currLoc -> do
            putStrLn $ ""
            newState <- talkWith name state
            return newState
        Nothing -> do
            putStrLn $ "Person doesn't exist"
            return state
        _ -> do
            putStrLn $ "Can't talk"
            return state
    where
        currLoc = currentLocation state
        person = Map.lookup name (nameToPerson state)

talkWith :: String -> State -> IO State
talkWith "cat" state = do
    putStrLn "'Meooow', it silently meows through sleep. Better not disturb it."
    return state

talkWith "guard" state = do
    case isFactTrue SaidShark $ facts state of
        True -> do
            putStrLn "YOU WILL NOT GET AWAY WITH THIS, HUMAN!!"
            return state
        _ -> do
            printLines ["Don't talk to me. I'm busy keeping watch. These damn ",
                colorText Blue "sharks" ++ " can show up at any moment."]
            return state
talkWith "king" state = do
    mapM_ putStrLn kingdialogue
    quiz

    return state

talkWith "shady dealer" state = do
    let inv = inventory state
    if isInInventory cake inv || isInInventory cabinet_key inv then do
        printLines ["You've got what you wanted now go"]
        return state
    else do
        let text = [
                "Hello my dear, *looks at you as if she'd like to eat you whole* would you like some " ++ colorText Red "cake" ++ "?"]
        printLines text
        answer <- askYesNo

        if answer == "yes" then do
            printLines [
                    "'Yes' you say with a bit shaky voice",
                    "'enjoy your " ++ colorText Red "cake" ++ " >:)' she says"]
            return state{ inventory = addItem cake $ inventory state}
        else do
            if answer == "no" then do
                printLines [
                    "'No' you say with firm voice.",
                    "'Such a shame. You don't know what you're missing out on.' she responds.",
                    "'If you'll ever change your mind you know where to find me' she adds after a little break."]
                return state
            else do
                return state

talkWith "mechanic" state = do
    -- will add no costume not noticed note later
    let inv = inventory state
    if isFactTrue WearingCostume $ facts state then do
        if isInInventory energySource inv then do
            printLines [
                    "nom nom nom"]
            return state
        else do
            printLines [
                    "The energy source you're looking for is ancient.",
                    "Bring me something tasty and I'll see what I can do."]
            if isInInventory strawberry_bait inv then do
                printLines [
                        "/You take out a strawberry bait from your pocket/",
                        "",
                        "How did you get that!? Are you sure about this deal?",
                        "Anyway here is your " ++ colorText Green "energy source" ++ ". It was a pleasure doing business with you."]
                return state{inventory = addItem energySource $ deleteItem strawberry_bait $ inventory state}
            else do
                return state
    else do
        printLines ["Sorry, I don't do business with humans"]
        return state

talkWith "fancy jeweler" state = do
    printLines [
        "You can't afford anything in this shop. Get out. >:("]
    return state

talkWith person state = do
    return state

kingdialogue :: [String]
kingdialogue =
  [ "Ah so you're the rumored human criminal I've heard about, not only have you killed thousands of ours, but now you're trying to escape as well?",
    "HA, well it's time to stop your little charade!",
    "You start pleading to the king that you had no idea that fish were sentient,  had families and communities.",
    "My eyes have been opened! I've learned so much since coming here! I would never kill fish again!",
    "'Oh?'-the King grunts 'Let's put that to the test then, I'll ask you three questions, miss even one, and you won't like what happens next!'",
    "You have just been given a once in a lifetime chance, don't mess it up."
  ]
