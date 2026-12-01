import Game.Levels.LessOrEqual.L01le_refl
import Game.Levels.LessOrEqual.L02zero_le
import Game.Levels.LessOrEqual.L03le_succ_self
import Game.Levels.LessOrEqual.L04le_trans
import Game.Levels.LessOrEqual.L05le_zero
import Game.Levels.LessOrEqual.L06le_antisymm
import Game.Levels.LessOrEqual.L07or_symm
import Game.Levels.LessOrEqual.L08le_total
import Game.Levels.LessOrEqual.L09le_of_succ_le_succ
import Game.Levels.LessOrEqual.L10le_one
import Game.Levels.LessOrEqual.L11le_two

namespace NNG.LessOrEqual
open Lean4Bricks

def world : World where
  id := "less-or-equal"
  title := "自然数 · 不等式世界"
  sourceUrl := some (sourceWorld "LessOrEqual")
  prerequisites := #["advaddition"]
  levels := #[level01, level02, level03, level04, level05, level06, level07, level08, level09, level10, level11]

end NNG.LessOrEqual
