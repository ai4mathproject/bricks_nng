import Game.Levels.Multiplication.L01mul_one
import Game.Levels.Multiplication.L02zero_mul
import Game.Levels.Multiplication.L03succ_mul
import Game.Levels.Multiplication.L04mul_comm
import Game.Levels.Multiplication.L05one_mul
import Game.Levels.Multiplication.L06two_mul
import Game.Levels.Multiplication.L07mul_add
import Game.Levels.Multiplication.L08add_mul
import Game.Levels.Multiplication.L09mul_assoc

namespace NNG.Multiplication
open Lean4Bricks

def world : World where
  id := "multiplication"
  title := "自然数 · 乘法世界"
  sourceUrl := some (sourceWorld "Multiplication")
  prerequisites := #["addition"]
  levels := #[level01, level02, level03, level04, level05, level06, level07, level08, level09]

end NNG.Multiplication
