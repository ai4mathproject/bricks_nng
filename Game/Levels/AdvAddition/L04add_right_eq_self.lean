import Game.Levels.AdvAddition.L03add_left_eq_self

namespace NNG.AdvAddition
open Lean4Bricks
open scoped NNG.CourseSyntax

def level04 : Level where
  id := "advaddition-4"
  title := "和等于左加数"
  sourceUrl := some (sourceLevel "AdvAddition" "L04add_right_eq_self")
  upstreamFile := some "L04add_right_eq_self"
  upstreamTitle := some "add_right_eq_self"
  prelude := Env.join [
    level03.prelude,
    Env.theoremFrom level03 "add_left_eq_self"
  ]
  challenge := challenge% (x y : ℕ) : x + y = x → y = 0 := by
    rw [add_comm]
    exact add_left_eq_self y x
  context := #["x y : ℕ"]
  intro := "现在已知 x + y = x，要确定的是 y。把它与上一关的 x + y = y 作个比较。"
  studyQuestion := [
    ("zh", "交换两个加数后，右边的 x 对应上一关公式里的哪一项？"),
    ("en", "The previous result concerns a sum equal to its right summand. How could you give this problem that form?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[choice "[add_comm]", choice "[add_zero]", choice "[zero_add]"],
    Bricks.nngExact #[choice "add_left_eq_self y x"]
  ]
  hints := #[
    help "stage" "交换加数后，先确认哪个字母对应上一关的左加数。" (some "text"),
    help "toolbox" "使用 add_left_eq_self 时，检查传入的两个参数是否与改写后的等式一致。" (some "focus"),
    onError "workspace" "交换加数后，先确认哪个字母对应上一关的左加数。" (some "text")
  ]
  conclusion := "交换两个加数，就能从“和等于右加数”的结论推出另一侧的结论。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.AdvAddition
