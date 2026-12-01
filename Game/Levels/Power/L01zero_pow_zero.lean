import Game.Levels.Multiplication.L09mul_assoc

namespace NNG.Power
open Lean4Bricks
open scoped NNG.CourseSyntax

def level01 : Level where
  id := "power-1"
  title := "零的零次幂"
  sourceUrl := some (sourceLevel "Power" "L01zero_pow_zero")
  upstreamFile := some "L01zero_pow_zero"
  upstreamTitle := some "zero_pow_zero"
  prelude := Env.join [
    Multiplication.level09.prelude,
    Env.theoremFrom Multiplication.level09 "mul_assoc",
    Env.powers
  ]
  challenge := challenge% : (0 : ℕ) ^ 0 = 1 := by
    rw [pow_zero]
    rfl
  intro := "自然数幂按指数递归定义。指数为零时，定义给出的值是 1。底数取 0 时也遵守这个约定。"
  studyQuestion := [
    ("zh", "选择幂的递归规则时，先看底数还是指数？"),
    ("en", "Is it the base or the exponent that selects the recursion rule for powers?")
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
    help "stage" "读一读 pow_zero。它对底数有什么限制？" (some "text"),
    help "toolbox" "在可用定理中找到 pow_zero，比较它的左边和当前目标。" (some "focus"),
    onError "workspace" "读一读 pow_zero。它对底数有什么限制？" (some "text")
  ]
  conclusion := "在本课程的自然数幂运算中，0 ^ 0 = 1。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Power
