import Game.Levels.Algorithm.L03add_algo2

namespace NNG.Algorithm
open Lean4Bricks
open scoped NNG.CourseSyntax

def level04 : Level where
  id := "algorithm-4"
  title := "把加法整理步骤合成一个策略"
  sourceUrl := some (sourceLevel "Algorithm" "L04add_algo3")
  upstreamFile := some "L04add_algo3"
  prelude := Env.join [
    level03.prelude,
    Env.simpAddTactic
  ]
  challenge := challenge% (a b c d e f g h : ℕ) : (d + f) + (h + (a + c)) + (g + e + b) = a + b + c + d + e + f + g + h := by
    simp_add
  context := #["a b c d e f g h : ℕ"]
  intro := "上一关给 simp 提供了一组整理加法的规则。这里用专门的策略 simp_add 调用它们，再试一次同一个等式。"
  studyQuestion := [
    ("zh", "上一关改变了加数的顺序和括号。哪些规则适合一起交给同一个策略？"),
    ("en", "How could you reuse the three rules that normalized the sum in the preceding level?")
  ]
  blocks := #[
    Bricks.reflexivity,
    Bricks.sortAddition,
    Bricks.simplify #[choice "[add_comm]"],
    Bricks.rewriteAt #[choice "[add_assoc]"]
  ]
  hints := #[
    help "stage" "这个策略会用到加法结合律、左交换律和交换律。",
    help "toolbox" "可以先试试 simp_add。" (some "focus"),
    onError "workspace" "回到出错的那一步，比较当前目标和你使用的定理。需要的假设是否已经有了？"
  ]
  conclusion := "simp_add 把常用的加法整理规则放在一起。一条命令就能重用上一关的证明方法。"
  fixtures := {
    invalid := #["skip", "exact True.intro"]
  }

end NNG.Algorithm
