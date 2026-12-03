import Game.Levels.Implication.L01exact
import Game.Levels.Implication.L09zero_ne_succ

namespace NNG.Implication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level10 : Level where
  id := "implication-10"
  title := "交换不相等的两个数"
  sourceUrl := some (sourceLevel "Implication" "L10one_ne_zero")
  upstreamFile := some "L10one_ne_zero"
  upstreamTitle := some "1 ≠ 0"
  prelude := Env.join [
    level01.prelude,
    "",
    Env.theoremFrom level09 "zero_ne_one"
  ]
  challenge := challenge% : (1 : ℕ) ≠ 0 := by
    symm
    exact zero_ne_one
  intro := "上一关证明了 0 ≠ 1。这次要证 1 ≠ 0，两个命题只差在哪里？"
  studyQuestion := [
    ("zh", "把目标与 0 ≠ 1 并排读，两个数的顺序有什么变化？"),
    ("en", "Compare this with the previous result 0 ≠ 1. What happened to the positions of the two numbers?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    {id := "nng-symm", label := "交换两边", code := "symm", args := some #[]},
    Bricks.nngExact #[choice "zero_ne_one"]
  ]
  hints := #[
    help "stage" "如果得到 1 = 0，把等式反过来，与上一关的哪条结论矛盾？" (some "text"),
    help "toolbox" "这里也可以用 symm 交换目标的两端。" (some "focus"),
    onError "workspace" "如果得到 1 = 0，把等式反过来，与上一关的哪条结论矛盾？" (some "text")
  ]
  conclusion := "不相等具有对称性，one_ne_zero 可以由 zero_ne_one 得到。"
  tacticExamples := #[
    tacticStep "symm" #["0 ≠ 1"]
      "把不等式两边互换后，可以直接使用已证明的 `zero_ne_one`。"
      "After swapping the sides of the disequality, the earlier result `zero_ne_one` fits directly."
  ]
  fixtures := {
    valid := #[
      "exact Ne.symm zero_ne_one"
    ]
    invalid := #["skip", "rfl"]
  }

end NNG.Implication
