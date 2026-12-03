import Game.Levels.Implication.L01exact

namespace NNG.Implication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level03 : Level where
  id := "implication-3"
  title := "用蕴含推出结论"
  sourceUrl := some (sourceLevel "Implication" "L03apply")
  upstreamFile := some "L03apply"
  upstreamTitle := some "The `apply` tactic."
  prelude := level01.prelude
  challenge := challenge% (x y : ℕ) (h1 : x = 37) (h2 : x = 37 → y = 42) : y = 42 := by
    apply h2 at h1
    exact h1
  context := #["x y : ℕ", "h1 : x = 37", "h2 : x = 37 → y = 42"]
  intro := "h2 表示一条「如果……那么……」的推理。要使用它，需要先找到前提的证明。"
  studyQuestion := [
    ("zh", "哪条假设写成了 P → Q 的形式？另一条假设能提供它的前提吗？"),
    ("en", "Which assumption is an implication? Do you already have the input it requires?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngExact #[choice "h1", choice "h2"],
    Bricks.nngApply #[choice "h2", choice "h2 at h1"]
  ]
  hints := #[
    help "stage" "箭头的左边是前提，右边是从前提能推出的结论。" (some "text"),
    help "toolbox" "把 h2 用在 h1 上，再看 h1 现在证明的命题。" (some "focus"),
    onError "workspace" "箭头的左边是前提，右边是从前提能推出的结论。" (some "text")
  ]
  conclusion := "若 h1 证明了 h2 所需的前提，h2 h1 就是其结论的证明。"
  tacticExamples := #[
    tacticStep "apply h2" #["x = 37"]
      "从 `y = 42` 倒推，缺的是 `h2` 的输入。注意这里变化的是目标。"
      "Working back from `y = 42` leaves the input of `h2` to prove. It is the target that changes."
  ]
  solutions := #[
    proofRoute "从已知条件正推" "Work forward"
      "把 `h2` 用在 `h1` 上后，`h1` 的类型变成 `y = 42`。目标此时已有证明。"
      "Apply `h2` to the assumption `h1`. Now `h1` has type `y = 42`, precisely the goal.",
    proofRoute "从目标倒推" "Work backwards"
      "`apply h2` 识别出它的结论是 `y = 42`，留下前提 `x = 37` 让你证明。"
      "`apply h2` matches its conclusion to `y = 42`. The remaining obligation is its input, `x = 37`." (steps% by
        apply h2
        exact h1),
    proofRoute "直接给出函数值" "Give the function application"
      "`h2` 接受一个 `x = 37` 的证明。把 `h1` 作为参数就得到整个证明。"
      "`h2` accepts evidence for `x = 37`. Passing `h1` as its argument constructs the whole proof." (steps% by
        exact h2 h1)
  ]
  fixtures := {
    valid := #[
      "exact h2 h1"
    ]
    invalid := #["skip", "rfl"]
  }

end NNG.Implication
