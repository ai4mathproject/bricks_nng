import Game.Levels.Algorithm.L01add_left_comm

namespace NNG.Algorithm
open Lean4Bricks
open scoped NNG.CourseSyntax

def level02 : Level where
  id := "algorithm-2"
  title := "手动整理加数的顺序"
  sourceUrl := some (sourceLevel "Algorithm" "L02add_algo1")
  upstreamFile := some "L02add_algo1"
  prelude := Env.join [
    level01.prelude,
    Env.theoremFrom level01 "add_left_comm"
  ]
  challenge := challenge% (a b c d : ℕ) : a + b + (c + d) = a + c + d + b := by
    repeat rw [add_assoc]
    rw [add_left_comm b c]
    rw [add_comm b d]
    rfl
  context := #["a b c d : ℕ"]
  intro := "比较两边 a、b、c、d 的次序。怎样用结合律和交换律把 b 移到最后？"
  studyQuestion := [
    ("zh", "把括号统一放到右边后，哪个加数还需要移动位置？"),
    ("en", "If all sums are associated to the right, which summands still need to change order?")
  ]
  blocks := #[
    Bricks.reflexivity,
    {id := "repeat rw-arg", label := "反复改写", code := "repeat rw {arg}", args := some #[choice "[add_assoc]"]},
    Bricks.rewriteAt #[
      choice "[add_left_comm b c]",
      choice "[add_comm b d]",
      choice "[add_assoc]",
      choice "[add_comm]"
    ]
  ]
  hints := #[
    help "stage" "可以先反复使用 add_assoc，再看 add_left_comm 能交换哪一对加数。",
    help "toolbox" "可以先试试 repeat rw [add_assoc]。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "先统一括号的位置，再交换相邻的加数，就能把两边整理成同一个和。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.Algorithm
