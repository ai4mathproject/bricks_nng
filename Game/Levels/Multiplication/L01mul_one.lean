import Game.Levels.Addition.L05add_right_comm

namespace NNG.Multiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level01 : Level where
  id := "multiplication-1"
  title := "任意数乘一"
  sourceUrl := some (sourceLevel "Multiplication" "L01mul_one")
  prelude := Env.join [
    Addition.level05.prelude,
    Env.theoremFrom Addition.level05 "add_right_comm"
  ]
  challenge := challenge% (m : ℕ) : m * 1 = m := by
    rw [one_eq_succ_zero]
    rw [mul_succ]
    rw [mul_zero]
    rw [zero_add]
    rfl
  context := #["m : ℕ"]
  intro := "乘法按右因数递归。1 是 0 的后继，所以 m * 1 可以从 m * 0 算起。"
  studyQuestion := [
    ("zh", "1 是 0 的后继。算 m * 1 时，递归会用到哪个更小的乘积？"),
    ("en", "The rules for multiplication handle zero and successors. Which form does 1 have?")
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
      choice "one_eq_succ_zero"
    ],
    Bricks.inductOn #[choice "m"]
  ]
  hints := #[
    help "stage" "把 1 写成 succ 0，看看 mul_succ 对这个乘积给出了什么等式。" (some "text"),
    help "toolbox" "可以先试试 rw [one_eq_succ_zero]。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "展开后得到 0 + m。用 zero_add 化简，就证明了 m * 1 = m。"
  fixtures := {
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction m with d hd", #[
      {name := "zero", context := #[], target := "0 * 1 = 0"},
      {name := "succ", context := #["d : ℕ", "hd : d * 1 = d"], target := "d.succ * 1 = d.succ"}
    ])
  ]

end NNG.Multiplication
