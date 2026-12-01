import Game.Levels.LessOrEqual.L01le_refl

namespace NNG.LessOrEqual
open Lean4Bricks
open scoped NNG.CourseSyntax

def level02 : Level where
  id := "less-or-equal-2"
  title := "零不大于任何自然数"
  sourceUrl := some (sourceLevel "LessOrEqual" "L02zero_le")
  upstreamFile := some "L02zero_le"
  prelude := Env.join [
    level01.prelude,
    Env.theoremFrom level01 "le_refl"
  ]
  challenge := challenge% (x : ℕ) : 0 ≤ x := by
    use x
    rw [zero_add]
    rfl
  context := #["x : ℕ"]
  intro := "证明 0 ≤ x，需要找一个自然数 d，让 x = 0 + d。想一想从 0 到 x 要增加多少。"
  studyQuestion := [
    ("zh", "给 0 加上多少能得到 5？把 5 换成任意的 x 呢？"),
    ("en", "For 0 ≤ x, you need a difference d with 0 + d = x. Which d fits?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.witness #[choice "x", choice "0"],
    Bricks.rewriteAt #[choice "[zero_add]", choice "[add_zero]"]
  ]
  hints := #[
    help "stage" "给出 d 后，留意等式中的零在加号哪一侧。",
    help "toolbox" "可以先试试 use x。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "从 0 加上 x 就得到 x，因此 0 ≤ x 对每个自然数都成立。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.LessOrEqual
