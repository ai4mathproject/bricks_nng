import Game.Levels.Addition.L04add_assoc

namespace NNG.Addition
open Lean4Bricks
open scoped NNG.CourseSyntax

def level05 : Level where
  id := "addition-5"
  title := "交换后两个加数"
  sourceUrl := some (sourceLevel "Addition" "L05add_right_comm")
  prelude := Env.join [
    level04.prelude,
    Env.theoremFrom level04 "add_assoc"
  ]
  challenge := challenge% (a b c : ℕ) : a + b + c = a + c + b := by
    rw [add_assoc]
    rw [add_comm b]
    rw [add_assoc]
    rfl
  context := #["a b c : ℕ"]
  intro := "怎样保持 a 的位置，只交换 b 和 c？这里可以把加法结合律和交换律配合起来用。"
  studyQuestion := [
    ("zh", "想只交换 b 和 c，应该先把哪两个数括在一起？"),
    ("en", "You only want to exchange b and c. How could you move the parentheses to make them one sum?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteRule #[
      choice "add_zero",
      choice "add_succ",
      choice "zero_add",
      choice "succ_add",
      choice "add_comm",
      choice "add_assoc",
      choice "add_comm b"
    ],
    Bricks.inductOn #[choice "a", choice "b", choice "c"]
  ]
  hints := #[
    help "stage" "先调整括号，再把 add_comm 用在括号里的两个数上。" (some "text"),
    help "toolbox" "可以先试试 rw [add_assoc]。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "先用结合律把 b 和 c 括在一起，就能只交换这一对加数。"
  fixtures := {
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction a with d hd", #[
      {name := "zero", context := #["b c : ℕ"], target := "0 + b + c = 0 + c + b"},
      {name := "succ", context := #["b c d : ℕ", "hd : d + b + c = d + c + b"], target := "d.succ + b + c = d.succ + c + b"}
    ]),
    ("induction b with d hd", #[
      {name := "zero", context := #["a c : ℕ"], target := "a + 0 + c = a + c + 0"},
      {name := "succ", context := #["a c d : ℕ", "hd : a + d + c = a + c + d"], target := "a + d.succ + c = a + c + d.succ"}
    ]),
    ("induction c with d hd", #[
      {name := "zero", context := #["a b : ℕ"], target := "a + b + 0 = a + 0 + b"},
      {name := "succ", context := #["a b d : ℕ", "hd : a + b + d = a + d + b"], target := "a + b + d.succ = a + d.succ + b"}
    ])
  ]

end NNG.Addition
