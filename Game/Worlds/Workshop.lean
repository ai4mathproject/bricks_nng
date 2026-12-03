import Game.Levels.Workshop.L01EqualityChain
import Game.Levels.Workshop.L02ImplicationChain
import Game.Levels.Workshop.L03PairOfProofs
import Game.Levels.Workshop.L04CarryAWitness
import Game.Levels.Workshop.L05Conditional

namespace NNG.Workshop
open Lean4Bricks

def world : World where
  id := "workshop"
  title := "自然数 · 证明工坊"
  group := "证明工坊"
  description := "同一命题，尝试从假设出发、从目标倒推，或写出中间的一步。"
  editions := [("en", {
    title := "Proof workshop"
    description := "Build the same proof from the assumptions, from the goal, or through a middle step."})]
  prerequisites := #["implication"]
  levels := #[level01, level02, level03, level04, level05]

end NNG.Workshop
