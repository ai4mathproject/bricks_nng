import Game.Levels.Implication.L01exact

namespace NNG.Implication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level07 : Level where
  id := "implication-7"
  title := "两个数加一后相等"
  sourceUrl := some (sourceLevel "Implication" "L07intro2")
  upstreamFile := some "L07intro2"
  upstreamTitle := some "intro practice"
  prelude := level01.prelude
  challenge := challenge% (x y : ℕ) : x + 1 = y + 1 → x = y := by
    intro h
    repeat rw [← succ_eq_add_one] at h
    apply succ_inj at h
    exact h
  context := #["x y : ℕ"]
  intro := "已知 x 和 y 各加一后相等，如何用后继的性质证明 x = y？"
  studyQuestion := [
    ("zh", "把箭头左边两个“加一”的式子都写成后继，会得到怎样的等式？"),
    ("en", "What does the premise of the implication give you? How would it look with each addition of one written as a successor?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[choice "[← succ_eq_add_one] at h"],
    Bricks.nngApply #[choice "succ_inj", choice "succ_inj at h"],
    Bricks.nngIntro #[choice "h"],
    Bricks.nngRepeatRewrite #[choice "[← succ_eq_add_one] at h"],
    Bricks.nngExact #[choice "h"]
  ]
  hints := #[
    help "stage" "引入前提后，把刚得到的等式与 succ_inj 所需的前提作比较。" (some "text"),
    help "toolbox" "在假设中反向使用 succ_eq_add_one，直到两边都写成后继。" (some "focus"),
    onError "workspace" "引入前提后，把刚得到的等式与 succ_inj 所需的前提作比较。" (some "text")
  ]
  conclusion := "把加一写成取后继，就能用后继的单射性说明原来的数相等。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Implication
