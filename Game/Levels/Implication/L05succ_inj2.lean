import Game.Levels.Implication.L01exact

namespace NNG.Implication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level05 : Level where
  id := "implication-5"
  title := "从结论倒推"
  sourceUrl := some (sourceLevel "Implication" "L05succ_inj2")
  upstreamFile := some "L05succ_inj2"
  upstreamTitle := some "Arguing backwards"
  prelude := level01.prelude
  challenge := challenge% (x : ℕ) (h : x + 1 = 4) : x = 3 := by
    apply succ_inj
    rw [succ_eq_add_one]
    rw [← four_eq_succ_three]
    exact h
  context := #["x : ℕ", "h : x + 1 = 4"]
  intro := "仍然要证 x = 3。这次从目标出发，想一想它是哪条定理的结论。"
  studyQuestion := [
    ("zh", "哪条定理能从两个后继相等推出原数相等？它会留下什么目标？"),
    ("en", "Which fact turns equality of successors into equality of their inputs? What premise would it leave?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngExact #[choice "h"],
    Bricks.nngApply #[choice "succ_inj at h", choice "succ_inj"],
    Bricks.nngRewrite #[
      choice "[four_eq_succ_three]",
      choice "[succ_eq_add_one]",
      choice "[← four_eq_succ_three]"
    ]
  ]
  hints := #[
    help "stage" "比较 succ_inj 的结论和当前目标，看看它的前提成了哪一条等式。" (some "text"),
    help "toolbox" "把新目标与 h 对照，找出还需要改写的部分。" (some "focus"),
    onError "workspace" "比较 succ_inj 的结论和当前目标，看看它的前提成了哪一条等式。" (some "text")
  ]
  conclusion := "apply 可以从定理的结论倒推，把目标换成需要证明的前提。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Implication
