import Game.Levels.AdvAddition.L04add_right_eq_self

namespace NNG.AdvAddition
open Lean4Bricks
open scoped NNG.CourseSyntax

def level05 : Level where
  id := "advaddition-5"
  title := "和为零时的左加数"
  sourceUrl := some (sourceLevel "AdvAddition" "L05add_right_eq_zero")
  upstreamFile := some "L05add_right_eq_zero"
  upstreamTitle := some "add_right_eq_zero"
  prelude := Env.join [
    level04.prelude,
    Env.theoremFrom level04 "add_right_eq_self"
  ]
  challenge := challenge% (a b : ℕ) : a + b = 0 → a = 0 := by
    cases b with d
    intro h
    rw [add_zero] at h
    exact h
    intro h
    rw [add_succ] at h
    apply succ_ne_zero at h
    cases h
  context := #["a b : ℕ"]
  intro := "若 a + b = 0，要证明 a = 0。试着分开考虑 b 是零和 b 是后继的情形。"
  studyQuestion := [
    ("zh", "若 b 是一个后继，a + b 按定义展开后会是什么形状？"),
    ("en", "The number b is either zero or a successor. In which case is it impossible for a + b to be zero?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[
      choice "[add_comm]",
      choice "[add_zero]",
      choice "[zero_add]",
      choice "[add_zero] at h",
      choice "[add_succ] at h"
    ],
    {id := "nng-cases", label := "分类讨论", code := "cases {arg}", args := some #[choice "b with d", choice "h"]},
    Bricks.nngIntro #[choice "h"],
    Bricks.nngExact #[choice "h"],
    Bricks.nngApply #[choice "succ_ne_zero at h"]
  ]
  hints := #[
    help "stage" "b 为零时可以化简加法。b 为后继时，假设会给出一个后继等于零的等式。" (some "text"),
    help "toolbox" "用 cases b with d 分成两种情况，再分别检查假设 h。" (some "focus"),
    onError "workspace" "b 为零时可以化简加法。b 为后继时，假设会给出一个后继等于零的等式。" (some "text")
  ]
  conclusion := "两个自然数的和为零时，左加数一定为零。"
  tacticExamples := #[
    tacticStep "cases b with d" #["a + 0 = 0 → a = 0", "a + d.succ = 0 → a = 0"]
      "第一个目标令 `b = 0`；第二个用 `d.succ` 代表 `b`。分类讨论时，每个分支只用该情形的条件。"
      "In the first goal `b` is zero. In the second it is `d.succ`. Each case uses the assumptions for that constructor."
  ]
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.AdvAddition
