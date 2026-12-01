import Game.Levels.Multiplication.L02zero_mul

namespace NNG.Multiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level03 : Level where
  id := "multiplication-3"
  title := "后继数作左因数"
  sourceUrl := some (sourceLevel "Multiplication" "L03succ_mul")
  prelude := Env.join [
    level02.prelude,
    Env.theoremFrom level02 "zero_mul"
  ]
  challenge := challenge% (a b : ℕ) : succ a * b = a * b + b := by
    induction b with d hd
    rw [mul_zero]
    rw [mul_zero]
    rw [add_zero]
    rfl
    rw [mul_succ]
    rw [mul_succ]
    rw [hd]
    rw [add_succ]
    rw [add_succ]
    rw [add_right_comm]
    rfl
  context := #["a b : ℕ"]
  intro := "左因数从 a 增加到 succ a，就多了一份 b。试着用乘法的递归规则证明这件事。"
  studyQuestion := [
    ("zh", "按 b 归纳时，等号两边哪些乘积的右因数会变成后继？"),
    ("en", "Multiplication recurses on b. If b increases by one, what extra summand appears on the left?")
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
      choice "hd"
    ],
    Bricks.inductOn #[choice "a", choice "b"]
  ]
  hints := #[
    help "stage" "后继分支的两边都能用 mul_succ 展开。用归纳假设后，检查末尾两个加数的顺序。" (some "text"),
    help "toolbox" "可以先试试 induction b with d hd。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "succ_mul 处理左因数是后继的情形，mul_succ 处理右因数是后继的情形。"
  fixtures := {
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction a with d hd", #[
      {name := "zero", context := #["b : ℕ"], target := "succ 0 * b = 0 * b + b"},
      {name := "succ", context := #["b d : ℕ", "hd : d.succ * b = d * b + b"], target := "d.succ.succ * b = d.succ * b + b"}
    ]),
    ("induction b with d hd", #[
      {name := "zero", context := #["a : ℕ"], target := "a.succ * 0 = a * 0 + 0"},
      {name := "succ", context := #["a d : ℕ", "hd : a.succ * d = a * d + d"], target := "a.succ * d.succ = a * d.succ + d.succ"}
    ])
  ]

end NNG.Multiplication
