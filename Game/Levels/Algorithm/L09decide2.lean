import Game.Levels.Algorithm.L08decide

namespace NNG.Algorithm
open Lean4Bricks
open scoped NNG.CourseSyntax

def level09 : Level where
  id := "algorithm-9"
  title := "用算法证明两个数不相等"
  sourceUrl := some (sourceLevel "Algorithm" "L09decide2")
  upstreamFile := some "L09decide2"
  prelude := level08.prelude
  challenge := challenge% : (2 : ℕ) + 2 ≠ 5 := by
    decide
  intro := "同一个判等算法也能帮助证明两个具体的数不相等。最后试试 2 + 2 ≠ 5。"
  studyQuestion := [
    ("zh", "算出 2 + 2 后再和 5 比较。怎样的判等结果能支持目标中的 ≠？"),
    ("en", "Compute the sum and compare it with 5. How does that equality test support the disequality?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.byDecision,
    Bricks.sortAddition
  ]
  hints := #[
    help "stage" "decide 会计算整个可判定命题的真假。这里的目标含有 ≠，注意它与等于号的区别。",
    help "toolbox" "可以先试试 decide。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "判等算法分得清相等和不相等。decide 因而既能证明 20 + 20 = 40，也能证明 2 + 2 ≠ 5。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.Algorithm
