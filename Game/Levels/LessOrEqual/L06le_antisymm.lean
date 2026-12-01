import Game.Levels.LessOrEqual.L05le_zero

namespace NNG.LessOrEqual
open Lean4Bricks
open scoped NNG.CourseSyntax

def level06 : Level where
  id := "less-or-equal-6"
  title := "小于等于的反对称性"
  sourceUrl := some (sourceLevel "LessOrEqual" "L06le_antisymm")
  upstreamFile := some "L06le_antisymm"
  prelude := Env.join [
    level05.prelude,
    Env.theoremFrom level05 "le_zero"
  ]
  challenge := challenge% (x y : ℕ) (hxy : x ≤ y) (hyx : y ≤ x) : x = y := by
    obtain ⟨a, ha⟩ := hxy
    obtain ⟨b, hb⟩ := hyx
    rw [ha]
    rw [ha, add_assoc] at hb
    symm at hb
    have hs := add_right_eq_self x (a + b) hb
    have hz := add_right_eq_zero a b hs
    rw [hz, add_zero]
    rfl
  context := #["x y : ℕ", "hxy : x ≤ y", "hyx : y ≤ x"]
  intro := "若 x ≤ y 且 y ≤ x，就能从 x 加上一个自然数得到 y，再从 y 加上一个自然数回到 x。这两个加数有什么限制？"
  studyQuestion := [
    ("zh", "从 x 加一个差值得到 y，再加另一个差值回到 x。两个差值的和能是多少？"),
    ("en", "Each inequality gives a difference. After a round trip to where you started, what is their sum?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.obtainEvidence #[choice "⟨a, ha⟩ := hxy", choice "⟨b, hb⟩ := hyx"],
    Bricks.rewriteAt #[choice "[ha]", choice "[ha, add_assoc] at hb", choice "[hz, add_zero]"],
    Bricks.exchange #[choice "at hb"],
    Bricks.intermediate #[choice "hs := add_right_eq_self x (a + b) hb", choice "hz := add_right_eq_zero a b hs"]
  ]
  hints := #[
    help "stage" "把两个差值的等式连起来，再找一个能消去公共加数的位置。",
    help "toolbox" "可以先试试 obtain ⟨a, ha⟩ := hxy。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "两个方向都成立时，差值都只能为零。因此 x = y。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.LessOrEqual
