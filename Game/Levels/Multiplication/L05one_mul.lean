import Game.Levels.Multiplication.L04mul_comm

namespace NNG.Multiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level05 : Level where
  id := "multiplication-5"
  title := "一乘任意自然数"
  sourceUrl := some (sourceLevel "Multiplication" "L05one_mul")
  prelude := Env.join [
    level04.prelude,
    Env.theoremFrom level04 "mul_comm"
  ]
  challenge := challenge% (m : ℕ) : 1 * m = m := by
    rw [mul_comm]
    rw [mul_one]
    rfl
  context := #["m : ℕ"]
  intro := "你已证明 m * 1 = m。这次 1 在乘号左边，能否直接利用已知结果？"
  studyQuestion := [
    ("zh", "已知 m * 1 = m。怎样把 1 * m 改写成这条定理的左边？"),
    ("en", "You already know the result of multiplying by one on the right. How could that fact apply to one on the left?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteRule #[
      choice "add_zero",
      choice "add_succ",
      choice "mul_zero",
      choice "mul_succ",
      choice "zero_add",
      choice "succ_add",
      choice "add_comm",
      choice "add_assoc",
      choice "add_right_comm",
      choice "mul_one",
      choice "zero_mul",
      choice "succ_mul",
      choice "mul_comm"
    ],
    Bricks.inductOn #[choice "m"]
  ]
  hints := #[
    help "stage" "想一想用哪条定理交换 1 和 m。" (some "text"),
    help "toolbox" "可以先试试 rw [mul_comm]。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "先交换因数就能使用 mul_one，从而得到 one_mul。"
  solutions := #[
    proofRoute "在目标里换序" "Swap the factors in the goal"
      "`mul_comm` 把 `1` 移到右边，就能用已经证明的 `mul_one`。"
      "`mul_comm` puts the one on the right, where `mul_one` applies.",
    proofRoute "连接两个等式" "Join two equalities"
      "第一段从 `1 * m` 到 `m * 1`，第二段从 `m * 1` 到 `m`。`.trans` 连接它们。"
      "The first equality connects `1 * m` to `m * 1`. The second connects `m * 1` to `m`. The method `.trans` joins them." (steps% by
        exact (mul_comm 1 m).trans (mul_one m))
  ]
  fixtures := {
    valid := #[
      "exact (mul_comm 1 m).trans (mul_one m)"
    ]
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction m with d hd", #[
      {name := "zero", context := #[], target := "1 * 0 = 0"},
      {name := "succ", context := #["d : ℕ", "hd : 1 * d = d"], target := "1 * d.succ = d.succ"}
    ])
  ]

end NNG.Multiplication
