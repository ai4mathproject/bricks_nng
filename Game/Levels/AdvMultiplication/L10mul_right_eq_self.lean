import Game.Levels.AdvMultiplication.L09mul_left_cancel

namespace NNG.AdvMultiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level10 : Level where
  id := "advanced-multiplication-10"
  title := "乘以什么数会保持原值？"
  sourceUrl := some (sourceLevel "AdvMultiplication" "L10mul_right_eq_self")
  upstreamFile := some "L10mul_right_eq_self"
  prelude := Env.join [
    level09.prelude,
    Env.theoremFrom level09 "mul_left_cancel"
  ]
  challenge := challenge% (a b : ℕ) (ha : a ≠ 0) (h : a * b = a) : b = 1 := by
    nth_rewrite 2 [← mul_one a] at h
    exact mul_left_cancel a b 1 ha h
  context := #["a b : ℕ", "ha : a ≠ 0", "h : a * b = a"]
  intro := "已知 a ≠ 0 且 a * b = a。把右边也写成以 a 为因数的乘积，两个乘积就可以直接比较。"
  studyQuestion := [
    ("zh", "要在等式两边消去 a，应该把右边单独的 a 写成哪一个乘积？"),
    ("en", "To cancel a common factor a, how could you write the a on the right of the hypothesis as a product?")
  ]
  blocks := #[
    Bricks.reflexivity,
    {id := "nth_rewrite-arg", label := "改写指定位置", code := "nth_rewrite {arg}", args := some #[choice "2 [← mul_one a] at h"]},
    Bricks.giveProof #[choice "mul_left_cancel a b 1 ha h"]
  ]
  hints := #[
    help "stage" "假设里有两个 a。只改写右边的那个，使等式两边都有相同的左因数。",
    help "toolbox" "可以先试试 nth_rewrite 2 [← mul_one a] at h。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "若 a 非零且 a * b = a，那么 b = 1。非零条件保证可以消去公共因数 a。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.AdvMultiplication
