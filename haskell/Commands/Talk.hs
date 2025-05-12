module Commands.Talk where

import Types.State
import Types.Location
import Types.Person
import Types.WorldEntity
import Types.Fact
import Types.Color
import Utils.PrintUtils

import qualified Data.Map as Map

talk :: String -> State -> IO State
talk name state =
    case person of
        Just person | isEntityInLocation person currLoc -> do
            -- putStrLn $ "Talking to " ++ name
            talkWith name state
            return state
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
