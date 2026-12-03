import Game.Levels.LessOrEqual.L03le_succ_self

namespace NNG.LessOrEqual
open Lean4Bricks
open scoped NNG.CourseSyntax

def level04 : Level where
  id := "less-or-equal-4"
  title := "小于等于的传递性"
  sourceUrl := some (sourceLevel "LessOrEqual" "L04le_trans")
  upstreamFile := some "L04le_trans"
  prelude := Env.join [
    level03.prelude,
    Env.theoremFrom level03 "le_succ_self"
  ]
  challenge := challenge% (x y z : ℕ) (hxy : x ≤ y) (hyz : y ≤ z) : x ≤ z := by
    obtain ⟨a, ha⟩ := hxy
    obtain ⟨b, hb⟩ := hyz
    use a + b
    rw [hb, ha]
    exact add_assoc x a b
  context := #["x y z : ℕ", "hxy : x ≤ y", "hyz : y ≤ z"]
  intro := "已知 x ≤ y 和 y ≤ z。这两个条件各给出一个自然数差值，可以怎样用它们说明 x ≤ z？"
  studyQuestion := [
    ("zh", "如果从 x 加 a 得到 y，从 y 加 b 得到 z，从 x 加多少才能得到 z？"),
    ("en", "You know a difference from x to y and another from y to z. How do they combine?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.obtainEvidence #[choice "⟨a, ha⟩ := hxy", choice "⟨b, hb⟩ := hyz"],
    Bricks.witness #[choice "a + b", choice "a", choice "b"],
    Bricks.rewriteAt #[choice "[hb, ha]", choice "[ha]", choice "[hb]"],
    Bricks.giveProof #[choice "add_assoc x a b"]
  ]
  hints := #[
    help "stage" "分别取出两个差值和它们满足的等式，再用加法结合律整理结果。",
    help "toolbox" "可以先试试 obtain ⟨a, ha⟩ := hxy。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "把从 x 到 y 的差值与从 y 到 z 的差值相加，就得到从 x 到 z 的差值。"
  tacticExamples := #[
    tacticStep "obtain ⟨a, ha⟩ := hxy" #["x ≤ z"]
      "目标仍是 `x ≤ z`。现在手里有差值 `a`，以及等式 `ha : y = x + a`。"
      "The target is still `x ≤ z`. You now have a difference `a` and an equation `ha : y = x + a`."
  ]
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.LessOrEqual
