import Game.Levels.Algorithm.L05pred

namespace NNG.Algorithm
open Lean4Bricks
open scoped NNG.CourseSyntax

def level06 : Level where
  id := "algorithm-6"
  title := "用判零函数区分零和后继"
  sourceUrl := some (sourceLevel "Algorithm" "L06is_zero")
  upstreamFile := some "L06is_zero"
  prelude := Env.join [
    level05.prelude,
    Env.theoremFrom level05 "succ_inj",
    Env.isZero
  ]
  challenge := challenge% (a : ℕ) : succ a ≠ 0 := by
    intro h
    rw [← is_zero_succ a]
    rw [h]
    rw [is_zero_zero]
    trivial
  context := #["a : ℕ"]
  intro := "is_zero 的值是一个命题。输入零时得到 True，输入后继时得到 False。这能帮助我们区分零和后继。"
  studyQuestion := [
    ("zh", "is_zero 在 0 和 succ a 上分别给出什么命题？如果这两个输入相等，会怎样？"),
    ("en", "What proposition does is_zero give at zero and at a successor? What if those inputs were equal?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.introduce #[choice "h"],
    Bricks.rewriteAt #[choice "[← is_zero_succ a]", choice "[h]", choice "[is_zero_zero]"],
    {id := "trivial", label := "证明真命题", code := "trivial"}
  ]
  hints := #[
    help "stage" "暂时假设后继等于零，试着比较 is_zero 在这两个输入上的结果。",
    help "toolbox" "可以先试试 intro h。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？",
    {text := "要证明 False，看看假设能否把 is_zero 的一个后继输入改写成零。它在这两个输入上的值分别是什么？", trigger := some "goal", anchor := some "stage", kind := some "text", contains := some "False"}
  ]
  conclusion := "如果一个后继等于零，is_zero 在两者上就应取相同的值，这与它的定义矛盾。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.Algorithm
