import Game.Levels.Multiplication.L01mul_one

namespace NNG.Multiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level02 : Level where
  id := "multiplication-2"
  title := "零乘任意自然数"
  sourceUrl := some (sourceLevel "Multiplication" "L02zero_mul")
  prelude := Env.join [
    level01.prelude,
    Env.theoremFrom level01 "mul_one"
  ]
  challenge := challenge% (m : ℕ) : 0 * m = 0 := by
    induction m with d hd
    rw [mul_zero]
    rfl
    rw [mul_succ]
    rw [hd]
    rw [add_zero]
    rfl
  context := #["m : ℕ"]
  intro := "0 在乘号左边，而乘法对右因数递归。怎样证明不论右因数 m 是多少，积都等于零？"
  studyQuestion := [
    ("zh", "在 0 * m 中，哪一个数决定了乘法能否按定义展开？"),
    ("en", "Multiplication recurses on its right factor. What prevents 0 * m from computing immediately?")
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
      choice "hd"
    ],
    Bricks.inductOn #[choice "m"]
  ]
  hints := #[
    help "stage" "按 m 归纳。展开后继分支的乘积，再找可以用归纳假设改写的部分。" (some "text"),
    help "toolbox" "可以先试试 induction m with d hd。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "从 0 * 0 开始，每增加一份也只多加一个零。因此 0 * m 总等于零。"
  fixtures := {
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction m with d hd", #[
      {name := "zero", context := #[], target := "0 * 0 = 0"},
      {name := "succ", context := #["d : ℕ", "hd : 0 * d = 0"], target := "0 * d.succ = 0"}
    ])
  ]

end NNG.Multiplication
