import Game.Levels.AdvMultiplication.L03eq_succ_of_ne_zero

namespace NNG.AdvMultiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level04 : Level where
  id := "advanced-multiplication-4"
  title := "非零自然数至少为 1"
  sourceUrl := some (sourceLevel "AdvMultiplication" "L04one_le_of_ne_zero")
  upstreamFile := some "L04one_le_of_ne_zero"
  prelude := Env.join [
    level03.prelude,
    Env.theoremFrom level03 "eq_succ_of_ne_zero"
  ]
  challenge := challenge% (a : ℕ) (ha : a ≠ 0) : 1 ≤ a := by
    obtain ⟨n, hn⟩ := eq_succ_of_ne_zero a ha
    use n
    rw [hn, succ_eq_add_one, add_comm]
    rfl
  context := #["a : ℕ", "ha : a ≠ 0"]
  intro := "上一关证明了非零的 a 可以写成后继。这次要把这条等式变成 1 ≤ a 所要求的等式。"
  studyQuestion := [
    ("zh", "若 a = succ n，怎样把右边写成“1 加上一个自然数”？"),
    ("en", "If a is a successor, how could you write it as one plus a difference?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.obtainEvidence #[choice "⟨n, hn⟩ := eq_succ_of_ne_zero a ha"],
    Bricks.witness #[choice "n"],
    Bricks.rewriteAt #[choice "[hn, succ_eq_add_one, add_comm]"]
  ]
  hints := #[
    help "stage" "先把后继写成 n + 1，再比较它与定义中 1 + d 的顺序。",
    help "toolbox" "可以先试试 obtain ⟨n, hn⟩ := eq_succ_of_ne_zero a ha。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "写成 a = 1 + n 后，n 就给出了 1 ≤ a 所需的差值。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.AdvMultiplication
