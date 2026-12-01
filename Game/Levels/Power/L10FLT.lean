import Game.Levels.Power.L09add_sq

namespace NNG.Power
open Lean4Bricks
open scoped NNG.CourseSyntax

def level10 : Level where
  id := "power-10"
  title := "费马大定理（剧情彩蛋）"
  sourceUrl := some (sourceLevel "Power" "L10FLT")
  upstreamFile := some "L10FLT"
  upstreamTitle := some "Fermat's Last Theorem"
  storyAxiom := some "NNGStory.xyzzyAxiom"
  prelude := Env.join [
    level09.prelude,
    Env.theoremFrom level09 "add_sq",
    Env.fermatStory
  ]
  challenge := challenge% (a b c n : ℕ) : (a + 1) ^ (n + 3) + (b + 1) ^ (n + 3) ≠ (c + 1) ^ (n + 3) := by
    xyzzy
  context := #["a b c n : ℕ"]
  intro := "这里的三个底数都是正整数，指数至少是 3。费马大定理说，前两个幂的和不可能等于第三个幂。原作在这里安排了一个剧情彩蛋。"
  studyQuestion := [
    ("zh", "题目用 a + 1 表示底数，用 n + 3 表示指数。这样分别保证了什么？"),
    ("en", "Read the statement first. Why add one to each base and three to the exponent? This level is the original story epilogue.")
  ]
  blocks := #[
    Bricks.nngReflexivity #[],
    Bricks.nngRewrite #[
      choice "[pow_zero]",
      choice "[pow_succ]",
      choice "[mul_one]",
      choice "[mul_zero]",
      choice "[mul_assoc]"
    ],
    {id := "nng-xyzzy", label := "剧情彩蛋", code := "xyzzy", args := some #[]}
  ]
  hints := #[
    help "stage" "先读懂底数和指数的限制，再看看目标里的 ≠ 表示什么。" (some "text"),
    help "toolbox" "要查看原作的结局，可使用「剧情彩蛋」积木或输入 xyzzy。" (some "focus"),
    onError "workspace" "先读懂底数和指数的限制，再看看目标里的 ≠ 表示什么。" (some "text")
  ]
  conclusion := "你读完了费马大定理的陈述。xyzzy 调用了本关为剧情设置的假设，记录的是彩蛋完成。"
  fixtures := {
    invalid := #["skip", "rfl"]
  }

end NNG.Power
