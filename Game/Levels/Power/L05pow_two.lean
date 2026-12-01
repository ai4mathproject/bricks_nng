import Game.Levels.Power.L04one_pow

namespace NNG.Power
open Lean4Bricks
open scoped NNG.CourseSyntax

def level05 : Level where
  id := "power-5"
  title := "平方"
  sourceUrl := some (sourceLevel "Power" "L05pow_two")
  upstreamFile := some "L05pow_two"
  upstreamTitle := some "pow_two"
  prelude := Env.join [
    level04.prelude,
    Env.theoremFrom level04 "one_pow"
  ]
  challenge := challenge% (a : ℕ) : a ^ 2 = a * a := by
    rw [two_eq_succ_one]
    rw [pow_succ]
    rw [pow_one]
    rfl
  context := #["a : ℕ"]
  intro := "平方是一个数与自身的乘积。试着从刚证明的一次幂公式得到这个结果。"
  studyQuestion := [
    ("zh", "把指数 2 写成 1 的后继，展开后会出现哪个已经学过的幂？"),
    ("en", "Think of a square as the first power times one more factor. Which intermediate result have you already proved?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[
      choice "[pow_zero]",
      choice "[pow_succ]",
      choice "[mul_one]",
      choice "[mul_zero]",
      choice "[mul_assoc]",
      choice "[two_eq_succ_one]",
      choice "[pow_one]"
    ]
  ]
  hints := #[
    help "stage" "用后继次幂规则展开一次，式子里就会出现一次幂。" (some "text"),
    help "toolbox" "先处理指数 2，再看哪条规则能展开这个幂。" (some "focus"),
    onError "workspace" "用后继次幂规则展开一次，式子里就会出现一次幂。" (some "text")
  ]
  conclusion := "pow_two 给出了平方的乘法写法 a * a。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Power
