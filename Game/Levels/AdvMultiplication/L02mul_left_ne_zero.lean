import Game.Levels.AdvMultiplication.L01mul_le_mul_right

namespace NNG.AdvMultiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level02 : Level where
  id := "advanced-multiplication-2"
  title := "积非零时右因数也非零"
  sourceUrl := some (sourceLevel "AdvMultiplication" "L02mul_left_ne_zero")
  upstreamFile := some "L02mul_left_ne_zero"
  prelude := Env.join [
    level01.prelude,
    Env.theoremFrom level01 "mul_le_mul_right"
  ]
  challenge := challenge% (a b : ℕ) (h : a * b ≠ 0) : b ≠ 0 := by
    intro hb
    apply h
    rw [hb, mul_zero]
    rfl
  context := #["a b : ℕ", "h : a * b ≠ 0"]
  intro := "已知 a * b ≠ 0。若怀疑 b 可能是零，把这个可能代入乘积看看。"
  studyQuestion := [
    ("zh", "假如 b = 0，原来的乘积会等于什么？这与哪条已知条件有关？"),
    ("en", "Suppose b were zero. What would that make the product in your hypothesis?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.introduce #[choice "hb"],
    Bricks.applyFact #[choice "h"],
    Bricks.rewriteAt #[choice "[hb, mul_zero]"]
  ]
  hints := #[
    help "stage" "证明 b ≠ 0 时可以假设 b = 0，再把这个等式代入乘积。",
    help "toolbox" "可以先试试 intro hb。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "如果 b 等于零，a * b 也等于零。因此积非零时 b 一定非零。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.AdvMultiplication
