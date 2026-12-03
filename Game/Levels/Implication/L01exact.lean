import Game.Levels.Addition.L05add_right_comm

namespace NNG.Implication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level01 : Level where
  id := "implication-1"
  title := "直接使用假设"
  sourceUrl := some (sourceLevel "Implication" "L01exact")
  upstreamFile := some "L01exact"
  upstreamTitle := some "The `exact` tactic"
  prelude := Env.join [
    Addition.level05.prelude,
    Env.theoremFrom Addition.level05 "add_right_comm",
    Env.implicationTools
  ]
  challenge := challenge% (x y z : ℕ) (h1 : x + y = 37) (h2 : 3 * x + z = 42) : x + y = 37 := by
    exact h1
  context := #["x y z : ℕ", "h1 : x + y = 37", "h2 : 3 * x + z = 42"]
  intro := "有时需要证明的结论已经是已知条件。这里有两个等式，哪一个恰好就是目标？"
  studyQuestion := [
    ("zh", "把目标与两条假设逐一对照。哪一条说的正是你要证明的事？"),
    ("en", "Which assumption has exactly the type written as the goal?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngExact #[choice "h1", choice "h2"]
  ]
  hints := #[
    help "stage" "先比较两个等式的左右两边，再看相应假设的名字。" (some "text"),
    help "toolbox" "选「恰好就是」时，填入你要引用的假设名。" (some "focus"),
    onError "workspace" "先比较两个等式的左右两边，再看相应假设的名字。" (some "text")
  ]
  conclusion := "只要一个假设所陈述的命题与目标一致，就可以把这个假设交给 exact。"
  tacticExamples := #[
    tacticStep "exact h1" #[]
      "`h1` 右边的类型与目标逐字吻合。`exact` 把这个证明交给 Lean。"
      "The type after `h1` matches the goal. `exact` supplies that evidence to Lean."
  ]
  fixtures := {
    invalid := #["skip", "rfl", "exact h2"]
  }

end NNG.Implication
