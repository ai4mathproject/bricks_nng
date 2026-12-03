import Game.Levels.AdvMultiplication.L04one_le_of_ne_zero

namespace NNG.AdvMultiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level05 : Level where
  id := "advanced-multiplication-5"
  title := "非零的积不小于因数"
  sourceUrl := some (sourceLevel "AdvMultiplication" "L05le_mul_right")
  upstreamFile := some "L05le_mul_right"
  prelude := Env.join [
    level04.prelude,
    Env.theoremFrom level04 "one_le_of_ne_zero"
  ]
  challenge := challenge% (a b : ℕ) (h : a * b ≠ 0) : a ≤ a * b := by
    have hb := mul_left_ne_zero a b h
    have hone := one_le_of_ne_zero b hb
    have hm := mul_le_mul_right 1 b a hone
    rw [one_mul, mul_comm] at hm
    exact hm
  context := #["a b : ℕ", "h : a * b ≠ 0"]
  intro := "已知 a * b 非零。要比较 a 和 a * b，可以先把 a 看成只乘了一个 1。"
  studyQuestion := [
    ("zh", "如果 a * b ≠ 0，b 至少是多少？哪条定理允许你把这个不等式乘以 a？"),
    ("en", "If a * b is nonzero, what lower bound do you have for b? What happens to that bound after multiplying by a?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.intermediate #[
      choice "hb := mul_left_ne_zero a b h",
      choice "hone := one_le_of_ne_zero b hb",
      choice "hm := mul_le_mul_right 1 b a hone"
    ],
    Bricks.rewriteAt #[choice "[one_mul, mul_comm] at hm"],
    Bricks.giveProof #[choice "hm"]
  ]
  hints := #[
    help "stage" "先确定 b 的下界，再用乘法保持大小关系的定理。",
    help "toolbox" "可以先试试 have hb := mul_left_ne_zero a b h。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "因为 b 至少是 1，乘以 a 后有 a * 1 ≤ a * b，也就是 a ≤ a * b。"
  tacticExamples := #[
    tacticStep "have hb := mul_left_ne_zero a b h" #["a ≤ a * b"]
      "把推得的 `b ≠ 0` 命名为 `hb`，原有的 `h` 也还能用。"
      "Name the derived fact `b ≠ 0` as `hb`. The original hypothesis `h` remains available."
  ]
  solutions := #[
    proofRoute "保留中间结论" "Keep intermediate facts"
      "用 `have` 留下非零、下界和乘法保序三条结论。最后只改写表示下界的那条等式或不等式。"
      "Use `have` to retain the nonzero fact, the lower bound, and the result of multiplying the inequality. Rewrite the final inequality.",
    proofRoute "逐步变换同一假设" "Transform one assumption"
      "把每个定理的结论直接用作下一步的输入。每次 `apply … at h` 后看一下 `h` 的新类型。"
      "Pass each conclusion straight to the next theorem. After each `apply … at h`, look at the new type of `h`." (steps% by
        apply mul_left_ne_zero at h
        apply one_le_of_ne_zero at h
        apply mul_le_mul_right 1 b a at h
        rw [one_mul, mul_comm] at h
        exact h)
  ]
  fixtures := {
    valid := #[
      "apply mul_left_ne_zero at h\napply one_le_of_ne_zero at h\napply mul_le_mul_right 1 b a at h\nrw [one_mul, mul_comm] at h\nexact h"
    ]
    invalid := #["skip", "exact True.intro"]
  }

end NNG.AdvMultiplication
