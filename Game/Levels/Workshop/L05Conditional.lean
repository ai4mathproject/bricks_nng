import Game.Bricks
import Game.Environment

namespace NNG.Workshop
open Lean4Bricks

def level05 : Level where
  id := "workshop-5"
  title := "判断条件，还是改写结果？"
  prelude := Env.arithmeticCore
  nativeRewrite := some true
  challenge := challenge% (p : Prop) [Decidable p] (x y : ℕ) (h : x = y) : (if p then x else y) = y := by
    split
    exact h
    rfl
  context := #["p : Prop", "x y : ℕ", "h : x = y"]
  intro := "条件 p 决定了表达式取 x 还是 y。你可以检查两个分支，也可以先用 h 改写，看看条件还影响结果吗。"
  studyQuestion := bilingual "如果 p 成立，还要证明哪个等式？如果 p 不成立呢？"
    "Which equality remains when p holds? What about when it does not?"
  blocks := #[
    {id := "split", label := "拆开条件式", labels := bilingual "拆开条件式" "Split the conditional",
      code := "split"},
    {id := "by-cases", label := "按命题分情况", labels := bilingual "按命题分情况" "Split on a proposition",
      code := "by_cases {arg}", args := some #[choice "hp : p"]},
    {id := "if-branches", label := "条件证明", labels := bilingual "条件证明" "If … then … else",
      code := "if hp : p then\n  simpa only [if_pos hp] using {arg}\nelse\n  exact if_neg hp",
      args := some #[choice "h", choice "h.symm"]},
    Bricks.simplify #[choice "[hp, h]", choice "[hp]", choice "[h]"],
    Bricks.giveProof #[choice "h"], Bricks.reflexivity
  ]
  hints := #[hintAfter "" "split 会沿现有的 if 分支。by_cases hp : p 则引入条件成立与不成立的两个假设。"]
  conclusion := "分情况证明追踪条件的两个取值。先把两个结果化成同一个值，也能消去条件。"
  editions := [("en", {
    title := "Split the condition or rewrite the result?"
    intro := "The condition p chooses x or y. Inspect the two branches, or use h first and ask whether p can still affect the result."
    conclusion := "Case analysis follows the two possible truth values. Making the branch results identical also eliminates the condition."
    hints := #[hintAfter "" "The split tactic follows the existing if. With by_cases hp : p, you introduce the two cases explicitly."]
  })]
  tacticExamples := #[
    tacticStep "split" #["x = y", "y = y"]
      "两个目标分别对应条件为真和为假。观察 `if` 在每个目标里化成了什么。"
      "The goals correspond to the true and false cases. Look at what the `if` reduced to in each."
  ]
  solutions := #[
    proofRoute "沿条件式拆开" "Follow the conditional"
      "`split` 直接化简目标中的 `if`。真分支用 `h`，假分支两边都是 `y`。"
      "`split` reduces the `if` in the goal. The true branch uses `h`. The false branch compares `y` with itself.",
    proofRoute "把条件命名" "Name the condition"
      "`by_cases` 给出 `hp : p` 和 `hp : ¬p` 两个分支。每次化简时，`hp` 决定该保留哪一边。"
      "`by_cases` introduces `hp : p` and `hp : ¬p` in separate branches. Each local `hp` tells the simplifier which side to keep." (steps% by
        by_cases hp : p
        · simp [hp, h]
        · simp [hp]),
    proofRoute "写成 if 分支证明" "Write a proof in each arm"
      "在 then 中用 hp 把条件式化为 x，选 h 证明 x = y。在 else 中 hp 证明条件不成立，if_neg hp 直接给出等式。"
      "In the then arm, hp reduces the conditional to x, so use h. In the else arm, hp proves the condition false and if_neg hp supplies the equation." (steps% by
        if hp : p then
          simpa only [if_pos hp] using h
        else
          exact if_neg hp),
    proofRoute "让两边取同一值" "Make both branches agree"
      "用 `h` 把 `x` 换成 `y`。两个分支都有值 `y`，`simp` 就能消去条件。"
      "Replace `x` by `y` using `h`. Both branches now have value `y`, so `simp` can eliminate the conditional." (steps% by
        simp [h])
  ]
  fixtures := {invalid := #["exact h", "rfl"]}

end NNG.Workshop
