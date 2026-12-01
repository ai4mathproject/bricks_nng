import Game.Levels.AdvMultiplication.L08mul_eq_zero

namespace NNG.AdvMultiplication
open Lean4Bricks
open scoped NNG.CourseSyntax

def level09 : Level where
  id := "advanced-multiplication-9"
  title := "消去公共的非零因数"
  sourceUrl := some (sourceLevel "AdvMultiplication" "L09mul_left_cancel")
  upstreamFile := some "L09mul_left_cancel"
  prelude := Env.join [
    level08.prelude,
    Env.theoremFrom level08 "mul_eq_zero",
    Env.generalizingInduction
  ]
  challenge := challenge% (a b c : ℕ) (ha : a ≠ 0) (h : a * b = a * c) : b = c := by
    induction b with d hd generalizing c
    rw [mul_zero] at h
    symm at h
    rcases mul_eq_zero a c h with h1 | h2
    exact False.elim (ha h1)
    exact h2.symm
    cases c with e
    rw [mul_succ, mul_zero] at h
    exact False.elim (ha (add_left_eq_zero (a * d) a h))
    rw [mul_succ, mul_succ] at h
    have hp := add_right_cancel (a * d) (a * e) a h
    have he := hd e hp
    exact congrArg succ he
  context := #["a b c : ℕ", "ha : a ≠ 0", "h : a * b = a * c"]
  intro := "若 a * b = a * c 且 a ≠ 0，能否消去公共因数 a？归纳时保留 c 的任意性，才能在后继分支中比较两个较小的数。"
  studyQuestion := [
    ("zh", "若 b 和 c 都是后继，展开两边的乘积，会出现哪个相同的加数？"),
    ("en", "If b and c are both successors, which common summand appears when you expand the products?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.inductWith #[choice "b with d hd generalizing c"],
    Bricks.rewriteAt #[
      choice "[mul_zero] at h",
      choice "[mul_succ, mul_zero] at h",
      choice "[mul_succ, mul_succ] at h"
    ],
    Bricks.exchange #[choice "at h"],
    Bricks.destructure #[choice "mul_eq_zero a c h with h1 | h2"],
    Bricks.giveProof #[
      choice "False.elim (ha h1)",
      choice "h2.symm",
      choice "False.elim (ha (add_left_eq_zero (a * d) a h))",
      choice "congrArg succ he"
    ],
    Bricks.splitCases #[choice "c with e"],
    Bricks.intermediate #[choice "hp := add_right_cancel (a * d) (a * e) a h", choice "he := hd e hp"]
  ]
  hints := #[
    help "stage" "先按 b 归纳，在后继分支里再按 c 分类。两个都是后继时，看看哪条加法消去律适用。",
    help "toolbox" "可以先试试 induction b with d hd generalizing c。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "等式两边相同的左因数 a 非零时，可以把它消去，得到 b = c。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }
  inductionExamples := [
    ("induction b with d hd generalizing c", #[
      {name := "zero", context := #["a : ℕ", "ha : a ≠ 0", "c : ℕ", "h : a * 0 = a * c"], target := "0 = c"},
      {name := "succ", context := #["a : ℕ", "ha : a ≠ 0", "d : ℕ", "hd : ∀ (c : ℕ), a * d = a * c → d = c", "c : ℕ", "h : a * d.succ = a * c"], target := "d.succ = c"}
    ])
  ]

end NNG.AdvMultiplication
