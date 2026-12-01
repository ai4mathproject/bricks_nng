import Game.Levels.Power.L08pow_pow

namespace NNG.Power
open Lean4Bricks
open scoped NNG.CourseSyntax

def level09 : Level where
  id := "power-9"
  title := "两数和的平方"
  sourceUrl := some (sourceLevel "Power" "L09add_sq")
  upstreamFile := some "L09add_sq"
  upstreamTitle := some "add_sq"
  prelude := Env.join [
    level08.prelude,
    Env.theoremFrom level08 "pow_pow"
  ]
  challenge := challenge% (a b : ℕ) : (a + b) ^ 2 = a ^ 2 + b ^ 2 + 2 * a * b := by
    rw [pow_two]
    rw [pow_two]
    rw [pow_two]
    rw [add_right_comm]
    rw [mul_add]
    rw [add_mul]
    rw [add_mul]
    rw [two_mul]
    rw [add_mul]
    rw [mul_comm b a]
    rw [← add_assoc]
    rw [← add_assoc]
    rfl
  context := #["a b : ℕ"]
  intro := "展开 (a + b) 的平方时，会出现两个混合乘积。哪条定理说明它们可以合并为同一项的两倍？"
  studyQuestion := [
    ("zh", "把 (a + b) 乘以自身，两个混合乘积分别是什么？"),
    ("en", "View the square as the product of two equal sums. How many cross terms should appear?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[
      choice "[pow_zero]",
      choice "[pow_succ]",
      choice "[mul_one]",
      choice "[mul_zero]",
      choice "[mul_assoc]",
      choice "[pow_two]",
      choice "[add_right_comm]",
      choice "[mul_add]",
      choice "[add_mul]",
      choice "[two_mul]",
      choice "[mul_comm b a]",
      choice "[← add_assoc]"
    ]
  ]
  hints := #[
    help "stage" "先展开平方，再使用分配律。找到 a * b 和 b * a，看看它们与右边的 2 * a * b 有什么关系。" (some "text"),
    help "toolbox" "pow_two 可以展开平方，mul_add 与 add_mul 可以展开乘积。最后留意相同的乘积出现了几次。" (some "focus"),
    onError "workspace" "先展开平方，再使用分配律。找到 a * b 和 b * a，看看它们与右边的 2 * a * b 有什么关系。" (some "text")
  ]
  conclusion := "完全平方公式中的 2 * a * b 来自 a * b 和 b * a 两项。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Power
