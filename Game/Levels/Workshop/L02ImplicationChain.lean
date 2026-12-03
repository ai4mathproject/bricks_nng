import Game.Bricks
import Game.Environment

namespace NNG.Workshop
open Lean4Bricks

def level02 : Level where
  id := "workshop-2"
  title := "从哪一端开始推？"
  prelude := Env.arithmeticCore
  nativeRewrite := some true
  challenge := challenge% (P Q R : Prop) (hp : P) (f : P → Q) (g : Q → R) : R := by
    apply g
    apply f
    exact hp
  context := #["P Q R : Prop", "hp : P", "f : P → Q", "g : Q → R"]
  intro := "已知 P，从 P 可以推出 Q，从 Q 可以推出 R。试着从结论倒推，再看看从假设出发会怎样写。"
  studyQuestion := bilingual "哪条假设的结论恰好是 R？要使用它，还缺什么？"
    "Which implication concludes R, and what input does it need?"
  blocks := #[
    Bricks.applyFact #[choice "g", choice "f"],
    Bricks.intermediate #[choice "hq := f hp"],
    Bricks.giveProof #[choice "hp", choice "g hq", choice "g (f hp)"]
  ]
  hints := #[hintAfter "" "倒推时看箭头右边。正推时要给箭头左边填入一个证明。"]
  conclusion := "两条路线都经过 Q。倒推时 Q 是目标，正推时 Q 是已有的事实。"
  editions := [("en", {
    title := "Which end of the implication?"
    intro := "You know P, how to get Q from P, and how to get R from Q. Try working backwards from R. What would starting from hp look like?"
    conclusion := "Both paths pass through Q. It is an obligation on the way back and an established fact on the way forward."
    hints := #[hintAfter "" "To work back, look to the right of an arrow. To work forward, supply evidence for its left side."]
  })]
  tacticExamples := #[
    tacticStep "have hq := f hp" #["R"]
      "目标仍是 `R`，假设栏多了 `hq : Q`。下一步可以把 `hq` 交给 `g`。"
      "The goal stays `R`. The context gains `hq : Q`, an input you can give to `g`."
  ]
  solutions := #[
    proofRoute "从 R 倒推" "Work back from R"
      "`apply g` 把目标换成 `Q`。再问哪个函数能产生 `Q`。"
      "After `apply g`, the target is `Q`. Look for a function that produces `Q`.",
    proofRoute "从 hp 正推" "Work forward from hp"
      "`f hp` 是 `Q` 的证明。把它命名为 `hq`，就能作为 `g` 的输入。"
      "The term `f hp` proves `Q`. Name it `hq` and pass it to `g`." (steps% by
        have hq := f hp
        exact g hq),
    proofRoute "复合两个函数" "Compose the functions"
      "把中间结论直接放进 `g` 的括号里。最内层的 `f hp` 先提供 `Q`。"
      "Supply the intermediate proof directly as the argument to `g`. Read the nested application from the inside out." (steps% by
        exact g (f hp))
  ]
  fixtures := {invalid := #["exact hp", "apply f"]}

end NNG.Workshop
