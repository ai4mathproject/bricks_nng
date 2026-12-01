import Game.Levels.LessOrEqual.L10le_one

namespace NNG.LessOrEqual
open Lean4Bricks
open scoped NNG.CourseSyntax

def level11 : Level where
  id := "less-or-equal-11"
  title := "不超过 2 的自然数"
  sourceUrl := some (sourceLevel "LessOrEqual" "L11le_two")
  upstreamFile := some "L11le_two"
  prelude := Env.join [
    level10.prelude,
    Env.theoremFrom level10 "le_one"
  ]
  challenge := challenge% (x : ℕ) (hx : x ≤ 2) : x = 0 ∨ x = 1 ∨ x = 2 := by
    cases x with y
    left
    rfl
    cases y with z
    right
    left
    rw [one_eq_succ_zero]
    rfl
    rw [two_eq_succ_one, one_eq_succ_zero] at hx ⊢
    have hy := le_of_succ_le_succ (succ z) (succ 0) hx
    have hz := le_of_succ_le_succ z 0 hy
    rw [le_zero z hz]
    right
    right
    rfl
  context := #["x : ℕ", "hx : x ≤ 2"]
  intro := "这次上界是 2。能否利用上一关关于上界 1 的结论，找齐 x 的所有可能值？"
  studyQuestion := [
    ("zh", "若 x 是后继，它的前一个数最多是多少？哪一关讨论过这个上界？"),
    ("en", "If x is a successor and x ≤ 2, what bound does that place on its predecessor?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.splitCases #[choice "x with y", choice "y with z"],
    Bricks.proveLeft,
    Bricks.proveRight,
    Bricks.rewriteAt #[
      choice "[one_eq_succ_zero]",
      choice "[two_eq_succ_one, one_eq_succ_zero] at hx ⊢",
      choice "[le_zero z hz]"
    ],
    Bricks.intermediate #[
      choice "hy := le_of_succ_le_succ (succ z) (succ 0) hx",
      choice "hz := le_of_succ_le_succ z 0 hy"
    ]
  ]
  hints := #[
    help "stage" "每消去一层共同的后继，上界就小 1。根据剩下的可能值选择目标中的分支。",
    help "toolbox" "可以先试试 cases x with y。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "若一个自然数不超过 2，它一定是 0、1、2 中的一个。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.LessOrEqual
