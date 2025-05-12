module Commands.Move where

import System.Exit (exitSuccess)

import Types.State
import Types.Location
import Types.Inventory
import Commands.Look
import Types.Item
import System.Exit
import qualified Data.Set as Set
import Types.Fact
import Utils.PrintUtils

import qualified Data.Map as Map

go :: String -> State -> IO State
-- go direction state
--     | direction == "n" && locName (currentLocation state) == "outskirts" = do
--       goEnding state
--     | otherwise = case Map.lookup direction (paths $ currentLocation state) of
go direction state = do
    case targetLocation of
        --  First ending condition
        Just targetLocation | not $ isFactTrue WentFishing $ facts state -> do
            putStrLn "Are you sure you want to go fishing today"
            answer <- askYesNo
            case answer of
                "yes" -> do
                    putStrLn ""
                    newState <- go "n" state{ facts = addFact WentFishing $ facts state }
                    return newState
                "no" -> do
                    printLines ["You decide to take a day off and stay home. Nothing unusual happens that day.",
                        "THE END - Lazy ending"]
                    exitSuccess
        Just targetLocation | direction == "n" && locName (currentLocation state) == locName outskirts -> do
            newState <- goEnding state
            return newState

        -- Normal use case
        Just targetLocation -> do
            return state {currentLocation = targetLocation}
        _ -> do
            putStrLn "Can''t go that way"
            return state

    where
        startLocation = currentLocation state
        targetLocationName = case Map.lookup direction (paths startLocation) of
            Just name -> name
            _ -> ""
        targetLocation = Map.lookup targetLocationName (nameToLocation state)

goEnding :: State -> IO State
goEnding state
  | hasAllParts =
      if hasSharktooth
        then do
          mapM_ putStrLn elevatorEnding
          exitSuccess
        else do
          mapM_ putStrLn caughtByGuard
          return state { currentLocation = kings_chambers }
  | otherwise = do
      return state { currentLocation = elevator_room }
  where
    inv = inventory state
    hasAllParts = all (`isInInventory` inv) [energySource, lever, rope]
    hasSharktooth = sharktooth_necklace `isInInventory` inv


elevatorEnding :: [String]
elevatorEnding =
  [ "Having found all three missing parts of the elevator, you're finally getting ready to get out of this place."
  , "Getting closer you notice the dimly lit lights in the elevator room, and a guard rapidly approaching you."
  , "'OI, WHAT ARE YOU DOING HERE? THIS PLACE IS OFF LIMITS, WE'VE GOT A PRISONER TRYING TO ESCAPE!'"
  , ""
  , "You're startled by the unexpected encounter, but quickly you remember the sharktooth necklace you found back at the prison."
  , "Upon showing it to the guard, you can see that he's clearly impressed."
  , "'Wow it really is an honor sir, we don't have many warriors around anymore, you can go right through!'"
  , "Evading a close call, you go past the guard, standing before the elevator you take out all the parts you've collected and get to repairing."
  , "Assembling the ancient elevator was no easy feat, but after some work, you've managed to finish it."
  , "You step into the elevator and start moving, you see the entirety of the underwater city pass you by."
  , "Finally you get to the surface, you're no longer in the accursed water."
  , "You decide to go back to your home, you're exhausted, but you know one thing for sure:"
  , "You will not be going fishing for a good while."
  , "THE END - Elevator ending"
  ]

caughtByGuard :: [String]
caughtByGuard =
  [ "You start trembling, why was this guard here? Why now of all times?"
  , "The guard is staring holes through you and finally yells out:"
  , "'WAIT A MINUTE, YOU'RE NOT A FISH ARE YOU! YOU'RE COMING WITH ME TO THE KING!'"
  , "Hopeless, you get dragged by the guard into the king's chambers. You think to yourself, 'Is it finally the end?'"
  ]
