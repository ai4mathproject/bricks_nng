import Game.Levels.Multiplication.L08add_mul

namespace NNG.Multiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level09 : Level where
  id := "multiplication-9"
  title := "乘法结合律"
  sourceUrl := some (sourceLevel "Multiplication" "L09mul_assoc")
  prelude := Env.join [
    level08.prelude,
    Env.theoremFrom level08 "add_mul"
  ]
  challenge := challenge% (a b c : ℕ) : (a * b) * c = a * (b * c) := by
    induction c with d hd
    rw [mul_zero]
    rw [mul_zero]
    rw [mul_zero]
    rfl
    rw [mul_succ]
    rw [mul_succ]
    rw [hd]
    rw [mul_add]
    rfl
  context := #["a b c : ℕ"]
  intro := "三个数相乘，先乘哪两个会影响结果吗？留意加法的分配律在归纳步骤中起什么作用。"
  studyQuestion := [
    ("zh", "当 c 是后继时，b * c 会展开成一个和。怎样继续展开 a 乘以这个和？"),
    ("en", "When c is a successor, b * c unfolds to a sum. Which law moves the outside multiplication into it?")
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
      choice "add_mul",
      choice "hd"
    ],
    Bricks.inductOn #[choice "a", choice "b", choice "c"]
  ]
  hints := #[
    help "stage" "对 c 归纳。后继分支中的 a * (b * d + b) 是使用分配律的位置。" (some "text"),
    help "toolbox" "可以先试试 induction c with d hd。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "从乘零和乘后继两条规则出发，我们已经证明了乘法的交换律、分配律和结合律。"
  fixtures := {
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction a with d hd", #[
      {name := "zero", context := #["b c : ℕ"], target := "0 * b * c = 0 * (b * c)"},
      {name := "succ", context := #["b c d : ℕ", "hd : d * b * c = d * (b * c)"], target := "d.succ * b * c = d.succ * (b * c)"}
    ]),
    ("induction b with d hd", #[
      {name := "zero", context := #["a c : ℕ"], target := "a * 0 * c = a * (0 * c)"},
      {name := "succ", context := #["a c d : ℕ", "hd : a * d * c = a * (d * c)"], target := "a * d.succ * c = a * (d.succ * c)"}
    ]),
    ("induction c with d hd", #[
      {name := "zero", context := #["a b : ℕ"], target := "a * b * 0 = a * (b * 0)"},
      {name := "succ", context := #["a b d : ℕ", "hd : a * b * d = a * (b * d)"], target := "a * b * d.succ = a * (b * d.succ)"}
    ])
  ]

end NNG.Multiplication
