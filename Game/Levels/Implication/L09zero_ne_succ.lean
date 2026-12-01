import Game.Levels.Implication.L01exact

namespace NNG.Implication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level09 : Level where
  id := "implication-9"
  title := "零不等于一"
  sourceUrl := some (sourceLevel "Implication" "L09zero_ne_succ")
  upstreamFile := some "L09zero_ne_succ"
  upstreamTitle := some "zero_ne_succ"
  prelude := level01.prelude
  challenge := challenge% : (0 : ℕ) ≠ 1 := by
    intro h
    rw [one_eq_succ_zero] at h
    apply zero_ne_succ at h
    exact h
  intro := "零和后继是构造自然数的两种方式。把 1 写成后继，就能解释为什么它不可能等于 0。"
  studyQuestion := [
    ("zh", "若要用反证的思路证明 0 ≠ 1，要先假设什么？这个等式里的 1 是谁的后继？"),
    ("en", "Which assumption would you need to contradict to prove 0 ≠ 1? Whose successor is 1?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngApply #[choice "succ_inj at h", choice "zero_ne_succ at h"],
    Bricks.nngIntro #[choice "h"],
    Bricks.nngRewrite #[choice "[one_eq_succ_zero] at h"],
    Bricks.nngExact #[choice "h"]
  ]
  hints := #[
    help "stage" "假设 0 = 1 后，把等式中的 1 写成后继，再查找能推出矛盾的定理。" (some "text"),
    help "toolbox" "在假设 h 中使用 one_eq_succ_zero，再看 zero_ne_succ 能用在哪里。" (some "focus"),
    onError "workspace" "假设 0 = 1 后，把等式中的 1 写成后继，再查找能推出矛盾的定理。" (some "text")
  ]
  conclusion := "zero_ne_one 说明 0 ≠ 1。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Implication
