import Game.Levels.Implication.L01exact

namespace NNG.Implication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level03 : Level where
  id := "implication-3"
  title := "用蕴含推出结论"
  sourceUrl := some (sourceLevel "Implication" "L03apply")
  upstreamFile := some "L03apply"
  upstreamTitle := some "The `apply` tactic."
  prelude := level01.prelude
  challenge := challenge% (x y : ℕ) (h1 : x = 37) (h2 : x = 37 → y = 42) : y = 42 := by
    apply h2 at h1
    exact h1
  context := #["x y : ℕ", "h1 : x = 37", "h2 : x = 37 → y = 42"]
  intro := "h2 表示一条「如果……那么……」的推理。要使用它，需要先找到前提的证明。"
  studyQuestion := [
    ("zh", "哪条假设写成了 P → Q 的形式？另一条假设能提供它的前提吗？"),
    ("en", "Which assumption is an implication? Do you already have the input it requires?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngExact #[choice "h1", choice "h2"],
    Bricks.nngApply #[choice "h2", choice "h2 at h1"]
  ]
  hints := #[
    help "stage" "箭头的左边是前提，右边是从前提能推出的结论。" (some "text"),
    help "toolbox" "把 h2 用在 h1 上，再看 h1 现在证明的命题。" (some "focus"),
    onError "workspace" "箭头的左边是前提，右边是从前提能推出的结论。" (some "text")
  ]
  conclusion := "若 h1 证明了 h2 所需的前提，h2 h1 就是其结论的证明。"
  fixtures := {
    valid := #[
      "exact h2 h1"
    ]
    invalid := #["skip", "rfl"]
  }

end NNG.Implication
