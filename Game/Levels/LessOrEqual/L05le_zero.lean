import Game.Levels.LessOrEqual.L04le_trans

namespace NNG.LessOrEqual
open Lean4Bricks
open scoped NNG.CourseSyntax

def level05 : Level where
  id := "less-or-equal-5"
  title := "不大于零的自然数"
  sourceUrl := some (sourceLevel "LessOrEqual" "L05le_zero")
  upstreamFile := some "L05le_zero"
  prelude := Env.join [
    level04.prelude,
    Env.theoremFrom level04 "le_trans"
  ]
  challenge := challenge% (x : ℕ) (hx : x ≤ 0) : x = 0 := by
    obtain ⟨y, hy⟩ := hx
    symm at hy
    exact add_right_eq_zero x y hy
  context := #["x : ℕ", "hx : x ≤ 0"]
  intro := "由 x ≤ 0 可以找到 d，使 0 = x + d。我们已经知道哪些自然数相加才可能得到零。"
  studyQuestion := [
    ("zh", "把 x ≤ 0 按定义写开，得到的是哪一个和等于零？"),
    ("en", "If d witnesses x ≤ 0, which sum must be zero?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.obtainEvidence #[choice "⟨y, hy⟩ := hx"],
    Bricks.exchange #[choice "at hy"],
    Bricks.giveProof #[choice "add_right_eq_zero x y hy", choice "hy"],
    {id := "symm", label := "交换两边", code := "symm"}
  ]
  hints := #[
    help "stage" "先把等式写成“和等于零”的方向，再选择能推出 x = 0 的定理。",
    help "toolbox" "可以先试试 obtain ⟨y, hy⟩ := hx。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "自然数 x 满足 x ≤ 0 时，x 只能是零。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.LessOrEqual
