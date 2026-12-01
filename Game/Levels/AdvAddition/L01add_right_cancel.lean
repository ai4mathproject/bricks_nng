import Game.Levels.Implication.L10one_ne_zero

namespace NNG.AdvAddition
open Lean4Bricks
open scoped NNG.CourseSyntax

def level01 : Level where
  id := "advaddition-1"
  title := "消去公共的右加数"
  sourceUrl := some (sourceLevel "AdvAddition" "L01add_right_cancel")
  upstreamFile := some "L01add_right_cancel"
  upstreamTitle := some "add_right_cancel"
  prelude := Env.join [
    Implication.level10.prelude,
    Env.theoremFrom Implication.level10 "one_ne_zero"
  ]
  challenge := challenge% (a b n : ℕ) : a + n = b + n → a = b := by
    induction n with d hd
    intro h
    repeat rw [add_zero] at h
    exact h
    intro h
    repeat rw [add_succ] at h
    apply succ_inj at h
    apply hd at h
    exact h
  context := #["a b n : ℕ"]
  intro := "a 和 b 都加上同一个 n 后相等。怎样证明原来的 a 和 b 相等？"
  studyQuestion := [
    ("zh", "如果公共加数 n 是 succ d，按加法定义展开后，两边都多了哪一层？"),
    ("en", "Both sides have the same right summand. If it is a successor, what could you cancel on both sides?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[choice "[add_comm]", choice "[add_zero]", choice "[zero_add]"],
    Bricks.nngInduction #[choice "n with d hd"],
    Bricks.nngIntro #[choice "h"],
    Bricks.nngRepeatRewrite #[choice "[add_zero] at h", choice "[add_succ] at h"],
    Bricks.nngExact #[choice "h"],
    Bricks.nngApply #[choice "succ_inj at h", choice "hd at h"]
  ]
  hints := #[
    help "stage" "按公共加数归纳，再在各分支中引入相等的假设。" (some "text"),
    help "toolbox" "后继分支先展开 add_succ，看这时能否应用后继的单射性。" (some "focus"),
    onError "workspace" "按公共加数归纳，再在各分支中引入相等的假设。" (some "text")
  ]
  conclusion := "add_right_cancel 可以在等式两边消去相同的右加数。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }
  inductionExamples := [
    ("induction n with d hd", #[
      {name := "zero", context := #["a b : ℕ"], target := "a + 0 = b + 0 → a = b"},
      {name := "succ", context := #["a b d : ℕ", "hd : a + d = b + d → a = b"], target := "a + d.succ = b + d.succ → a = b"}
    ])
  ]

end NNG.AdvAddition
