import Game.Levels.Implication.L01exact

namespace NNG.Implication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level02 : Level where
  id := "implication-2"
  title := "在假设中改写"
  sourceUrl := some (sourceLevel "Implication" "L02exact2")
  upstreamFile := some "L02exact2"
  upstreamTitle := some "`exact` practice."
  prelude := level01.prelude
  challenge := challenge% (x y : ℕ) (h : 0 + x = 0 + y + 2) : x = y + 2 := by
    rw [zero_add] at h
    rw [zero_add] at h
    exact h
  context := #["x y : ℕ", "h : 0 + x = 0 + y + 2"]
  intro := "看看 h 与目标之间的差别。这次要化简的是假设中的式子。"
  studyQuestion := [
    ("zh", "比较 h 与目标，哪些位置多了一个与零相加的式子？"),
    ("en", "The goal has no leading zeros. Where do the zeros that can be simplified actually appear?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngExact #[choice "h"],
    Bricks.nngRewrite #[choice "[zero_add]", choice "[zero_add] at h"]
  ]
  hints := #[
    help "stage" "h 的两边都含有形如 0 + a 的式子。想一想应该在哪一条假设里使用 zero_add。" (some "text"),
    help "toolbox" "改写完一次后，读一遍更新后的 h，看看它是否已经与目标相同。" (some "focus"),
    onError "workspace" "h 的两边都含有形如 0 + a 的式子。想一想应该在哪一条假设里使用 zero_add。" (some "text")
  ]
  conclusion := "在改写命令末尾加上 at h，Lean 就会在假设 h 中进行替换。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Implication
