import Game.Levels.Tutorial.L05add_zero

namespace NNG.Tutorial
open Lean4Bricks
open scoped NNG.CourseSyntax

def level07 : Level where
  id := "tutorial-7"
  title := "后继就是加一"
  sourceUrl := some (sourceLevel "Tutorial" "L07add_succ")
  prelude := level05.prelude
  challenge := challenge% (n : ℕ) : succ n = n + 1 := by
    rw [one_eq_succ_zero]
    rw [add_succ]
    rw [add_zero]
    rfl
  context := #["n : ℕ", "add_succ a b : a + succ b = succ (a + b)"]
  intro := "succ n 和 n + 1 是同一个数。这一关从加法的定义出发，证明这两种写法相等。"
  studyQuestion := [
    ("zh", "加法对右边的数递归。把 n + 1 中的 1 写成后继，会得到什么式子？"),
    ("en", "Addition recurses on its right argument. How could you write the 1 on the right as a successor?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteRule #[
      choice "one_eq_succ_zero" "1 = succ 0",
      choice "add_succ" "a + succ b = succ (a + b)",
      choice "add_zero" "a + 0 = a"
    ]
  ]
  hints := #[
    help "stage" "先把右加数 1 写成 succ 0，看看哪条加法规则适用。",
    help "toolbox" "用 add_succ 展开加法后，看看 succ 里面的加法能否化简。",
    onError "workspace" "add_succ 寻找形如 a + succ b 的式子。当前右加数已经写成后继了吗？"
  ]
  conclusion := "1 是 0 的后继，所以 n + 1 等于 succ (n + 0)，也就是 succ n。"
  fixtures := {
    valid := #[
      "rw [one_eq_succ_zero, add_succ, add_zero]\nrfl"
    ]
    invalid := #["rfl", "rw [one_eq_succ_zero]\nrfl"]
  }

end NNG.Tutorial
