import Game.Levels.Implication.L01exact
import Game.Levels.Implication.L02exact2
import Game.Levels.Implication.L03apply
import Game.Levels.Implication.L04succ_inj
import Game.Levels.Implication.L05succ_inj2
import Game.Levels.Implication.L06intro
import Game.Levels.Implication.L07intro2
import Game.Levels.Implication.L08ne
import Game.Levels.Implication.L09zero_ne_succ
import Game.Levels.Implication.L10one_ne_zero
import Game.Levels.Implication.L11two_add_two_ne_five

namespace NNG.Implication
open Lean4Bricks

def world : World where
  id := "implication"
  title := "自然数 · 蕴含世界"
  sourceUrl := some (sourceWorld "Implication")
  prerequisites := #["addition"]
  levels := #[level01, level02, level03, level04, level05, level06, level07, level08, level09, level10, level11]

end NNG.Implication
