module Types.Fact where

import qualified Data.Set as Set
import qualified Data.Coerce as Coerce

data Fact = WentFishing | WearingCostume | CellUnlocked | GotNecklace | CabinetUnlocked deriving (Eq, Ord)

newtype Facts = Facts (Set.Set Fact)

addFact :: Fact -> Facts -> Facts
addFact = Coerce.coerce Set.insert

isFactTrue :: Fact -> Facts -> Bool
isFactTrue = Coerce.coerce Set.member