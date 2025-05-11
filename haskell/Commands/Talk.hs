module Commands.Talk where

import Types.State
import Types.Location
import Types.Person
import Types.WorldEntity
import Utils.Quiz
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

talkWith "king" state = do
    mapM_ putStrLn kingdialogue
    quiz

    return state

kingdialogue :: [String]
kingdialogue =
  [ "Ah so you''re the rumored human criminal I''ve heard about, not only have you killed thousands of ours, but now you''re trying to escape as well?",
    "HA, well it''s time to stop your little charade!",
    "You start pleading to the king that you had no idea that fish were sentient,  had families and communities.",
    "My eyes have been opened! I''ve learned so much since coming here! I would never kill fish again!",
    "'Oh?'-the King grunts 'Let''s put that to the test then, I''ll ask you three questions, miss even one, and you won''t like what happens next!'",
    "You have just been given a once in a lifetime chance, don''t mess it up."
  ]