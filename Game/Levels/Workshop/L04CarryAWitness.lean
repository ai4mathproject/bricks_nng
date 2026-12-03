import Game.Bricks
import Game.Environment

namespace NNG.Workshop
open Lean4Bricks

def level04 : Level where
  id := "workshop-4"
  title := "同一个见证"
  prelude := Env.arithmeticCore
  nativeRewrite := some true
  challenge := challenge% (x : ℕ) (h : ∃ k : ℕ, x = k + k) : ∃ k : ℕ, k + k = x := by
    obtain ⟨d, hd⟩ := h
    refine ⟨d, ?_⟩
    exact hd.symm
  context := #["x : ℕ", "h : ∃ k : ℕ, x = k + k"]
  intro := "已知 x 可以写成某个数与自身的和。现在要用相反方向的等式表达这句话。先想一想，那个数需要换吗？"
  studyQuestion := bilingual "假设里哪部分是数，哪部分是关于这个数的证明？"
    "Which part of the hypothesis is a number, and which part says something about it?"
  blocks := #[
    Bricks.obtainEvidence #[choice "⟨d, hd⟩ := h"],
    {id := "refine", label := "补全证明", labels := bilingual "补全证明" "Refine a proof",
      code := "refine {arg}", args := some #[choice "⟨d, ?_⟩"]},
    Bricks.giveProof #[choice "hd.symm", choice "⟨d, hd.symm⟩", choice "h.imp (fun _ hk => hk.symm)"]
  ]
  hints := #[hintAfter "" "取出 k 后比较两个等式。可以保留见证，只翻转等式的方向。"]
  conclusion := "转换一个存在性证明时，可以保留对象，只改变它满足条件的证明。"
  editions := [("en", {
    title := "Keep the same witness"
    intro := "You know x is twice some number. The goal states this using an equality pointing the other way. Do you need a different number?"
    conclusion := "To transform an existence proof, you can keep its witness and change the evidence attached to it."
    hints := #[hintAfter "" "Once you unpack k, compare the equalities. Keep the witness and reverse its equation."]
  })]
  solutions := #[
    proofRoute "拆开再构造" "Unpack and rebuild"
      "`obtain` 给见证和等式命名。用同一个 `d` 构造目标，再用 `hd.symm` 翻转等式。"
      "`obtain` names the witness and its equation. Reuse `d` and reverse the equation with `hd.symm`.",
    proofRoute "只变换证明" "Map the evidence"
      "`Exists.imp` 保留见证，对它携带的证明应用函数。这里的函数把任意 `hk` 变成 `hk.symm`。"
      "`Exists.imp` keeps the witness and applies a function to its evidence. Here the function reverses each equation `hk`." (steps% by
        exact h.imp (fun _ hk => hk.symm))
  ]
  fixtures := {invalid := #["exact h", "rfl"]}

end NNG.Workshop
