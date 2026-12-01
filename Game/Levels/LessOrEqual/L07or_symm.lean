import Game.Levels.LessOrEqual.L06le_antisymm

namespace NNG.LessOrEqual
open Lean4Bricks
open scoped NNG.CourseSyntax

def level07 : Level where
  id := "less-or-equal-7"
  title := "交换“或”的两种情形"
  sourceUrl := some (sourceLevel "LessOrEqual" "L07or_symm")
  upstreamFile := some "L07or_symm"
  prelude := Env.join [
    level06.prelude,
    Env.theoremFrom level06 "le_antisymm"
  ]
  challenge := challenge% (x y : ℕ) (h : x = 37 ∨ y = 42) : y = 42 ∨ x = 37 := by
    cases h with hx hy
    right
    exact hx
    left
    exact hy
  context := #["x y : ℕ", "h : x = 37 ∨ y = 42"]
  intro := "已知两个命题至少有一个成立。要调换它们在“或”两边的位置，可以分两种情况分别证明。"
  studyQuestion := [
    ("zh", "假设中的 x = 37 出现在“或”的哪一侧？它在目标中又出现在哪一侧？"),
    ("en", "Both the assumption and the goal are disjunctions. Where in the goal does the left alternative of the assumption appear?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.splitCases #[choice "h with hx hy"],
    Bricks.proveRight,
    Bricks.giveProof #[choice "hx", choice "hy"],
    Bricks.proveLeft
  ]
  hints := #[
    help "stage" "把已知的析取拆成两个分支，各自寻找目标中与当前假设一致的一侧。",
    help "toolbox" "可以先试试 cases h with hx hy。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "若 P 或 Q 成立，那么 Q 或 P 也成立。两个分支分别给出的证明共同完成了这一点。"
  fixtures := {
    valid := #[
      "exact h.elim Or.inr Or.inl"
    ]
    invalid := #["skip", "exact h"]
  }

end NNG.LessOrEqual
