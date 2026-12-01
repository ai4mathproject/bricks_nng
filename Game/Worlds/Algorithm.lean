import Game.Levels.Algorithm.L01add_left_comm
import Game.Levels.Algorithm.L02add_algo1
import Game.Levels.Algorithm.L03add_algo2
import Game.Levels.Algorithm.L04add_algo3
import Game.Levels.Algorithm.L05pred
import Game.Levels.Algorithm.L06is_zero
import Game.Levels.Algorithm.L07succ_ne_succ
import Game.Levels.Algorithm.L08decide
import Game.Levels.Algorithm.L09decide2

namespace NNG.Algorithm
open Lean4Bricks

def world : World where
  id := "algorithm"
  title := "自然数 · 算法世界"
  sourceUrl := some (sourceWorld "Algorithm")
  prerequisites := #["implication"]
  levels := #[level01, level02, level03, level04, level05, level06, level07, level08, level09]

end NNG.Algorithm
