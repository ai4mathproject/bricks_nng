import Game.Levels.Implication.L01exact

namespace NNG.Implication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level08 : Level where
  id := "implication-8"
  title := "从相等和不等推出矛盾"
  sourceUrl := some (sourceLevel "Implication" "L08ne")
  upstreamFile := some "L08ne"
  upstreamTitle := some "≠"
  prelude := level01.prelude
  challenge := challenge% (x y : ℕ) (h1 : x = y) (h2 : x ≠ y) : False := by
    apply h2 at h1
    exact h1
  context := #["x y : ℕ", "h1 : x = y", "h2 : x ≠ y"]
  intro := "这里同时给出了 x = y 和 x ≠ y。目标 False 要求你从这些假设中推出矛盾。"
  studyQuestion := [
    ("zh", "把 x ≠ y 看成 x = y → False。你手上是否有这个箭头所需的前提？"),
    ("en", "Read x ≠ y as “given an equality x = y, derive False”. Do you have the equality it needs?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngExact #[choice "h1", choice "h2"],
    Bricks.nngApply #[choice "h2", choice "h2 at h1"]
  ]
  hints := #[
    help "stage" "找出证明 x = y 的假设，再找出能用这条等式推出 False 的假设。" (some "text"),
    help "toolbox" "把 h1 交给 h2，看看得到的命题是什么。" (some "focus"),
    onError "workspace" "找出证明 x = y 的假设，再找出能用这条等式推出 False 的假设。" (some "text")
  ]
  conclusion := "x ≠ y 表示 x = y → False。给出 x = y 的证明就能推出矛盾。"
  fixtures := {
    valid := #[
      "exact h2 h1"
    ]
    invalid := #["skip", "rfl"]
  }

end NNG.Implication
