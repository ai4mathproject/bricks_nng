import Game.Levels.LessOrEqual.L06le_antisymm

namespace NNG.LessOrEqual
open Lean4Bricks
open scoped NNG.CourseSyntax

def level08 : Level where
  id := "less-or-equal-8"
  title := "任意两个自然数都可以比较"
  sourceUrl := some (sourceLevel "LessOrEqual" "L08le_total")
  upstreamFile := some "L08le_total"
  prelude := Env.join [
    level06.prelude,
    Env.theoremFrom level06 "le_antisymm"
  ]
  challenge := challenge% (x y : ℕ) : x ≤ y ∨ y ≤ x := by
    induction y with d hd
    right
    exact zero_le x
    rcases hd with h1 | h2
    left
    obtain ⟨e, he⟩ := h1
    rw [he]
    use e + 1
    rw [succ_eq_add_one, add_assoc]
    rfl
    obtain ⟨e, he⟩ := h2
    cases e with a
    rw [he]
    left
    rw [add_zero]
    use 1
    exact succ_eq_add_one d
    right
    use a
    rw [add_succ] at he
    rw [succ_add]
    exact he
  context := #["x y : ℕ"]
  intro := "要证 x ≤ y 或 y ≤ x。对 y 做归纳时，归纳假设本身也会给出一个“或”，两种情况需要分别处理。"
  studyQuestion := [
    ("zh", "如果 y = 0，目标中的两个不等式哪一个已有定理可用？"),
    ("en", "If y is zero, which of the two comparisons always holds?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.inductWith #[choice "y with d hd"],
    Bricks.proveRight,
    Bricks.giveProof #[choice "zero_le x", choice "succ_eq_add_one d", choice "he"],
    Bricks.destructure #[choice "hd with h1 | h2"],
    Bricks.proveLeft,
    Bricks.obtainEvidence #[choice "⟨e, he⟩ := h1", choice "⟨e, he⟩ := h2"],
    Bricks.rewriteAt #[
      choice "[he]",
      choice "[succ_eq_add_one, add_assoc]",
      choice "[add_zero]",
      choice "[add_succ] at he",
      choice "[succ_add]"
    ],
    Bricks.witness #[choice "e + 1", choice "1", choice "a"],
    Bricks.splitCases #[choice "e with a"]
  ]
  hints := #[
    help "stage" "在归纳分支中，先读归纳假设的两个选项。若需要使用 d ≤ x，再取出它所给的差值。",
    help "toolbox" "可以先试试 induction y with d hd。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？",
    {text := "读零分支的两个选项。哪一个正是 zero_le 的结论？", trigger := some "goal", anchor := some "stage", kind := some "text", branch := some "zero", contains := some "∨"},
    {text := "hd 给出两种可能的大小关系。把它拆成两个分支，各看一看能得到哪一个目标。", trigger := some "goal", anchor := some "workspace", kind := some "text", branch := some "succ", contains := some "∨"}
  ]
  conclusion := "对任意两个自然数 x、y，至少有 x ≤ y 和 y ≤ x 中的一条成立。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }
  inductionExamples := [
    ("induction y with d hd", #[
      {name := "zero", context := #["x : ℕ"], target := "x ≤ 0 ∨ 0 ≤ x"},
      {name := "succ", context := #["x d : ℕ", "hd : x ≤ d ∨ d ≤ x"], target := "x ≤ d.succ ∨ d.succ ≤ x"}
    ])
  ]

end NNG.LessOrEqual
