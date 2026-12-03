import Game.Bricks
import Game.Environment

namespace NNG.Addition
open Lean4Bricks
open scoped NNG.CourseSyntax

def level01 : Level where
  id := "addition-1"
  title := "零加任意自然数"
  sourceUrl := some (sourceLevel "Addition" "L01zero_add")
  prelude := Env.join [
    Env.arithmeticWithFacts,
    Env.tutorialTactics,
    Env.inductionTactic
  ]
  challenge := challenge% (n : ℕ) : 0 + n = n := by
    induction n with d hd
    rw [add_zero]
    rfl
    rw [add_succ]
    rw [hd]
    rfl
  context := #["n : ℕ"]
  intro := "加法的定义直接给出 n + 0 = n。现在零在左边，等式 0 + n = n 对每个 n 也成立吗？"
  studyQuestion := [
    ("zh", "如果 n 是 0，目标是什么？如果 n 是 d 的后继，已知 0 + d = d 能帮上什么忙？"),
    ("en", "Compare n + 0 and 0 + n. Which follows directly from the zero rule for addition? What two forms can n take in the other one?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteRule #[choice "add_zero", choice "add_succ", choice "hd"],
    Bricks.inductOn #[choice "n"]
  ]
  hints := #[
    help "stage" "对 n 归纳会得到两个目标。先处理零，再观察后继分支中的归纳假设 hd。" (some "text"),
    help "toolbox" "可以先试试 induction n with d hd。" (some "focus"),
    onError "workspace" "回到这一步之前，看看当时要证的是什么。如果正在改写，检查规则要替换的那一边是否出现在目标里。" (some "text")
  ]
  conclusion := "add_zero 和 zero_add 分别消去右边和左边的零。"
  solutions := #[
    proofRoute "在两个分支里改写" "Rewrite in the two cases"
      "在后继情形中，先用 `add_succ` 露出较小的和，再用归纳假设 `hd` 改写它。"
      "In the successor case, `add_succ` exposes the smaller sum. Rewriting that sum with `hd` finishes the inductive step.",
    proofRoute "把归纳假设放进 succ" "Lift the induction hypothesis"
      "`congrArg succ hd` 把较小数的等式提升到后继。`MyNat.rec` 把零情形和这个递推步骤拼成对任意 `n` 的证明。"
      "`congrArg succ hd` lifts the smaller equality to successors. The recursor assembles the zero proof and this step into a proof for every `n`." (steps% by
        exact MyNat.rec (motive := fun k => 0 + k = k) (add_zero 0)
          (fun d hd => (add_succ 0 d).trans (congrArg succ hd)) n)
  ]
  fixtures := {
    invalid := #["skip"]
  }
  inductionExamples := [
    ("induction n with d hd", #[
      {name := "zero", context := #[], target := "0 + 0 = 0"},
      {name := "succ", context := #["d : ℕ", "hd : 0 + d = d"], target := "0 + d.succ = d.succ"}
    ])
  ]

end NNG.Addition
