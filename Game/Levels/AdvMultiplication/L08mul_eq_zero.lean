import Game.Levels.AdvMultiplication.L07mul_ne_zero

namespace NNG.AdvMultiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level08 : Level where
  id := "advanced-multiplication-8"
  title := "积为零时至少有一个因数为零"
  sourceUrl := some (sourceLevel "AdvMultiplication" "L08mul_eq_zero")
  upstreamFile := some "L08mul_eq_zero"
  prelude := Env.join [
    level07.prelude,
    Env.theoremFrom level07 "mul_ne_zero"
  ]
  challenge := challenge% (a b : ℕ) (h : a * b = 0) : a = 0 ∨ b = 0 := by
    have h2 := mul_ne_zero a b
    tauto
  context := #["a b : ℕ", "h : a * b = 0"]
  intro := "已知 a * b = 0，要证 a = 0 或 b = 0。上一关排除了哪一种情况？"
  studyQuestion := [
    ("zh", "如果两个因数都不为零，上一关的结论与本题的哪个条件冲突？"),
    ("en", "Suppose both factors were nonzero. What did the preceding level prove about their product?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.intermediate #[choice "h2 := mul_ne_zero a b"],
    Bricks.logic,
    {id := "by_cases-arg", label := "按命题真假分类", code := "by_cases {arg}", args := some #[choice "ha : a = 0"]},
    Bricks.proveLeft,
    Bricks.proveRight
  ]
  hints := #[
    help "stage" "逐一考虑 a、b 是否为零。只需在两者都非零的分支使用上一关的定理。",
    help "toolbox" "可以先试试 have h2 := mul_ne_zero a b。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "两个自然数的积为零时，至少有一个因数为零。这个性质称为“没有零因子”。"
  tacticExamples := #[
    tacticStep "by_cases ha : a = 0" #["a = 0 ∨ b = 0", "a = 0 ∨ b = 0"]
      "两个分支的目标相同，假设分别多出 `ha : a = 0` 和 `ha : ¬ a = 0`。"
      "Both branches have the same target, with either `ha : a = 0` or `ha : ¬ a = 0` added to the context."
  ]
  solutions := #[
    proofRoute "用非零乘积定理" "Use the nonzero product theorem"
      "`mul_ne_zero` 说明两个因子均非零时积也非零。`tauto` 用它与已知的零乘积排除这种情况。"
      "`mul_ne_zero` rules out two nonzero factors when the product is zero. The course tactic `tauto` combines that implication with the hypothesis.",
    proofRoute "逐个检查因子" "Inspect each factor"
      "先讨论 `a = 0`，再讨论 `b = 0`。两个因子均非零的最后一个分支与假设矛盾。"
      "Split first on `a = 0` and then on `b = 0`. In the last branch both factors are nonzero, contradicting the hypothesis." (steps% by
        by_cases ha : a = 0
        left
        exact ha
        by_cases hb : b = 0
        right
        exact hb
        exact False.elim (mul_ne_zero a b ha hb h))
  ]
  fixtures := {
    valid := #[
      "by_cases ha : a = 0\nleft\nexact ha\nby_cases hb : b = 0\nright\nexact hb\nexact False.elim (mul_ne_zero a b ha hb h)"
    ]
    invalid := #["skip", "exact h"]
  }

end NNG.AdvMultiplication
