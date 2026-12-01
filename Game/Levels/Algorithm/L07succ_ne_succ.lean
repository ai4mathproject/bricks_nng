import Game.Levels.Algorithm.L06is_zero

namespace NNG.Algorithm
open Lean4Bricks
open scoped NNG.CourseSyntax

def level07 : Level where
  id := "algorithm-7"
  title := "不同自然数的后继也不同"
  sourceUrl := some (sourceLevel "Algorithm" "L07succ_ne_succ")
  upstreamFile := some "L07succ_ne_succ"
  prelude := Env.join [
    level06.prelude,
    Env.theoremFrom level06 "succ_ne_zero",
    Env.contraposition
  ]
  challenge := challenge% (m n : ℕ) (h : m ≠ n) : succ m ≠ succ n := by
    contrapose h
    apply succ_inj at h
    exact h
  context := #["m n : ℕ", "h : m ≠ n"]
  intro := "已经知道后继相等时可以去掉 succ。现在要利用这条结论，证明不同的自然数有不同的后继。"
  studyQuestion := [
    ("zh", "假如 succ m 与 succ n 相等，用后继的单射性能推出什么？"),
    ("en", "You know that equality of successors implies equality of their inputs. How does that relate to this goal by contraposition?")
  ]
  blocks := #[
    Bricks.reflexivity,
    {id := "contrapose-arg", label := "证明逆否命题", code := "contrapose {arg}", args := some #[choice "h"]},
    Bricks.applyFact #[choice "succ_inj at h"],
    Bricks.giveProof #[choice "h"]
  ]
  hints := #[
    help "stage" "看看目标的逆否命题，哪一关已经给出了从两个后继相等出发的证明？",
    help "toolbox" "可以先试试 contrapose h。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "若两个后继相等，它们的前驱就相等。因此不同自然数的后继也一定不同。"
  fixtures := {
    valid := #[
      "intro he\nexact h (succ_inj m n he)"
    ]
    invalid := #["skip", "exact True.intro"]
  }

end NNG.Algorithm
