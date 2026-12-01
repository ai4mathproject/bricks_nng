import Game.Levels.Multiplication.L06two_mul

namespace NNG.Multiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level07 : Level where
  id := "multiplication-7"
  title := "乘法对加法的左分配律"
  sourceUrl := some (sourceLevel "Multiplication" "L07mul_add")
  prelude := Env.join [
    level06.prelude,
    Env.theoremFrom level06 "two_mul"
  ]
  challenge := challenge% (a b c : ℕ) : a * (b + c) = a * b + a * c := by
    induction c with d hd
    rw [add_zero]
    rw [mul_zero]
    rw [add_zero]
    rfl
    rw [add_succ]
    rw [mul_succ]
    rw [hd]
    rw [mul_succ]
    rw [add_assoc]
    rfl
  context := #["a b c : ℕ"]
  intro := "a 乘以 b 和 c 的和，等于分别乘以 b、c 再相加。这次要从递归定义证明这个等式。"
  studyQuestion := [
    ("zh", "b + c 在乘号右边。对哪个变量归纳，能让这里的加法和乘法都按定义展开？"),
    ("en", "The right factor is b + c. Which variable could you split to make both addition and multiplication compute?")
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
      choice "two_mul",
      choice "hd"
    ],
    Bricks.inductOn #[choice "a", choice "b", choice "c"]
  ]
  hints := #[
    help "stage" "在后继分支先展开 b + succ d，再展开乘积。用过归纳假设后，比较括号的位置。" (some "text"),
    help "toolbox" "可以先试试 induction c with d hd。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "mul_add 可以把 a * (b + c) 展开成 a * b + a * c。"
  fixtures := {
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction a with d hd", #[
      {name := "zero", context := #["b c : ℕ"], target := "0 * (b + c) = 0 * b + 0 * c"},
      {name := "succ", context := #["b c d : ℕ", "hd : d * (b + c) = d * b + d * c"], target := "d.succ * (b + c) = d.succ * b + d.succ * c"}
    ]),
    ("induction b with d hd", #[
      {name := "zero", context := #["a c : ℕ"], target := "a * (0 + c) = a * 0 + a * c"},
      {name := "succ", context := #["a c d : ℕ", "hd : a * (d + c) = a * d + a * c"], target := "a * (d.succ + c) = a * d.succ + a * c"}
    ]),
    ("induction c with d hd", #[
      {name := "zero", context := #["a b : ℕ"], target := "a * (b + 0) = a * b + a * 0"},
      {name := "succ", context := #["a b d : ℕ", "hd : a * (b + d) = a * b + a * d"], target := "a * (b + d.succ) = a * b + a * d.succ"}
    ])
  ]

end NNG.Multiplication
