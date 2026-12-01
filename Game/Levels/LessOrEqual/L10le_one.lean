import Game.Levels.LessOrEqual.L09le_of_succ_le_succ

namespace NNG.LessOrEqual
open Lean4Bricks
open scoped NNG.CourseSyntax

def level10 : Level where
  id := "less-or-equal-10"
  title := "不超过 1 的自然数"
  sourceUrl := some (sourceLevel "LessOrEqual" "L10le_one")
  upstreamFile := some "L10le_one"
  prelude := Env.join [
    level09.prelude,
    Env.theoremFrom level09 "le_of_succ_le_succ"
  ]
  challenge := challenge% (x : ℕ) (hx : x ≤ 1) : x = 0 ∨ x = 1 := by
    cases x with y
    left
    rfl
    rw [one_eq_succ_zero] at hx ⊢
    have hy := le_of_succ_le_succ y 0 hx
    have hz := le_zero y hy
    rw [hz]
    right
    rfl
  context := #["x : ℕ", "hx : x ≤ 1"]
  intro := "若 x ≤ 1，x 可能是 0，也可能是 1。按 x 的两种构造分情况，重点看看后继分支。"
  studyQuestion := [
    ("zh", "若 x = succ y，把 1 也写成后继后，会给较小的数 y 什么限制？"),
    ("en", "Split x into zero and a successor. If it is a successor, what does x ≤ 1 tell you about its predecessor?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.splitCases #[choice "x with y"],
    Bricks.proveLeft,
    Bricks.rewriteAt #[choice "[one_eq_succ_zero] at hx ⊢", choice "[hz]"],
    Bricks.intermediate #[choice "hy := le_of_succ_le_succ y 0 hx", choice "hz := le_zero y hy"],
    Bricks.proveRight
  ]
  hints := #[
    help "stage" "把 1 写成 succ 0，这样可以在不等式两边消去后继。",
    help "toolbox" "可以先试试 cases x with y。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "不超过 1 的自然数只有 0 和 1。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.LessOrEqual
