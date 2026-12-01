import Game.Levels.AdvMultiplication.L06mul_right_eq_one

namespace NNG.AdvMultiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level07 : Level where
  id := "advanced-multiplication-7"
  title := "两个非零自然数的积非零"
  sourceUrl := some (sourceLevel "AdvMultiplication" "L07mul_ne_zero")
  upstreamFile := some "L07mul_ne_zero"
  prelude := Env.join [
    level06.prelude,
    Env.theoremFrom level06 "mul_right_eq_one"
  ]
  challenge := challenge% (a b : ℕ) (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0 := by
    obtain ⟨c, hc⟩ := eq_succ_of_ne_zero a ha
    obtain ⟨d, hd⟩ := eq_succ_of_ne_zero b hb
    rw [hc, hd]
    rw [mul_succ, add_succ]
    intro hz
    exact zero_ne_succ _ hz.symm
  context := #["a b : ℕ", "ha : a ≠ 0", "hb : b ≠ 0"]
  intro := "两个因数都非零，因此都能写成后继。试着展开它们的乘积，找出最外面的一层后继。"
  studyQuestion := [
    ("zh", "把两个因数都写成后继再展开乘法，能在结果里找到一层 succ 吗？"),
    ("en", "Both nonzero factors can be written as successors. How could that show the product is a successor too?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.obtainEvidence #[
      choice "⟨c, hc⟩ := eq_succ_of_ne_zero a ha",
      choice "⟨d, hd⟩ := eq_succ_of_ne_zero b hb"
    ],
    Bricks.rewriteAt #[choice "[hc, hd]", choice "[mul_succ, add_succ]"],
    Bricks.introduce #[choice "hz"],
    Bricks.giveProof #[choice "zero_ne_succ _ hz.symm"]
  ]
  hints := #[
    help "stage" "把两个因数各自的后继写法代入目标，看看加法和乘法能展开到哪一步。",
    help "toolbox" "可以先试试 obtain ⟨c, hc⟩ := eq_succ_of_ne_zero a ha。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "两个非零自然数的积可以写成后继，所以它也非零。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.AdvMultiplication
