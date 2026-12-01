import Game.Levels.LessOrEqual.L11le_two
import Game.Levels.Multiplication.L01mul_one
import Game.Levels.Multiplication.L02zero_mul
import Game.Levels.Multiplication.L03succ_mul
import Game.Levels.Multiplication.L04mul_comm
import Game.Levels.Multiplication.L05one_mul
import Game.Levels.Multiplication.L06two_mul
import Game.Levels.Multiplication.L07mul_add
import Game.Levels.Multiplication.L08add_mul
import Game.Levels.Multiplication.L09mul_assoc

namespace NNG.AdvMultiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level01 : Level where
  id := "advanced-multiplication-1"
  title := "不等式两边乘同一个数"
  sourceUrl := some (sourceLevel "AdvMultiplication" "L01mul_le_mul_right")
  upstreamFile := some "L01mul_le_mul_right"
  prelude := Env.join [
    LessOrEqual.level11.prelude,
    Env.theoremFrom LessOrEqual.level11 "le_two",
    "",
    Env.theoremFrom Multiplication.level01 "mul_one",
    Env.theoremFrom Multiplication.level02 "zero_mul",
    Env.theoremFrom Multiplication.level03 "succ_mul",
    Env.theoremFrom Multiplication.level04 "mul_comm",
    Env.theoremFrom Multiplication.level05 "one_mul",
    Env.theoremFrom Multiplication.level06 "two_mul",
    Env.theoremFrom Multiplication.level07 "mul_add",
    Env.theoremFrom Multiplication.level08 "add_mul",
    Env.theoremFrom Multiplication.level09 "mul_assoc"
  ]
  challenge := challenge% (a b t : ℕ) (h : a ≤ b) : a * t ≤ b * t := by
    obtain ⟨d, hd⟩ := h
    use d * t
    rw [hd, add_mul]
    rfl
  context := #["a b t : ℕ", "h : a ≤ b"]
  intro := "已知 a ≤ b，要比较 a * t 与 b * t。把 b 写成 a 加上一个差值，观察乘法分配律会怎样展开 b * t。"
  studyQuestion := [
    ("zh", "设 b = a + d，把两边都乘 t 后，a * t 与 b * t 之间差了多少？"),
    ("en", "If b = a + d, what difference should remain after multiplying both sides by t?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.obtainEvidence #[choice "⟨d, hd⟩ := h"],
    Bricks.witness #[choice "d * t"],
    Bricks.rewriteAt #[choice "[hd, add_mul]"]
  ]
  hints := #[
    help "stage" "只有一个因数发生了变化。对 (a + d) * t 使用分配律，就能读出新的差值。",
    help "toolbox" "可以先试试 obtain ⟨d, hd⟩ := h。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "不等式两边乘同一个自然数，原来的大小关系仍然成立。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.AdvMultiplication
