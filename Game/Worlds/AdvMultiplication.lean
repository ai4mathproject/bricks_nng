import Game.Levels.AdvMultiplication.L01mul_le_mul_right
import Game.Levels.AdvMultiplication.L02mul_left_ne_zero
import Game.Levels.AdvMultiplication.L03eq_succ_of_ne_zero
import Game.Levels.AdvMultiplication.L04one_le_of_ne_zero
import Game.Levels.AdvMultiplication.L05le_mul_right
import Game.Levels.AdvMultiplication.L06mul_right_eq_one
import Game.Levels.AdvMultiplication.L07mul_ne_zero
import Game.Levels.AdvMultiplication.L08mul_eq_zero
import Game.Levels.AdvMultiplication.L09mul_left_cancel
import Game.Levels.AdvMultiplication.L10mul_right_eq_self

namespace NNG.AdvMultiplication
open Lean4Bricks

def world : World where
  id := "advanced-multiplication"
  title := "自然数 · 乘法进阶"
  sourceUrl := some (sourceWorld "AdvMultiplication")
  prerequisites := #["less-or-equal", "multiplication"]
  levels := #[level01, level02, level03, level04, level05, level06, level07, level08, level09, level10]

end NNG.AdvMultiplication
