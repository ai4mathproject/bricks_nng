import Game.Bricks
import Game.Environment

namespace NNG.Tutorial
open Lean4Bricks
open scoped NNG.CourseSyntax

def level03 : Level where
  id := "tutorial-3"
  title := "零、后继和数字"
  sourceUrl := some (sourceLevel "Tutorial" "L03two_eq_ss0")
  prelude := Env.join [
    Env.naturals,
    Env.numerals,
    Env.tutorialTactics
  ]
  challenge := challenge% : (2 : ℕ) = succ (succ 0) := by
    rw [two_eq_succ_one]
    rw [one_eq_succ_zero]
    rfl
  statement := "2 = succ (succ 0)"
  context := #["succ : ℕ → ℕ"]
  intro := "succ n 表示自然数 n 的下一个数，读作 n 的后继。这一关要把 2 写成从 0 连取两次后继的形式。"
  studyQuestion := [
    ("zh", "看可用的等式。哪一条能把等号左边的 2 写成另一个数的后继？"),
    ("en", "Starting from 2 on the left, which equality writes it as the successor of another number?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteRule #[
      choice "two_eq_succ_one" "2 = succ 1",
      choice "one_eq_succ_zero" "1 = succ 0",
      choice "three_eq_succ_two" "3 = succ 2",
      choice "four_eq_succ_three" "4 = succ 3"
    ]
  ]
  hints := #[
    help "stage" "从目标左边的 2 出发，哪条已知等式的左边正好是 2？",
    help "toolbox" "用 2 = succ 1 改写一次。现在 succ 里面是哪一个数？",
    help "workspace" "把里面的 1 写成 succ 0，再比较等号两边。",
    onError "workspace" "若 Lean 找不到要改写的式子，看看这条等式的左边是否还在当前目标里。"
  ]
  conclusion := "先把 2 写成 succ 1，再把其中的 1 写成 succ 0，就得到了 succ (succ 0)。"
  fixtures := {
    valid := #[
      "rw [two_eq_succ_one, one_eq_succ_zero]\nrfl",
      "exact two_eq_succ_one.trans (congrArg succ one_eq_succ_zero)"
    ]
    invalid := #["rfl", "rw [three_eq_succ_two]", "rw [two_eq_succ_one]\nrfl"]
  }

end NNG.Tutorial
