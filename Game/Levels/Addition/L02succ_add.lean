import Game.Levels.Addition.L01zero_add

namespace NNG.Addition
open Lean4Bricks
open scoped NNG.CourseSyntax

def level02 : Level where
  id := "addition-2"
  title := "后继数作左加数"
  sourceUrl := some (sourceLevel "Addition" "L02succ_add")
  prelude := Env.join [
    level01.prelude,
    "",
    Env.theoremFrom level01 "zero_add"
  ]
  challenge := challenge% (a b : ℕ) : succ a + b = succ (a + b) := by
    induction b with d hd
    rw [add_zero]
    rw [add_zero]
    rfl
    rw [add_succ]
    rw [add_succ]
    rw [hd]
    rfl
  context := #["a b : ℕ"]
  intro := "加法的定义规定了右加数是后继时怎样计算。这里后继在左边，我们要证明 succ a + b 也是某个和的后继。"
  studyQuestion := [
    ("zh", "要按加法定义展开 succ a + b，应该先考虑 a 的取值还是 b 的取值？"),
    ("en", "Which variable, a or b, occurs in the argument on which addition recurses?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteRule #[choice "add_zero", choice "add_succ", choice "zero_add", choice "hd"],
    Bricks.inductOn #[choice "a", choice "b"]
  ]
  hints := #[
    help "stage" "按 b 归纳。零分支和后继分支分别对应加法的哪条定义？" (some "text"),
    help "toolbox" "可以先试试 induction b with d hd。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "add_succ 用于右加数，succ_add 用于左加数。两条规则都能把和写成一个后继。"
  fixtures := {
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction a with d hd", #[
      {name := "zero", context := #["b : ℕ"], target := "succ 0 + b = (0 + b).succ"},
      {name := "succ", context := #["b d : ℕ", "hd : d.succ + b = (d + b).succ"], target := "d.succ.succ + b = (d.succ + b).succ"}
    ]),
    ("induction b with d hd", #[
      {name := "zero", context := #["a : ℕ"], target := "a.succ + 0 = (a + 0).succ"},
      {name := "succ", context := #["a d : ℕ", "hd : a.succ + d = (a + d).succ"], target := "a.succ + d.succ = (a + d.succ).succ"}
    ])
  ]

end NNG.Addition
