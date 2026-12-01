import Game.Levels.Multiplication.L03succ_mul

namespace NNG.Multiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level04 : Level where
  id := "multiplication-4"
  title := "乘法交换律"
  sourceUrl := some (sourceLevel "Multiplication" "L04mul_comm")
  prelude := Env.join [
    level03.prelude,
    Env.theoremFrom level03 "succ_mul"
  ]
  challenge := challenge% (a b : ℕ) : a * b = b * a := by
    induction b with d hd
    rw [zero_mul]
    rw [mul_zero]
    rfl
    rw [succ_mul]
    rw [← hd]
    rw [mul_succ]
    rfl
  context := #["a b : ℕ"]
  intro := "把两个因数交换位置，乘积不变。怎样把已经证明的两条后继乘法规则用在这个等式上？"
  studyQuestion := [
    ("zh", "把 b 换成 0，a * b 和 b * a 分别要用哪条乘零规则？"),
    ("en", "Split the right factor into zero and a successor. Which facts handle a zero factor on the left and on the right?")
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
      choice "← hd"
    ],
    Bricks.inductOn #[choice "a", choice "b"]
  ]
  hints := #[
    help "stage" "对 b 归纳。在后继分支里寻找 a * d 和 d * a，它们由归纳假设联系起来。" (some "text"),
    help "toolbox" "可以先试试 induction b with d hd。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "有了 mul_comm，就可以交换两个因数，再使用原本只适用于另一侧的规则。"
  fixtures := {
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction a with d hd", #[
      {name := "zero", context := #["b : ℕ"], target := "0 * b = b * 0"},
      {name := "succ", context := #["b d : ℕ", "hd : d * b = b * d"], target := "d.succ * b = b * d.succ"}
    ]),
    ("induction b with d hd", #[
      {name := "zero", context := #["a : ℕ"], target := "a * 0 = 0 * a"},
      {name := "succ", context := #["a d : ℕ", "hd : a * d = d * a"], target := "a * d.succ = d.succ * a"}
    ])
  ]

end NNG.Multiplication
