import Game.Levels.Algorithm.L07succ_ne_succ

namespace NNG.Algorithm
open Lean4Bricks
open scoped NNG.CourseSyntax

def level08 : Level where
  id := "algorithm-8"
  title := "用算法判断自然数是否相等"
  sourceUrl := some (sourceLevel "Algorithm" "L08decide")
  upstreamFile := some "L08decide"
  prelude := Env.join [
    level07.prelude,
    Env.theoremFrom level07 "succ_ne_succ",
    Env.decidableEquality
  ]
  challenge := challenge% : (20 : ℕ) + 20 = 40 := by
    decide
  intro := "前面证明的性质可以组成判等算法。用它比较 20 + 20 和 40，Lean 能否给出这条等式的证明？"
  studyQuestion := [
    ("zh", "计算等号两边后，判等算法要比较哪两个自然数？"),
    ("en", "All the numbers here are concrete. Which two computed results should the equality decision procedure compare?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.byDecision,
    Bricks.sortAddition
  ]
  hints := #[
    help "stage" "这里的两个式子都有确定的数值，可以让 decide 使用本章的自然数判等算法。",
    help "toolbox" "可以先试试 decide。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "decide 计算了这个等式的判定结果，并给出了 Lean 可以核验的证明。"
  tacticExamples := #[
    tacticStep "decide" #[]
      "两个具体数的相等性可以计算。`decide` 用本课程的相等判定得到证明。"
      "Equality of these two concrete numbers is computable. `decide` uses the course’s equality decision procedure."
  ]
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.Algorithm
