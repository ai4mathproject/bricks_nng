import Game.Levels.Addition.L02succ_add

namespace NNG.Addition
open Lean4Bricks
open scoped NNG.CourseSyntax

def level03 : Level where
  id := "addition-3"
  title := "加法交换律"
  sourceUrl := some (sourceLevel "Addition" "L03add_comm")
  prelude := Env.join [
    level02.prelude,
    Env.theoremFrom level02 "succ_add"
  ]
  challenge := challenge% (a b : ℕ) : a + b = b + a := by
    induction b with d hd
    rw [add_zero]
    rw [zero_add]
    rfl
    rw [add_succ]
    rw [succ_add]
    rw [hd]
    rfl
  context := #["a b : ℕ"]
  intro := "交换两个加数，和会改变吗？这次要证明任意自然数 a、b 都满足 a + b = b + a。"
  studyQuestion := [
    ("zh", "若 b = 0，等号两边的零分别在哪一侧？你已经有哪些规则可以用？"),
    ("en", "Imagine b is 0. How do the two sides differ in where the zero appears?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteRule #[
      choice "add_zero",
      choice "add_succ",
      choice "zero_add",
      choice "succ_add",
      choice "hd"
    ],
    Bricks.inductOn #[choice "a", choice "b"]
  ]
  hints := #[
    help "stage" "在 b 的零分支，等号一边需要 add_zero，另一边需要 zero_add。" (some "text"),
    help "toolbox" "可以先试试 induction b with d hd。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "add_comm 允许你交换两个加数。"
  fixtures := {
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction a with d hd", #[
      {name := "zero", context := #["b : ℕ"], target := "0 + b = b + 0"},
      {name := "succ", context := #["b d : ℕ", "hd : d + b = b + d"], target := "d.succ + b = b + d.succ"}
    ]),
    ("induction b with d hd", #[
      {name := "zero", context := #["a : ℕ"], target := "a + 0 = 0 + a"},
      {name := "succ", context := #["a d : ℕ", "hd : a + d = d + a"], target := "a + d.succ = d.succ + a"}
    ])
  ]

end NNG.Addition
