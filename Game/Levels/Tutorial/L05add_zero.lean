import Game.Levels.Tutorial.L02rw

namespace NNG.Tutorial
open Lean4Bricks
open scoped NNG.CourseSyntax

def level05 : Level where
  id := "tutorial-5"
  title := "加上零"
  sourceUrl := some (sourceLevel "Tutorial" "L05add_zero")
  prelude := Env.join [
    level02.prelude,
    Env.numerals,
    Env.arithmeticLaws,
    Env.tutorialTactics
  ]
  challenge := challenge% (a b c : ℕ) : a + (b + 0) + (c + 0) = a + b + c := by
    rw [add_zero]
    rw [add_zero]
    rfl
  context := #["a b c : ℕ", "add_zero n : n + 0 = n"]
  intro := "目标左边有两处「加零」。add_zero 说的是任意自然数加零都等于它自己，所以它可以用在不同的加数上。"
  studyQuestion := [
    ("zh", "目标中哪两处符合 n + 0 的形式？它们的 n 分别是什么？"),
    ("en", "Find each occurrence of “a number plus zero”. Which number fills the slot each time?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteRule #[choice "add_zero" "a + 0 = a"]
  ]
  hints := #[
    help "stage" "从左边读目标，先遇到的是 b + 0。",
    help "workspace" "用一次 add_zero 后，看看还剩哪一处加零。",
    onError "workspace" "一次改写会先确定 n 的值。用在 b 上之后，还需要处理 c + 0。"
  ]
  conclusion := "这两次用的是同一条定理，第一次和第二次匹配到了不同的数。"
  fixtures := {
    valid := #[
      "rw [add_zero c, add_zero b]\nrfl"
    ]
    invalid := #["rfl", "rw [add_zero]\nrfl"]
  }

end NNG.Tutorial
