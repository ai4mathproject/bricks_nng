import Game.Levels.Algorithm.L01add_left_comm

namespace NNG.Algorithm
open Lean4Bricks
open scoped NNG.CourseSyntax

def level03 : Level where
  id := "algorithm-3"
  title := "让 Lean 整理八个加数"
  sourceUrl := some (sourceLevel "Algorithm" "L03add_algo2")
  upstreamFile := some "L03add_algo2"
  prelude := Env.join [
    level01.prelude,
    Env.theoremFrom level01 "add_left_comm",
    Env.simpAssociativity
  ]
  challenge := challenge% (a b c d e f g h : ℕ) : (d + f) + (h + (a + c)) + (g + e + b) = a + b + c + d + e + f + g + h := by
    simp [add_left_comm, add_comm]
  context := #["a b c d e f g h : ℕ"]
  intro := "两边使用的是同样的八个加数，顺序和括号却不一样。这次让 Lean 按给定的规则把它们整理成同一种写法。"
  studyQuestion := [
    ("zh", "逐一对照两边的八个加数。要让两边写得一样，需要改变什么？"),
    ("en", "Compare the summands on both sides. Which of their order, grouping and values actually differ?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.simplify #[choice "[add_left_comm, add_comm]"],
    {id := "simp", label := "化简", code := "simp"},
    Bricks.rewriteAt #[choice "[add_assoc]"]
  ]
  hints := #[
    help "stage" "add_assoc 已经是化简规则。还需要哪些交换规则，才能让相同的加数排到相同的位置？",
    help "toolbox" "可以先试试 simp [add_left_comm, add_comm]。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "给 simp 提供合适的结合律和交换律，就能自动整理这个八项和。"
  tacticExamples := #[
    tacticStep "simp [add_left_comm, add_comm]" #[]
      "交换与左交换配合已登记的结合律，化简器把两边的加数排成相同的顺序。"
      "Commutativity, left commutativity, and the registered associativity rule put the addends on both sides in the same order."
  ]
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.Algorithm
