import Game.Levels.AdvMultiplication.L05le_mul_right

namespace NNG.AdvMultiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level06 : Level where
  id := "advanced-multiplication-6"
  title := "积为 1 时的因数"
  sourceUrl := some (sourceLevel "AdvMultiplication" "L06mul_right_eq_one")
  upstreamFile := some "L06mul_right_eq_one"
  prelude := Env.join [
    level05.prelude,
    Env.theoremFrom level05 "le_mul_right",
    Env.haveTactic
  ]
  challenge := challenge% (x y : ℕ) (h : x * y = 1) : x = 1 := by
    have h2 : x * y ≠ 0
    rw [h]
    exact one_ne_zero
    have hx := le_mul_right x y h2
    rw [h] at hx
    rcases le_one x hx with h0 | h1
    rw [h0, zero_mul] at h
    exact False.elim (zero_ne_one h)
    exact h1
  context := #["x y : ℕ", "h : x * y = 1"]
  intro := "两个自然数的积等于 1，左因数 x 能有多大？先找它的上界，再判断哪些可能值与假设相容。"
  studyQuestion := [
    ("zh", "一旦知道 x ≤ 1，x 还可能取哪些值？哪一个值与乘积为 1 矛盾？"),
    ("en", "Once you know x ≤ 1 from its product being one, which two values can x have?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.intermediate #[choice "h2 : x * y ≠ 0", choice "hx := le_mul_right x y h2"],
    Bricks.rewriteAt #[choice "[h]", choice "[h] at hx", choice "[h0, zero_mul] at h"],
    Bricks.giveProof #[choice "one_ne_zero", choice "False.elim (zero_ne_one h)", choice "h1"],
    Bricks.destructure #[choice "le_one x hx with h0 | h1"]
  ]
  hints := #[
    help "stage" "先说明积非零，才能使用上一关的结论给 x 找上界。",
    help "toolbox" "可以先试试 have h2 : x * y ≠ 0。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "左因数不超过 1，且它若为 0，积也会为 0。因此 x = 1。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.AdvMultiplication
