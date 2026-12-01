import Game.Levels.Addition.L03add_comm

namespace NNG.Addition
open Lean4Bricks
open scoped NNG.CourseSyntax

def level04 : Level where
  id := "addition-4"
  title := "加法结合律"
  sourceUrl := some (sourceLevel "Addition" "L04add_assoc")
  prelude := Env.join [
    level03.prelude,
    Env.theoremFrom level03 "add_comm"
  ]
  challenge := challenge% (a b c : ℕ) : a + b + c = a + (b + c) := by
    induction c with d hd
    rw [add_zero]
    rw [add_zero]
    rfl
    rw [add_succ]
    rw [add_succ]
    rw [hd]
    rw [add_succ]
    rfl
  context := #["a b c : ℕ"]
  intro := "把三个数相加，可以先加前两个，也可以先加后两个。两种写法中，加数的顺序完全相同。"
  studyQuestion := [
    ("zh", "把 c 写成 succ d 后，两边各能展开哪一处加法？能从中找出关于 d 的等式吗？"),
    ("en", "If c is a successor, how can each bracketing of the sum take one computation step?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteRule #[
      choice "add_zero",
      choice "add_succ",
      choice "zero_add",
      choice "succ_add",
      choice "add_comm",
      choice "hd"
    ],
    Bricks.inductOn #[choice "a", choice "b", choice "c"]
  ]
  hints := #[
    help "stage" "对 c 归纳。在后继分支中用 add_succ 展开两边，直到出现归纳假设里的等式。" (some "text"),
    help "toolbox" "可以先试试 induction c with d hd。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "add_assoc 改变的是先算哪一对加数，三个加数的顺序不变。"
  fixtures := {
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction a with d hd", #[
      {name := "zero", context := #["b c : ℕ"], target := "0 + b + c = 0 + (b + c)"},
      {name := "succ", context := #["b c d : ℕ", "hd : d + b + c = d + (b + c)"], target := "d.succ + b + c = d.succ + (b + c)"}
    ]),
    ("induction b with d hd", #[
      {name := "zero", context := #["a c : ℕ"], target := "a + 0 + c = a + (0 + c)"},
      {name := "succ", context := #["a c d : ℕ", "hd : a + d + c = a + (d + c)"], target := "a + d.succ + c = a + (d.succ + c)"}
    ]),
    ("induction c with d hd", #[
      {name := "zero", context := #["a b : ℕ"], target := "a + b + 0 = a + (b + 0)"},
      {name := "succ", context := #["a b d : ℕ", "hd : a + b + d = a + (b + d)"], target := "a + b + d.succ = a + (b + d.succ)"}
    ])
  ]

end NNG.Addition
