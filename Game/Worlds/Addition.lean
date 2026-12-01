import Game.Levels.Addition.L01zero_add
import Game.Levels.Addition.L02succ_add
import Game.Levels.Addition.L03add_comm
import Game.Levels.Addition.L04add_assoc
import Game.Levels.Addition.L05add_right_comm

namespace NNG.Addition
open Lean4Bricks

def world : World where
  id := "addition"
  title := "自然数 · 加法世界"
  sourceUrl := some (sourceWorld "Addition")
  prerequisites := #["tutorial"]
  levels := #[level01, level02, level03, level04, level05]

end NNG.Addition
