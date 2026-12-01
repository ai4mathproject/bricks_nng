import Game.Levels.Multiplication.L05one_mul

namespace NNG.Multiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level06 : Level where
  id := "multiplication-6"
  title := "二倍与两个数相加"
  sourceUrl := some (sourceLevel "Multiplication" "L06two_mul")
  prelude := Env.join [
    level05.prelude,
    Env.theoremFrom level05 "one_mul"
  ]
  challenge := challenge% (m : ℕ) : 2 * m = m + m := by
    rw [two_eq_succ_one]
    rw [succ_mul]
    rw [one_mul]
    rfl
  context := #["m : ℕ"]
  intro := "2 * m 表示两份 m。把 2 写成后继，看看乘法规则怎样把这两份分开。"
  studyQuestion := [
    ("zh", "2 是哪个数的后继？把它写成后继后，可以使用哪条乘法规则？"),
    ("en", "Which number has successor 2? What extra term appears when the left factor is a successor?")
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
      choice "mul_comm",
      choice "one_mul",
      choice "two_eq_succ_one"
    ],
    Bricks.inductOn #[choice "m"]
  ]
  hints := #[
    help "stage" "用 succ_mul 展开左因数后，式子里会出现 1 * m。" (some "text"),
    help "toolbox" "可以先试试 rw [two_eq_succ_one]。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "two_mul 把 2 * m 改写成 m + m。"
  fixtures := {
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction m with d hd", #[
      {name := "zero", context := #[], target := "2 * 0 = 0 + 0"},
      {name := "succ", context := #["d : ℕ", "hd : 2 * d = d + d"], target := "2 * d.succ = d.succ + d.succ"}
    ])
  ]

end NNG.Multiplication
