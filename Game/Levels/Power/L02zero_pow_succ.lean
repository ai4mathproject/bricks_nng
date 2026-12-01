import Game.Levels.Power.L01zero_pow_zero

namespace NNG.Power
open Lean4Bricks
open scoped NNG.CourseSyntax

def level02 : Level where
  id := "power-2"
  title := "零的正整数次幂"
  sourceUrl := some (sourceLevel "Power" "L02zero_pow_succ")
  upstreamFile := some "L02zero_pow_succ"
  upstreamTitle := some "zero_pow_succ"
  prelude := Env.join [
    level01.prelude,
    "",
    Env.theoremFrom level01 "zero_pow_zero"
  ]
  challenge := challenge% (m : ℕ) : (0 : ℕ) ^ (succ m) = 0 := by
    rw [pow_succ]
    rw [mul_zero]
    rfl
  context := #["m : ℕ"]
  intro := "指数 succ m 至少为 1。因此把 0 的这个幂展开后，最后一次乘法一定有一个零因数。"
  studyQuestion := [
    ("zh", "指数已经写成后继。展开最后一次乘法，右因数会是什么？"),
    ("en", "The exponent is a successor. Which factor appears when you separate off the last multiplication?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[
      choice "[pow_zero]",
      choice "[pow_succ]",
      choice "[mul_one]",
      choice "[mul_zero]",
      choice "[mul_assoc]"
    ]
  ]
  hints := #[
    help "stage" "用 pow_succ 展开一次，留意乘号右边的因数。" (some "text"),
    help "toolbox" "找一条乘法定理，化简右因数为零的乘积。" (some "focus"),
    onError "workspace" "用 pow_succ 展开一次，留意乘号右边的因数。" (some "text")
  ]
  conclusion := "底数是 0、指数大于 0 时，幂的值是 0。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Power
