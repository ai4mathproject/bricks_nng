import Game.Levels.Power.L01zero_pow_zero
import Game.Levels.Power.L02zero_pow_succ
import Game.Levels.Power.L03pow_one
import Game.Levels.Power.L04one_pow
import Game.Levels.Power.L05pow_two
import Game.Levels.Power.L06pow_add
import Game.Levels.Power.L07mul_pow
import Game.Levels.Power.L08pow_pow
import Game.Levels.Power.L09add_sq
import Game.Levels.Power.L10FLT

namespace NNG.Power
open Lean4Bricks

def world : World where
  id := "power"
  title := "自然数 · 幂世界"
  sourceUrl := some (sourceWorld "Power")
  prerequisites := #["multiplication"]
  levels := #[level01, level02, level03, level04, level05, level06, level07, level08, level09, level10]

end NNG.Power
