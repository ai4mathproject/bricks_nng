import Game.Levels.Algorithm.L04add_algo3

namespace NNG.Algorithm
open Lean4Bricks
open scoped NNG.CourseSyntax

def level05 : Level where
  id := "algorithm-5"
  title := "用前驱证明后继的单射性"
  sourceUrl := some (sourceLevel "Algorithm" "L05pred")
  upstreamFile := some "L05pred"
  prelude := Env.join [
    level04.prelude,
    Env.predecessor
  ]
  challenge := challenge% (a b : ℕ) (h : succ a = succ b) : a = b := by
    rw [← pred_succ a]
    rw [h]
    rw [pred_succ]
    rfl
  context := #["a b : ℕ", "h : succ a = succ b"]
  intro := "pred 是取前驱的函数，满足 pred (succ n) = n。把同一个函数用在等式两边，能从已知的后继相等得到什么？"
  studyQuestion := [
    ("zh", "已知 succ a = succ b。用哪个函数能从这两个后继分别取回 a 和 b？"),
    ("en", "You know that two successors are equal. Which function recovers the input of a successor?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteAt #[choice "[← pred_succ a]", choice "[h]", choice "[pred_succ]"]
  ]
  hints := #[
    help "stage" "可以先把目标里的 a 写成 pred (succ a)，再看哪一部分能用已知等式改写。",
    help "toolbox" "可以先试试 rw [← pred_succ a]。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "等式 succ a = succ b 两边取前驱，就得到 a = b。"
  fixtures := {
    invalid := #["skip", "exact succ_inj a b h"]
  }

end NNG.Algorithm
