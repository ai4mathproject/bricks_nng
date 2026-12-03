import Game.Levels.AdvAddition.L01add_right_cancel

namespace NNG.AdvAddition
open Lean4Bricks
open scoped NNG.CourseSyntax

def level02 : Level where
  id := "advaddition-2"
  title := "消去公共的左加数"
  sourceUrl := some (sourceLevel "AdvAddition" "L02add_left_cancel")
  upstreamFile := some "L02add_left_cancel"
  upstreamTitle := some "add_left_cancel"
  prelude := Env.join [
    level01.prelude,
    "",
    Env.theoremFrom level01 "add_right_cancel"
  ]
  challenge := challenge% (a b n : ℕ) : n + a = n + b → a = b := by
    repeat rw [add_comm n]
    intro h
    apply add_right_cancel at h
    exact h
  context := #["a b n : ℕ"]
  intro := "现在等式两边相同的是左加数 n。想一想怎样才能用上刚证明的右消去律。"
  studyQuestion := [
    ("zh", "上一关要求公共加数出现在哪一侧？n 在这道题里又出现在哪一侧？"),
    ("en", "On which side must the common summand appear for the cancellation law you already know? Where is it here?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[choice "[add_comm]", choice "[add_zero]", choice "[zero_add]"],
    Bricks.nngRepeatRewrite #[choice "[add_comm n]"],
    Bricks.nngIntro #[choice "h"],
    Bricks.nngApply #[choice "add_right_cancel at h"],
    Bricks.nngExact #[choice "h"]
  ]
  hints := #[
    help "stage" "用 add_comm 移动公共加数时，留意传给定理的第一个参数。" (some "text"),
    help "toolbox" "把两个 n 都移到右边，再对照 add_right_cancel 的前提。" (some "focus"),
    onError "workspace" "用 add_comm 移动公共加数时，留意传给定理的第一个参数。" (some "text")
  ]
  conclusion := "借助加法交换律，公共的左加数和公共的右加数都可以消去。"
  solutions := #[
    proofRoute "改写整个蕴含" "Rewrite before introducing the premise"
      "先把公共的左加数换到右边，再对输入的等式使用右消去律。"
      "Move the common left summand to the right while the premise is still in the goal. Then use right cancellation.",
    proofRoute "先确定要用的消去律" "Choose the cancellation rule first"
      "`apply` 把问题换成右消去律的前提。`calc` 用两次交换把假设接到这个新目标的两端。"
      "Applying right cancellation exposes its required premise. Two commutations put the given equality between the required endpoints." (steps% by
        intro h
        apply add_right_cancel a b n
        calc
          a + n = n + a := add_comm a n
          _ = n + b := h
          _ = b + n := add_comm n b)
  ]
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.AdvAddition
