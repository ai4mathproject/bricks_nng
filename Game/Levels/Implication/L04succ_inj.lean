import Game.Levels.Implication.L01exact

namespace NNG.Implication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level04 : Level where
  id := "implication-4"
  title := "从后继相等推出原数相等"
  sourceUrl := some (sourceLevel "Implication" "L04succ_inj")
  upstreamFile := some "L04succ_inj"
  upstreamTitle := some "succ_inj : the successor function is injective"
  prelude := level01.prelude
  challenge := challenge% (x : ℕ) (h : x + 1 = 4) : x = 3 := by
    rw [four_eq_succ_three] at h
    rw [← succ_eq_add_one] at h
    apply succ_inj at h
    exact h
  context := #["x : ℕ", "h : x + 1 = 4"]
  intro := "两个自然数的后继相等时，这两个数也相等。先看看已知等式 h 能否写成两个后继相等的形式。"
  studyQuestion := [
    ("zh", "怎样把 h 的两边都写成后继，才能使用后继的单射性？"),
    ("en", "If both sides of h were successors, which property would let you remove the two copies of succ?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngExact #[choice "h"],
    Bricks.nngApply #[choice "succ_inj", choice "succ_inj at h"],
    Bricks.nngRewrite #[
      choice "[succ_eq_add_one] at h",
      choice "[four_eq_succ_three] at h",
      choice "[← succ_eq_add_one] at h"
    ]
  ]
  hints := #[
    help "stage" "4 是 3 的后继，x + 1 是 x 的后继。选好这两个改写的方向。" (some "text"),
    help "toolbox" "先把 h 改写成两个后继相等的形式，再检查 succ_inj 的前提。" (some "focus"),
    onError "workspace" "4 是 3 的后继，x + 1 是 x 的后继。选好这两个改写的方向。" (some "text")
  ]
  conclusion := "从 succ a = succ b 可以推出 a = b。这个性质叫作后继函数的单射性。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Implication
