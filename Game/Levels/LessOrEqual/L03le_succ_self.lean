import Game.Levels.LessOrEqual.L02zero_le

namespace NNG.LessOrEqual
open Lean4Bricks
open scoped NNG.CourseSyntax

def level03 : Level where
  id := "less-or-equal-3"
  title := "每个自然数都不大于它的后继"
  sourceUrl := some (sourceLevel "LessOrEqual" "L03le_succ_self")
  upstreamFile := some "L03le_succ_self"
  prelude := Env.join [
    level02.prelude,
    Env.theoremFrom level02 "zero_le"
  ]
  challenge := challenge% (x : ℕ) : x ≤ succ x := by
    use 1
    rw [succ_eq_add_one]
    rfl
  context := #["x : ℕ"]
  intro := "这次要比较 x 和 succ x。试着把“下一个数”写成从 x 增加一段距离得到的数。"
  studyQuestion := [
    ("zh", "从 x 到 succ x，要加上多少？"),
    ("en", "Which difference takes x to its successor?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.witness #[choice "1", choice "0", choice "x"],
    Bricks.rewriteAt #[choice "[succ_eq_add_one]"]
  ]
  hints := #[
    help "stage" "在定义要求的等式里，一边是后继，另一边是加法。哪条定理联系了这两种写法？",
    help "toolbox" "可以先试试 use 1。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "从 x 到 succ x 的差值是 1，所以 x ≤ succ x。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.LessOrEqual
