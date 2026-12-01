import Game.Levels.AdvAddition.L01add_right_cancel
import Game.Levels.AdvAddition.L02add_left_cancel
import Game.Levels.AdvAddition.L03add_left_eq_self
import Game.Levels.AdvAddition.L04add_right_eq_self
import Game.Levels.AdvAddition.L05add_right_eq_zero
import Game.Levels.AdvAddition.L06add_left_eq_zero

namespace NNG.AdvAddition
open Lean4Bricks

def world : World where
  id := "advaddition"
  title := "自然数 · 高级加法世界"
  sourceUrl := some (sourceWorld "AdvAddition")
  prerequisites := #["algorithm"]
  levels := #[level01, level02, level03, level04, level05, level06]

end NNG.AdvAddition
