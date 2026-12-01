import Game.Levels.AdvAddition.L05add_right_eq_zero

namespace NNG.AdvAddition
open Lean4Bricks
open scoped NNG.CourseSyntax

def level06 : Level where
  id := "advaddition-6"
  title := "和为零时的右加数"
  sourceUrl := some (sourceLevel "AdvAddition" "L06add_left_eq_zero")
  upstreamFile := some "L06add_left_eq_zero"
  upstreamTitle := some "add_left_eq_zero"
  prelude := Env.join [
    level05.prelude,
    Env.theoremFrom level05 "add_right_eq_zero"
  ]
  challenge := challenge% (a b : ℕ) : a + b = 0 → b = 0 := by
    rw [add_comm]
    exact add_right_eq_zero b a
  context := #["a b : ℕ"]
  intro := "既然已经知道和为零时左加数为零，怎样把这个结论用在右加数 b 上？"
  studyQuestion := [
    ("zh", "想用上一关的定理证明 b = 0，需要先把 b 放到和的哪一侧？"),
    ("en", "The last result recovers the left summand from a sum equal to zero. How can you put b in that position?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[choice "[add_comm]", choice "[add_zero]", choice "[zero_add]"],
    Bricks.nngExact #[choice "add_right_eq_zero b a"]
  ]
  hints := #[
    help "stage" "把 a + b 写成 b + a，再看要证明的加数位于哪一边。" (some "text"),
    help "toolbox" "使用 add_right_eq_zero 时，按当前等式的次序填写两个加数。" (some "focus"),
    onError "workspace" "把 a + b 写成 b + a，再看要证明的加数位于哪一边。" (some "text")
  ]
  conclusion := "自然数之和为零时，两个加数都必须为零。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.AdvAddition
