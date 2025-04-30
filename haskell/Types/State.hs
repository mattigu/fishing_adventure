module Types.State where

import Types.Location

import qualified Data.Map as Map

data State = State {
    currentLocation :: Location
    -- [Item] or separate inventory type
}

initState :: IO State
initState = do
    let startLocation = home

    return State {
        currentLocation = startLocation
    }
