import Game.Levels.Tutorial.L03two_eq_ss0

namespace NNG.Tutorial
open Lean4Bricks
open scoped NNG.CourseSyntax

def level04 : Level where
  id := "tutorial-4"
  title := "反向使用等式"
  sourceUrl := some (sourceLevel "Tutorial" "L04rw_backwards")
  prelude := level03.prelude
  challenge := challenge% : (2 : ℕ) = succ (succ 0) := by
    rw [← one_eq_succ_zero]
    rw [← two_eq_succ_one]
    rfl
  statement := "2 = succ (succ 0)"
  context := #["succ : ℕ → ℕ"]
  intro := "还是上一关的等式。这次从目标右边开始，把后继写成数字。规则名前的 ← 表示反向使用这条等式。"
  studyQuestion := [
    ("zh", "在目标右边，最里面的 succ 0 是哪个数？哪条等式把这两种写法联系起来？"),
    ("en", "Start on the right this time. Which numeral names the innermost expression succ 0?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteRule #[
      choice "← one_eq_succ_zero" "1 = succ 0",
      choice "← two_eq_succ_one" "2 = succ 1",
      choice "← three_eq_succ_two" "3 = succ 2",
      choice "← four_eq_succ_three" "4 = succ 3",
      choice "two_eq_succ_one" "2 = succ 1",
      choice "one_eq_succ_zero" "1 = succ 0",
      choice "three_eq_succ_two" "3 = succ 2",
      choice "four_eq_succ_three" "4 = succ 3"
    ]
  ]
  hints := #[
    help "stage" "先找一条右边正好是 succ 0 的等式。",
    help "toolbox" "反向使用规则时，Lean 在目标里寻找这条等式的右边。",
    onError "workspace" "把所选等式的两边与目标中的式子对照，再决定要不要加 ←。"
  ]
  conclusion := "同一条等式可以展开数字，也可以把后继写回数字。使用前先看要替换的是哪一边。"
  fixtures := {
    valid := #[
      "rw [two_eq_succ_one, one_eq_succ_zero]\nrfl"
    ]
    invalid := #["rfl", "rw [← one_eq_succ_zero]\nrfl"]
  }

end NNG.Tutorial
