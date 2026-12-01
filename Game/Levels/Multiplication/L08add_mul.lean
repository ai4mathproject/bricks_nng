import Game.Levels.Multiplication.L07mul_add

namespace NNG.Multiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level08 : Level where
  id := "multiplication-8"
  title := "乘法对加法的右分配律"
  sourceUrl := some (sourceLevel "Multiplication" "L08add_mul")
  prelude := Env.join [
    level07.prelude,
    Env.theoremFrom level07 "mul_add"
  ]
  challenge := challenge% (a b c : ℕ) : (a + b) * c = a * c + b * c := by
    rw [mul_comm]
    rw [mul_add]
    rw [mul_comm c]
    rw [mul_comm c]
    rfl
  context := #["a b c : ℕ"]
  intro := "上一关的和在右因数中，这次它在左因数中。乘法交换律能把这两个问题联系起来。"
  studyQuestion := [
    ("zh", "怎样交换因数，才能把上一关的分配律用到 (a + b) * c 上？"),
    ("en", "On which side of the product was the sum in the previous distributive law? How could you put it there here?")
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
      choice "mul_add",
      choice "mul_comm c"
    ],
    Bricks.inductOn #[choice "a", choice "b", choice "c"]
  ]
  hints := #[
    help "stage" "把和移到乘号右边，使用 mul_add 后再比较每个乘积的因数顺序。" (some "text"),
    help "toolbox" "可以先试试 rw [mul_comm]。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "add_mul 用于 (a + b) * c，mul_add 用于 c * (a + b)。"
  fixtures := {
    valid := #[
      "rw [mul_comm, mul_add, mul_comm c a, mul_comm c b]\nrfl"
    ]
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction a with d hd", #[
      {name := "zero", context := #["b c : ℕ"], target := "(0 + b) * c = 0 * c + b * c"},
      {name := "succ", context := #["b c d : ℕ", "hd : (d + b) * c = d * c + b * c"], target := "(d.succ + b) * c = d.succ * c + b * c"}
    ]),
    ("induction b with d hd", #[
      {name := "zero", context := #["a c : ℕ"], target := "(a + 0) * c = a * c + 0 * c"},
      {name := "succ", context := #["a c d : ℕ", "hd : (a + d) * c = a * c + d * c"], target := "(a + d.succ) * c = a * c + d.succ * c"}
    ]),
    ("induction c with d hd", #[
      {name := "zero", context := #["a b : ℕ"], target := "(a + b) * 0 = a * 0 + b * 0"},
      {name := "succ", context := #["a b d : ℕ", "hd : (a + b) * d = a * d + b * d"], target := "(a + b) * d.succ = a * d.succ + b * d.succ"}
    ])
  ]

end NNG.Multiplication
