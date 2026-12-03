import Game.Bricks
import Game.Environment

namespace NNG.Workshop
open Lean4Bricks

def level01 : Level where
  id := "workshop-1"
  title := "给等式找一个中间点"
  prelude := Env.arithmeticCore
  nativeRewrite := some true
  challenge := challenge% (a b c : ℕ) (hab : a = b) (hbc : b = c) : a = c := by
    rw [hab]
    exact hbc
  context := #["a b c : ℕ", "hab : a = b", "hbc : b = c"]
  intro := "手里有两段等式，首尾是 a 和 c。用改写可以逐步改变目标，用 calc 可以把经过的中间点写在纸面上。"
  studyQuestion := bilingual "两个已知等式在哪里相接？"
    "Which number occurs at the end of one equality and the start of the other?"
  blocks := #[
    Bricks.rewriteRule #[choice "hab", choice "hbc"],
    {id := "calc-link", label := "等式链", labels := bilingual "等式链" "Equality chain",
      code := steps% by
      calc
        a = b := hab
        _ = c := ?_ },
    Bricks.giveProof #[choice "hab", choice "hbc", choice "hab.trans hbc"]
  ]
  hints := #[hintAfter "" "从 a 出发，先看看哪条假设能带你到 b。"]
  conclusion := "中间点是 b。两段等式首尾相接，得到 a = c。"
  editions := [("en", {
    title := "Find the middle of an equality chain"
    intro := "You have two equalities and want to connect a to c. Rewriting changes the goal in place. A calc chain lets you choose a middle point and justify each link."
    conclusion := "The middle point is b. Joining the two equalities proves a = c."
    hints := #[hintAfter "" "Start at a. Which hypothesis takes you to b?"]
  })]
  tacticExamples := #[
    tacticStep "calc\n  a = b := hab\n  _ = c := ?_" #["b = c"]
      "第一段已由 `hab` 证明。`?_` 只留下从 `b` 到 `c` 的第二段。"
      "The first link is justified by `hab`. The hole asks only for the link from `b` to `c`."
  ]
  solutions := #[
    proofRoute "改写左端" "Rewrite the left endpoint"
      "用 `hab` 把左端移到 `b`，剩下的等式就是 `hbc`。"
      "Use `hab` to move the left endpoint to `b`. The remaining equality is `hbc`.",
    proofRoute "写出中间点" "Write out the links"
      "`calc` 的第二行用 `_` 接住上一行的右端。每行末尾填那一段等式的证明。"
      "In `calc`, the underscore takes the preceding right endpoint. Each line names the evidence for one link." (steps% by
        calc
          a = b := hab
          _ = c := hbc)
  ]
  fixtures := {
    valid := #[steps% by
      calc
        a = b := hab
        _ = c := ?_
      exact hbc]
    invalid := #["exact hab", "rfl"]}

end NNG.Workshop
