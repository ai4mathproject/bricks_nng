import Game.Levels.Power.L07mul_pow

namespace NNG.Power
open Lean4Bricks
open scoped NNG.CourseSyntax

def level08 : Level where
  id := "power-8"
  title := "幂的幂"
  sourceUrl := some (sourceLevel "Power" "L08pow_pow")
  upstreamFile := some "L08pow_pow"
  upstreamTitle := some "pow_pow"
  prelude := Env.join [
    level07.prelude,
    Env.theoremFrom level07 "mul_pow"
  ]
  challenge := challenge% (a m n : ℕ) : (a ^ m) ^ n = a ^ (m * n) := by
    induction n with d hd
    rw [mul_zero]
    rw [pow_zero]
    rw [pow_zero]
    rfl
    rw [pow_succ]
    rw [hd]
    rw [mul_succ]
    rw [pow_add]
    rfl
  context := #["a m n : ℕ"]
  intro := "a ^ m 含有 m 个因数 a。把这一整组再乘方 n 次，一共有多少个因数 a？"
  studyQuestion := [
    ("zh", "外层指数 n 增加 1 时，右边的指数 m * n 随之增加多少？"),
    ("en", "If the outer exponent increases by one, by how much does m * n increase?")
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
      choice "[mul_succ]",
      choice "[pow_add]"
    ],
    Bricks.nngInduction #[choice "n with d hd"]
  ]
  hints := #[
    help "stage" "按 n 归纳。在后继分支中，把 m * succ d 写成一个和，看看 pow_add 能用在哪里。" (some "text"),
    help "toolbox" "先用 pow_succ 展开外层的幂，再找可以代入归纳假设的部分。" (some "focus"),
    onError "workspace" "按 n 归纳。在后继分支中，把 m * succ d 写成一个和，看看 pow_add 能用在哪里。" (some "text")
  ]
  conclusion := "幂的幂等于底数不变、指数相乘所得的幂。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }
  inductionExamples := [
    ("induction n with d hd", #[
      {name := "zero", context := #["a m : ℕ"], target := "(a ^ m) ^ 0 = a ^ (m * 0)"},
      {name := "succ", context := #["a m d : ℕ", "hd : (a ^ m) ^ d = a ^ (m * d)"], target := "(a ^ m) ^ d.succ = a ^ (m * d.succ)"}
    ])
  ]

end NNG.Power
