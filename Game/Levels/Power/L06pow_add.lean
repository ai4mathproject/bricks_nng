import Game.Levels.Power.L05pow_two

namespace NNG.Power
open Lean4Bricks
open scoped NNG.CourseSyntax

def level06 : Level where
  id := "power-6"
  title := "同底数幂相乘"
  sourceUrl := some (sourceLevel "Power" "L06pow_add")
  upstreamFile := some "L06pow_add"
  upstreamTitle := some "pow_add"
  prelude := Env.join [
    level05.prelude,
    Env.theoremFrom level05 "pow_two"
  ]
  challenge := challenge% (a m n : ℕ) : a ^ (m + n) = a ^ m * a ^ n := by
    induction n with d hd
    rw [add_zero]
    rw [pow_zero]
    rw [mul_one]
    rfl
    rw [add_succ]
    rw [pow_succ]
    rw [pow_succ]
    rw [hd]
    rw [mul_assoc]
    rfl
  context := #["a m n : ℕ"]
  intro := "把 m + n 个相同的因数分成两组，一组有 m 个，另一组有 n 个。这样分组会得到怎样的幂乘积？"
  studyQuestion := [
    ("zh", "把 n 换成 succ d，等号的哪两处会同时多出一个因数 a？"),
    ("en", "If n increases by one, how do m + n and the n-th power on the right change together?")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[
      choice "[pow_zero]",
      choice "[pow_succ]",
      choice "[mul_one]",
      choice "[mul_zero]",
      choice "[mul_assoc]",
      choice "[add_zero]",
      choice "[add_succ]",
      choice "[hd]"
    ],
    Bricks.nngInduction #[choice "n with d hd"]
  ]
  hints := #[
    help "stage" "按 n 归纳。先展开 m + succ d，把两边都写成含有较小指数 d 的式子。" (some "text"),
    help "toolbox" "在后继分支用归纳假设改写后，还需要比较乘法的括号位置。" (some "focus"),
    onError "workspace" "按 n 归纳。先展开 m + succ d，把两边都写成含有较小指数 d 的式子。" (some "text")
  ]
  conclusion := "pow_add 把指数为和的幂写成两个同底数幂的乘积。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }
  inductionExamples := [
    ("induction n with d hd", #[
      {name := "zero", context := #["a m : ℕ"], target := "a ^ (m + 0) = a ^ m * a ^ 0"},
      {name := "succ", context := #["a m d : ℕ", "hd : a ^ (m + d) = a ^ m * a ^ d"], target := "a ^ (m + d.succ) = a ^ m * a ^ d.succ"}
    ])
  ]

end NNG.Power
