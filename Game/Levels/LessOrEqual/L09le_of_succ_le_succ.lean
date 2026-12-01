import Game.Levels.LessOrEqual.L08le_total

namespace NNG.LessOrEqual
open Lean4Bricks
open scoped NNG.CourseSyntax

def level09 : Level where
  id := "less-or-equal-9"
  title := "从不等式两边消去后继"
  sourceUrl := some (sourceLevel "LessOrEqual" "L09le_of_succ_le_succ")
  upstreamFile := some "L09le_of_succ_le_succ"
  prelude := Env.join [
    level08.prelude,
    Env.theoremFrom level08 "le_total"
  ]
  challenge := challenge% (x y : ℕ) (hx : succ x ≤ succ y) : x ≤ y := by
    obtain ⟨d, hd⟩ := hx
    use d
    rw [succ_add] at hd
    exact succ_inj y (x + d) hd
  context := #["x y : ℕ", "hx : succ x ≤ succ y"]
  intro := "已知 succ x ≤ succ y，要证 x ≤ y。两个数都取一次后继，原来的差值会发生变化吗？"
  studyQuestion := [
    ("zh", "按定义取出差值 d 后，要怎样改写等式，才能从两边同时消去 succ？"),
    ("en", "Express the known inequality as an equality with a difference. How could you make both sides successors?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.obtainEvidence #[choice "⟨d, hd⟩ := hx"],
    Bricks.witness #[choice "d"],
    Bricks.rewriteAt #[choice "[succ_add] at hd"],
    Bricks.giveProof #[choice "succ_inj y (x + d) hd"]
  ]
  hints := #[
    help "stage" "把 succ x + d 改写成 succ (x + d)，再看等式的两边。",
    help "toolbox" "可以先试试 obtain ⟨d, hd⟩ := hx。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "从 succ x ≤ succ y 得到的差值也能证明 x ≤ y。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.LessOrEqual
