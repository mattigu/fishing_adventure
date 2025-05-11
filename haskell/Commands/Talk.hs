module Commands.Talk where

import Types.State
import Types.Location
import Types.Person
import Types.WorldEntity

import qualified Data.Map as Map

talk :: String -> State -> IO State
talk name state =
    case person of
        Just person | isEntityInLocation person currLoc -> do
            putStrLn $ "Talking to " ++ name
            talkWith name state
            return state
        Just _ -> do
            putStrLn $ "Can't talk"
            return state
        Nothing -> do
            putStrLn $ "Person doesn't exist"
            return state
    where
        currLoc = currentLocation state
        person = Map.lookup name (nameToPerson state)

talkWith :: String -> State -> IO State
talkWith "cat" state = do
    putStrLn "Hi I am cat i like eggs i mean meow"
    let cat = Map.lookup "cat" (nameToPerson state)
    return state
