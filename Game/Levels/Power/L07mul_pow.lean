import Game.Levels.Power.L06pow_add

namespace NNG.Power
open Lean4Bricks
open scoped NNG.CourseSyntax

def level07 : Level where
  id := "power-7"
  title := "积的乘方"
  sourceUrl := some (sourceLevel "Power" "L07mul_pow")
  upstreamFile := some "L07mul_pow"
  upstreamTitle := some "mul_pow"
  prelude := Env.join [
    level06.prelude,
    Env.theoremFrom level06 "pow_add"
  ]
  challenge := challenge% (a b n : ℕ) : (a * b) ^ n = a ^ n * b ^ n := by
    induction n with d hd
    rw [pow_zero]
    rw [pow_zero]
    rw [pow_zero]
    rw [mul_one]
    rfl
    rw [pow_succ]
    rw [pow_succ]
    rw [pow_succ]
    rw [hd]
    repeat rw [mul_assoc]
    rw [mul_comm a (_ * b)]
    rw [mul_assoc]
    rw [mul_comm b a]
    rfl
  context := #["a b n : ℕ"]
  intro := "把乘积 a * b 连乘 n 次，能否把所有的 a 放在一起，所有的 b 放在一起？"
  studyQuestion := [
    ("zh", "指数增加 1 时，左边新添的 a 和 b 各应放到右边哪个乘积中？"),
    ("en", "When the exponent increases by one, which two extra factors appear, and where do they belong?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[
      choice "[pow_zero]",
      choice "[pow_succ]",
      choice "[mul_one]",
      choice "[mul_zero]",
      choice "[mul_assoc]",
      choice "[hd]",
      choice "[mul_comm a (_ * b)]",
      choice "[mul_comm b a]"
    ],
    Bricks.nngInduction #[choice "n with d hd"],
    Bricks.nngRepeatRewrite #[choice "[mul_assoc]"]
  ]
  hints := #[
    help "stage" "对 n 归纳。展开后继次幂并代入归纳假设后，比较两边四个因数的顺序。" (some "text"),
    help "toolbox" "先用结合律移动括号，再指定要用交换律交换的两个因数。" (some "focus"),
    onError "workspace" "对 n 归纳。展开后继次幂并代入归纳假设后，比较两边四个因数的顺序。" (some "text")
  ]
  conclusion := "积的 n 次幂等于两个因数各自的 n 次幂相乘。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }
  inductionExamples := [
    ("induction n with d hd", #[
      {name := "zero", context := #["a b : ℕ"], target := "(a * b) ^ 0 = a ^ 0 * b ^ 0"},
      {name := "succ", context := #["a b d : ℕ", "hd : (a * b) ^ d = a ^ d * b ^ d"], target := "(a * b) ^ d.succ = a ^ d.succ * b ^ d.succ"}
    ])
  ]

end NNG.Power
