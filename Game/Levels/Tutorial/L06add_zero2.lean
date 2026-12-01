import Game.Levels.Tutorial.L05add_zero

namespace NNG.Tutorial
open Lean4Bricks
open scoped NNG.CourseSyntax

def level06 : Level where
  id := "tutorial-6"
  title := "指定改写的对象"
  sourceUrl := some (sourceLevel "Tutorial" "L06add_zero2")
  prelude := level05.prelude
  challenge := challenge% (a b c : ℕ) : a + (b + 0) + (c + 0) = a + b + c := by
    rw [add_zero c]
    rw [add_zero b]
    rfl
  context := #["a b c : ℕ", "add_zero n : n + 0 = n"]
  intro := "上一关可以先改写 b + 0。这次试试先改写 c + 0。既可以指定定理的参数，也可以从匹配列表中选位置。"
  studyQuestion := [
    ("zh", "add_zero 的参数是要与零相加的数。想先改写 c + 0，应当填哪个数？"),
    ("en", "To remove the zero after c first, which number should you give to add_zero?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteRule #[
      choice "add_zero c" "c + 0 → c",
      choice "add_zero b" "b + 0 → b",
      choice "add_zero a" "a + 0 → a",
      choice "add_zero" "a + 0 = a"
    ]
  ]
  hints := #[
    help "toolbox" "在匹配列表中找 c + 0 → c，也可以在代码里给 add_zero 传入 c。",
    help "workspace" "改写 c + 0 后，比较两边，找出剩下的差别。",
    onError "stage" "目标中出现了 b + 0 和 c + 0。核对你指定的加数是否与要改写的位置一致。"
  ]
  conclusion := "add_zero c 表示 c + 0 = c。若目标中同一个式子出现多次，还可以单独指定其中一次。"
  fixtures := {
    valid := #[
      "rw [add_zero b, add_zero c]\nrfl"
    ]
    invalid := #["rw [add_zero a]", "rw [add_zero c]\nrfl"]
  }

end NNG.Tutorial
