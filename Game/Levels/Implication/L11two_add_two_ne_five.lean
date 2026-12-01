import Game.Levels.Implication.L10one_ne_zero

namespace NNG.Implication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level11 : Level where
  id := "implication-11"
  title := "证明 2 + 2 ≠ 5"
  sourceUrl := some (sourceLevel "Implication" "L11two_add_two_ne_five")
  upstreamFile := some "L11two_add_two_ne_five"
  upstreamTitle := some "2 + 2 ≠ 5"
  prelude := Env.join [
    level10.prelude,
    Env.theoremFrom level10 "one_ne_zero"
  ]
  challenge := challenge% : succ (succ 0) + succ (succ 0) ≠ succ (succ (succ (succ (succ 0)))) := by
    intro h
    rw [add_succ] at h
    rw [add_succ] at h
    rw [add_zero] at h
    repeat apply succ_inj at h
    apply zero_ne_succ at h
    exact h
  intro := "这里用零和后继写出了 2 与 5。假设等式成立，能否一步步把它化成已知的矛盾？"
  studyQuestion := [
    ("zh", "假设等式成立。先展开左边的加法，两边的最外层会是什么？"),
    ("en", "Suppose the equality held. Would removing matching outer successors make the two sides easier to compare?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngApply #[choice "succ_inj at h", choice "zero_ne_succ at h"],
    Bricks.nngIntro #[choice "h"],
    Bricks.nngRewrite #[choice "[add_succ] at h", choice "[add_zero] at h"],
    {id := "nng-repeat-apply", label := "反复应用定理", code := "repeat apply {arg}", args := some #[choice "succ_inj at h"]},
    Bricks.nngExact #[choice "h"]
  ]
  hints := #[
    help "stage" "展开加法后，观察等号两边有多少层后继可以同时去掉。" (some "text"),
    help "toolbox" "对假设使用 succ_inj，每用一次就少一层后继。" (some "focus"),
    onError "workspace" "展开加法后，观察等号两边有多少层后继可以同时去掉。" (some "text")
  ]
  conclusion := "把相等的两个后继同时去掉一层，最终会得到零等于一个后继的矛盾。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Implication
