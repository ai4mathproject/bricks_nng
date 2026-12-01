import Game.Levels.Addition.L05add_right_comm

namespace NNG.Algorithm
open Lean4Bricks
open scoped NNG.CourseSyntax

def level01 : Level where
  id := "algorithm-1"
  title := "交换前两个加数"
  sourceUrl := some (sourceLevel "Algorithm" "L01add_left_comm")
  upstreamFile := some "L01add_left_comm"
  prelude := Env.join [
    Addition.level05.prelude,
    Env.theoremFrom Addition.level05 "add_right_comm"
  ]
  challenge := challenge% (a b c : ℕ) : a + (b + c) = b + (a + c) := by
    rw [← add_assoc]
    rw [add_comm a b]
    rw [add_assoc]
    rfl
  context := #["a b c : ℕ"]
  intro := "要把 a + (b + c) 整理成 b + (a + c)。a 和 b 交换了位置，c 始终留在最后。"
  studyQuestion := [
    ("zh", "想直接交换 a 与 b，应当先把哪两个加数括在一起？"),
    ("en", "Before exchanging a and b, how could you move the parentheses to bring them together?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteAt #[choice "[← add_assoc]", choice "[add_comm a b]", choice "[add_assoc]"]
  ]
  hints := #[
    help "stage" "先反向使用结合律，把 a 与 b 放进同一对括号，再考虑交换。",
    help "toolbox" "可以先试试 rw [← add_assoc]。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "这条规则 add_left_comm 可以交换前两个加数，同时保留后面的和。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.Algorithm
