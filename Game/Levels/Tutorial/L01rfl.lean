import Game.Bricks
import Game.Environment

namespace NNG.Tutorial
open Lean4Bricks
open scoped NNG.CourseSyntax

def level01 : Level where
  id := "tutorial-1"
  title := "等式的自反性"
  sourceUrl := some (sourceLevel "Tutorial" "L01rfl")
  prelude := Env.join [
    Env.arithmeticCore,
    Env.tutorialTactics
  ]
  challenge := challenge% (x q : ℕ) : 37 * x + q = 37 * x + q := by
    rfl
  context := #["x q : ℕ"]
  intro := "x 和 q 都是自然数，题目没有给出它们的值。仔细看看等号两边，你需要知道这两个数是多少吗？"
  studyQuestion := [
    ("zh", "不计算具体数值，逐项比较等号两边。你能找到一处不同吗？"),
    ("en", "Compare the two sides term by term, without calculating. Can you find any difference?")
  ]
  blocks := #[
    Bricks.reflexivity
  ]
  hints := #[
    help "stage" "两边都是先用 37 乘 x，再加 q。",
    help "toolbox" "两边完全相同时，可以选「自反」，或在代码中写 rfl。",
    onError "stage" "比较等号两边的运算和字母。它们完全相同时，再用 rfl 收尾。"
  ]
  conclusion := "无论 x 和 q 取什么值，等号两边写的都是同一个式子。这个性质叫等式的自反性。"
  tacticExamples := #[
    tacticStep "rfl" #[]
      "相同的 `37 * x + q` 写在等号两边，`x` 和 `q` 都可以保持未知。"
      "Both sides already read `37 * x + q`. Neither variable needs a value."
  ]
  fixtures := {
    valid := #[
      "exact Eq.refl _"
    ]
    invalid := #["exact x", "skip"]
  }

end NNG.Tutorial
