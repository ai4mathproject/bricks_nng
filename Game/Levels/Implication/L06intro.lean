import Game.Levels.Implication.L01exact

namespace NNG.Implication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level06 : Level where
  id := "implication-6"
  title := "引入蕴含的前提"
  sourceUrl := some (sourceLevel "Implication" "L06intro")
  upstreamFile := some "L06intro"
  upstreamTitle := some "intro"
  prelude := level01.prelude
  challenge := challenge% (x : ℕ) : x = 37 → x = 37 := by
    intro h
    exact h
  context := #["x : ℕ"]
  intro := "要证明 P → Q，可以先假设 P 成立，再证明 Q。这里箭头两边恰好是同一个等式。"
  studyQuestion := [
    ("zh", "暂时承认箭头左边的等式后，还需要证明哪条等式？"),
    ("en", "To prove “if … then …”, which part may you first assume?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngIntro #[choice "h"],
    Bricks.nngExact #[choice "h"]
  ]
  hints := #[
    help "stage" "读出箭头两边的命题，看看前提能否直接用作结论。" (some "text"),
    help "toolbox" "用 intro 给前提起名，再比较这个新假设与目标。" (some "focus"),
    onError "workspace" "读出箭头两边的命题，看看前提能否直接用作结论。" (some "text")
  ]
  conclusion := "用 intro 引入的假设只在当前证明分支中有效。"
  tacticExamples := #[
    tacticStep "intro h" #["x = 37"]
      "目标中箭头左边的命题进入假设栏，名字是 `h`。箭头右边成为新目标。"
      "The premise moves into the context under the name `h`. The conclusion of the implication becomes the target."
  ]
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Implication
