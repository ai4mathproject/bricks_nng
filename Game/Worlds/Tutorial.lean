import Game.Levels.Tutorial.L01rfl
import Game.Levels.Tutorial.L02rw
import Game.Levels.Tutorial.L03two_eq_ss0
import Game.Levels.Tutorial.L04rw_backwards
import Game.Levels.Tutorial.L05add_zero
import Game.Levels.Tutorial.L06add_zero2
import Game.Levels.Tutorial.L07add_succ
import Game.Levels.Tutorial.L08twoaddtwo

namespace NNG.Tutorial
open Lean4Bricks

def world : World where
  id := "tutorial"
  title := "自然数 · 教程世界"
  sourceUrl := some (sourceWorld "Tutorial")
  prerequisites := #[]
  levels := #[level01, level02, level03, level04, level05, level06, level07, level08]

end NNG.Tutorial
