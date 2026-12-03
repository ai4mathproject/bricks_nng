import Game.Levels.AdvAddition.L06add_left_eq_zero

namespace NNG.LessOrEqual
open Lean4Bricks
open scoped NNG.CourseSyntax

def level01 : Level where
  id := "less-or-equal-1"
  title := "小于等于的自反性"
  sourceUrl := some (sourceLevel "LessOrEqual" "L01le_refl")
  upstreamFile := some "L01le_refl"
  prelude := Env.join [
    AdvAddition.level06.prelude,
    Env.theoremFrom AdvAddition.level06 "add_left_eq_zero",
    Env.order,
    Env.useTactic,
    Env.casesTactic
  ]
  challenge := challenge% (x : ℕ) : x ≤ x := by
    use 0
    rw [add_zero]
    rfl
  context := #["x : ℕ"]
  intro := "在本课程中，x ≤ y 的意思是存在一个自然数 d，使得 y = x + d。要证明 x ≤ x，就要找出这样的 d，并验证等式。"
  studyQuestion := [
    ("zh", "把 y 换成 x，定义中的等式变成什么？哪个自然数可以作 d？"),
    ("en", "The course defines ≤ using a difference. What could you add to x to obtain x itself?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.witness #[choice "0", choice "x"],
    Bricks.rewriteAt #[choice "[add_zero]"]
  ]
  hints := #[
    help "stage" "先用 use 给出一个自然数，再检查目标中的等式。",
    help "toolbox" "可以先试试 use 0。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "取 d = 0 就有 x = x + d，所以每个自然数都满足 x ≤ x。"
  tacticExamples := #[
    tacticStep "use 0" #["x = x + 0"]
      "`x ≤ x` 要求存在一个差值。选好 `0` 之后，留下的是关于这个见证的等式。"
      "The order relation asks for a difference. After selecting zero, you only have to prove the equation for that witness."
  ]
  solutions := #[
    proofRoute "先选见证" "Choose the witness first"
      "`use 0` 给出了差值。新的目标是 `x = x + 0`。"
      "`use 0` chooses the difference and leaves the equation `x = x + 0`.",
    proofRoute "直接构造存在证明" "Give the entire existence proof"
      "尖括号把见证 `0` 和证明放在一起。`add_zero x` 的方向与所需的等式相反，所以取 `.symm`。"
      "The pair contains the witness `0` and its evidence. Reverse `add_zero x` with `.symm` to supply the required equation." (steps% by
        exact ⟨0, (add_zero x).symm⟩)
  ]
  fixtures := {
    valid := #[
      "exact ⟨0, (add_zero x).symm⟩"
    ]
    invalid := #["skip", "use 1\nrfl"]
  }

end NNG.LessOrEqual
