import Game.Levels.Power.L02zero_pow_succ

namespace NNG.Power
open Lean4Bricks
open scoped NNG.CourseSyntax

def level03 : Level where
  id := "power-3"
  title := "一个数的一次幂"
  sourceUrl := some (sourceLevel "Power" "L03pow_one")
  upstreamFile := some "L03pow_one"
  upstreamTitle := some "pow_one"
  prelude := Env.join [
    level02.prelude,
    Env.theoremFrom level02 "zero_pow_succ"
  ]
  challenge := challenge% (a : ℕ) : a ^ 1 = a := by
    rw [one_eq_succ_zero]
    rw [pow_succ]
    rw [pow_zero]
    rw [one_mul]
    rfl
  context := #["a : ℕ"]
  intro := "一次幂怎样从幂的递归定义得到？关键在于把指数 1 写成零的后继。"
  studyQuestion := [
    ("zh", "应该怎样写指数 1，才能用上 pow_succ？"),
    ("en", "How could you write the exponent 1 so that the successor rule for powers applies?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[
      choice "[pow_zero]",
      choice "[pow_succ]",
      choice "[mul_one]",
      choice "[mul_zero]",
      choice "[mul_assoc]",
      choice "[one_eq_succ_zero]",
      choice "[one_mul]"
    ]
  ]
  hints := #[
    help "stage" "把 1 写成零的后继后，剩下的幂的指数是多少？" (some "text"),
    help "toolbox" "展开一次后继次幂，再查找式子里的零次幂。" (some "focus"),
    onError "workspace" "把 1 写成零的后继后，剩下的幂的指数是多少？" (some "text")
  ]
  conclusion := "pow_one 把 a ^ 1 化简为 a。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Power
