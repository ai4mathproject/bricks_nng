import Game.Levels.Power.L03pow_one

namespace NNG.Power
open Lean4Bricks
open scoped NNG.CourseSyntax

def level04 : Level where
  id := "power-4"
  title := "一的自然数次幂"
  sourceUrl := some (sourceLevel "Power" "L04one_pow")
  upstreamFile := some "L04one_pow"
  upstreamTitle := some "one_pow"
  prelude := Env.join [
    level03.prelude,
    Env.theoremFrom level03 "pow_one"
  ]
  challenge := challenge% (m : ℕ) : (1 : ℕ) ^ m = 1 := by
    induction m with d hd
    rw [pow_zero]
    rfl
    rw [pow_succ]
    rw [hd]
    rw [mul_one]
    rfl
  context := #["m : ℕ"]
  intro := "固定底数为 1。无论指数 m 取哪个自然数，结果都还是 1 吗？"
  studyQuestion := [
    ("zh", "从 1 的 m 次幂算到它的下一次幂，要多乘哪个数？"),
    ("en", "What extra factor takes you from the m-th power to the next power?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[
      choice "[pow_zero]",
      choice "[pow_succ]",
      choice "[mul_one]",
      choice "[mul_zero]",
      choice "[mul_assoc]",
      choice "[hd]"
    ],
    Bricks.nngInduction #[choice "m with d hd"]
  ]
  hints := #[
    help "stage" "按指数 m 归纳。展开后继次幂，看看新出现的因数是什么。" (some "text"),
    help "toolbox" "分别检查 pow_zero 和 pow_succ 与哪一个分支的目标匹配。" (some "focus"),
    onError "workspace" "按指数 m 归纳。展开后继次幂，看看新出现的因数是什么。" (some "text")
  ]
  conclusion := "从零次幂开始，每增加一次指数只会多乘一个 1，所以 1 ^ m 总等于 1。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }
  inductionExamples := [
    ("induction m with d hd", #[
      {name := "zero", context := #[], target := "1 ^ 0 = 1"},
      {name := "succ", context := #["d : ℕ", "hd : 1 ^ d = 1"], target := "1 ^ d.succ = 1"}
    ])
  ]

end NNG.Power
