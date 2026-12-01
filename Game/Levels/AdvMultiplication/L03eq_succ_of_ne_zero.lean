import Game.Levels.AdvMultiplication.L02mul_left_ne_zero

namespace NNG.AdvMultiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level03 : Level where
  id := "advanced-multiplication-3"
  title := "非零自然数是某个数的后继"
  sourceUrl := some (sourceLevel "AdvMultiplication" "L03eq_succ_of_ne_zero")
  upstreamFile := some "L03eq_succ_of_ne_zero"
  prelude := Env.join [
    level02.prelude,
    Env.theoremFrom level02 "mul_left_ne_zero",
    Env.tautoTactic
  ]
  challenge := challenge% (a : ℕ) (ha : a ≠ 0) : ∃ n, a = succ n := by
    cases a with d
    tauto
    use d
    rfl
  context := #["a : ℕ", "ha : a ≠ 0"]
  intro := "要证存在 n 使得 a = succ n。不妨查看自然数的两种构造，看哪一种和 a ≠ 0 相容。"
  studyQuestion := [
    ("zh", "把 a 分成零和后继两种情况。假设 a ≠ 0 排除了哪一种？"),
    ("en", "Which of the two constructors for natural numbers is ruled out by a ≠ 0?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.splitCases #[choice "a with d"],
    Bricks.logic,
    Bricks.witness #[choice "d"]
  ]
  hints := #[
    help "stage" "零分支与假设 ha 矛盾。在后继分支，看看当前有哪些可用的自然数。",
    help "toolbox" "可以先试试 cases a with d。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "每个非零自然数都是某个自然数的后继。后继分支中的前一个数，就是所需的 n。"
  fixtures := {
    valid := #[
      "cases a with d\nexact False.elim (ha rfl)\nexact ⟨d, rfl⟩"
    ]
    invalid := #["skip", "exact True.intro"]
  }

end NNG.AdvMultiplication
