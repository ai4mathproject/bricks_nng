import Game.Levels.Tutorial.L02rw

namespace NNG.Tutorial
open Lean4Bricks
open scoped NNG.CourseSyntax

def level08 : Level where
  id := "tutorial-8"
  title := "证明 2 + 2 = 4"
  sourceUrl := some (sourceLevel "Tutorial" "L08twoaddtwo")
  prelude := Env.join [
    level02.prelude,
    Env.numerals,
    Env.arithmeticLaws,
    Env.succEqAddOne,
    Env.tutorialTactics
  ]
  challenge := challenge% : (2 : ℕ) + 2 = 4 := by
    nth_rewrite 2 [two_eq_succ_one]
    rw [add_succ]
    rw [one_eq_succ_zero]
    rw [add_succ]
    rw [add_zero]
    rw [four_eq_succ_three]
    rw [three_eq_succ_two]
    rfl
  statement := "2 + 2 = 4"
  context := #["add_zero n : n + 0 = n", "add_succ a b : a + succ b = succ (a + b)"]
  intro := "现在可以用加法的递归规则解释为什么 2 + 2 = 4。左边有两个 2，先想想加法的定义需要展开哪一个。"
  studyQuestion := [
    ("zh", "在 2 + 2 中，展开哪一个 2 能让加法按定义计算？"),
    ("en", "Which of the two copies of 2 determines whether the definition of addition can take a step?")
  ]
  blocks := #[
    Bricks.reflexivity,
    {id := "rewrite-second-two", label := "改写指定位置", code := "nth_rewrite 2 [{arg}]",
      args := some #[choice "two_eq_succ_one", choice "one_eq_succ_zero", choice "four_eq_succ_three", choice "← two_eq_succ_one", choice "← one_eq_succ_zero", choice "← four_eq_succ_three"]},
    Bricks.rewriteRule #[
      choice "add_succ" "a + succ b = succ (a + b)",
      choice "add_zero" "a + 0 = a",
      choice "one_eq_succ_zero" "1 = succ 0",
      choice "two_eq_succ_one" "2 = succ 1",
      choice "three_eq_succ_two" "3 = succ 2",
      choice "four_eq_succ_three" "4 = succ 3",
      choice "← one_eq_succ_zero" "1 = succ 0",
      choice "← two_eq_succ_one" "2 = succ 1",
      choice "← three_eq_succ_two" "3 = succ 2",
      choice "← four_eq_succ_three" "4 = succ 3"
    ]
  ]
  hints := #[
    help "toolbox" "用「改写指定位置」选择 two_eq_succ_one，再选第 2 处。",
    help "workspace" "右加数写成后继后，使用 add_succ，看看里面又出现了哪道加法。",
    help "stage" "把两边都写成后继的形式，再比较里面的数。",
    onError "stage" "如果左边还含有加法，看一看右加数能否写成零或后继。"
  ]
  conclusion := "用零、后继和加法的定义就算出了 2 + 2。接下来会用归纳法证明对任意自然数都成立的等式。"
  tacticExamples := #[
    tacticStep "nth_rewrite 2 [two_eq_succ_one]" #["2 + succ 1 = 4"]
      "从 1 开始数匹配的位置。第 2 个 `2` 是右加数，只有它变成 `succ 1`。"
      "Count matching occurrences from one. The second `2` is the right addend, so only it becomes `succ 1`."
  ]
  fixtures := {
    valid := #[
      "nth_rewrite 2 [two_eq_succ_one]\nrw [add_succ, one_eq_succ_zero, add_succ, add_zero, ← three_eq_succ_two, ← four_eq_succ_three]\nrfl"
    ]
    invalid := #["rfl", "nth_rewrite 2 [two_eq_succ_one]\nrfl"]
  }

end NNG.Tutorial
