import Game.Levels.AdvAddition.L02add_left_cancel

namespace NNG.AdvAddition
open Lean4Bricks
open scoped NNG.CourseSyntax

def level03 : Level where
  id := "advaddition-3"
  title := "什么时候加上一个数会保持原值？"
  sourceUrl := some (sourceLevel "AdvAddition" "L03add_left_eq_self")
  upstreamFile := some "L03add_left_eq_self"
  upstreamTitle := some "add_left_eq_self"
  prelude := Env.join [
    level02.prelude,
    Env.theoremFrom level02 "add_left_cancel"
  ]
  challenge := challenge% (x y : ℕ) : x + y = y → x = 0 := by
    intro h
    nth_rewrite 2 [← zero_add y] at h
    apply add_right_cancel at h
    exact h
  context := #["x y : ℕ"]
  intro := "等式 x + y = y 表示加上 x 后，y 的值没有变化。怎样构造一个含有公共加数的等式？"
  studyQuestion := [
    ("zh", "怎样把右边的 y 写成一个以 y 为右加数的和？"),
    ("en", "Write the y on the right of the hypothesis as a sum. Which other summand would allow y to cancel?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[choice "[add_comm]", choice "[add_zero]", choice "[zero_add]"],
    Bricks.nngIntro #[choice "h"],
    {id := "nng-nth_rewrite", label := "改写指定位置", code := "nth_rewrite {arg}", args := some #[choice "2 [← zero_add y] at h"]},
    Bricks.nngApply #[choice "add_right_cancel at h"],
    Bricks.nngExact #[choice "h"]
  ]
  hints := #[
    help "stage" "假设里有两个 y，只需把等号右边的那个写成 0 + y。" (some "text"),
    help "toolbox" "若要分别处理相同的出现位置，可以使用 nth_rewrite 并指定位置。" (some "focus"),
    onError "workspace" "假设里有两个 y，只需把等号右边的那个写成 0 + y。" (some "text")
  ]
  conclusion := "自然数 x 满足 x + y = y 时，x 只能是 0。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.AdvAddition
