module Commands.Look where

import Types.State
import Utils.PossiblePaths
import Utils.ListEntitys

look :: State -> IO ()
look state = do
    print(currentLocation state)
    putStrLn("")
    possiblePaths state
    putStrLn("")
    putStrLn("You see here:")
    listEntitys(currentLocation state)


