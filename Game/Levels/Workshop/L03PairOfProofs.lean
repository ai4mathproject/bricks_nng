import Game.Bricks
import Game.Environment

namespace NNG.Workshop
open Lean4Bricks

def level03 : Level where
  id := "workshop-3"
  title := "交换一对证明"
  prelude := Env.arithmeticCore
  nativeRewrite := some true
  challenge := challenge% (P Q : Prop) (h : P ∧ Q) : Q ∧ P := by
    constructor
    exact h.right
    exact h.left
  context := #["P Q : Prop", "h : P ∧ Q"]
  intro := "合取 P ∧ Q 装着两个证明。h.left 取出 P 的证明，h.right 取出 Q 的证明。把它们按目标的顺序装回去。"
  studyQuestion := bilingual "目标的左边需要 Q，它藏在 h 的哪一边？"
    "The left side of your goal is Q. Which side of h contains its proof?"
  blocks := #[
    {id := "constructor", label := "分项证明", labels := bilingual "分项证明" "Prove each part",
      code := "constructor"},
    {id := "refine", label := "补全证明", labels := bilingual "补全证明" "Refine a proof",
      code := "refine {arg}",
      args := some #[choice "⟨h.right, ?_⟩", choice "⟨?_, ?_⟩"]},
    Bricks.giveProof #[choice "h.right", choice "h.left", choice "⟨h.right, h.left⟩"]
  ]
  hints := #[hintAfter "" "constructor 会先留下 Q，再留下 P。每个目标都可以单独完成。"]
  conclusion := "同一个合取既可以逐项构造，也可以一次写出两个分量。"
  editions := [("en", {
    title := "Swap a pair of proofs"
    intro := "A conjunction stores two proofs. From h, take the proof of P with h.left and the proof of Q with h.right. Put them together in the order requested by the goal."
    conclusion := "You can build the conjunction one field at a time or supply both fields together."
    hints := #[hintAfter "" "Constructor leaves Q first and P second. You can finish them separately."]
  })]
  tacticExamples := #[
    tacticStep "constructor" #["Q", "P"]
      "分别给出 `Q` 和 `P` 的证明，就能组成 `Q ∧ P`。"
      "Evidence for `Q` followed by evidence for `P` builds the required conjunction.",
    tacticStep "refine ⟨h.right, ?_⟩" #["P"]
      "尖括号的第一格已填。Lean 从目标推出第二格的类型是 `P`。"
      "The first field is filled. Lean infers from the target that the remaining field must prove `P`."
  ]
  solutions := #[
    proofRoute "分别证明两项" "Build both fields"
      "`constructor` 产生两个目标。第一个要 `Q`，第二个要 `P`。"
      "`constructor` opens two goals. Supply `Q` first and `P` second.",
    proofRoute "先填一项" "Fill one field first"
      "`refine` 已经给第一项填了 `h.right`。第二项的问号变成一个目标。"
      "`refine` fills the first field with `h.right`. The hole in the second field becomes one goal." (steps% by
        refine ⟨h.right, ?_⟩
        exact h.left),
    proofRoute "直接配对" "Give the finished pair"
      "尖括号里按目标的顺序排列两个证明。"
      "The angle brackets list the two proofs in the order required by the target." (steps% by
        exact ⟨h.right, h.left⟩)
  ]
  fixtures := {invalid := #["exact h", "exact h.left"]}

end NNG.Workshop
