import Game.Worlds.Tutorial
import Game.Worlds.Addition
import Game.Worlds.Multiplication
import Game.Worlds.Power
import Game.Worlds.Implication
import Game.Worlds.AdvAddition
import Game.Worlds.LessOrEqual
import Game.Worlds.AdvMultiplication
import Game.Worlds.Algorithm
import Game.Worlds.Workshop
import Game.Library
import Game.Readings

namespace NNG
open Lean4Bricks

def game : Course where
  id := "nng"
  title := "Natural Number Game"
  language := "zh"
  sourceUrl := some "https://adam.math.hhu.de/api/data/leanprover-community/nng4/game"
  library := some NNG.library
  worlds := (#[
    Tutorial.world, Addition.world, Multiplication.world, Power.world,
    Implication.world, AdvAddition.world, LessOrEqual.world, AdvMultiplication.world, Algorithm.world
  ].map assignWorldReadings).push Workshop.world

end NNG
