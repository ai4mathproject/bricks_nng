import Game.Bricks
import Game.Environment

namespace NNG.Tutorial
open Lean4Bricks
open scoped NNG.CourseSyntax

def level02 : Level where
  id := "tutorial-2"
  title := "用等式改写"
  sourceUrl := some (sourceLevel "Tutorial" "L02rw")
  nativeRewrite := some true
  prelude := Env.arithmeticCore
  challenge := challenge% (x y : ℕ) (h : y = x + 7) : 2 * y = 2 * (x + 7) := by
    rw [h]
  context := #["x y : ℕ", "h : y = x + 7"]
  intro := "h 是已知等式 y = x + 7 的名字。它告诉你，同一个式子里的 y 可以换成 x + 7。"
  studyQuestion := [
    ("zh", "比较等号两边乘以 2 的部分。h 告诉你，左边的 y 等于什么？"),
    ("en", "Find the part that differs on the two sides. What does the hypothesis h say y equals?")
  ]
  teachingIntro := [
    ("zh", "要证明 `2 * y = 2 * (x + 7)`，先比较乘号右边的部分。假设 `h : y = x + 7` 给出了两者之间的等式。用「改写」选择 `h`，或者输入 `rw [h]`，就能把左边的 `y` 换成 `x + 7`。这一步之后等号两边完全相同，Lean 会自动完成证明。"),
    ("en", "The goal is `2 * y = 2 * (x + 7)`. The hypothesis `h : y = x + 7` lets you replace the `y` on the left with `x + 7`. Choose `h` in the Rewrite block, or enter `rw [h]`. Both sides now read `2 * (x + 7)`, so Lean closes the goal in this one step."),
    ("de", "Das Ziel ist `2 * y = 2 * (x + 7)`. Mit der Annahme `h : y = x + 7` kannst du links `y` durch `x + 7` ersetzen. Wähle `h` im Umschreibeblock oder gib `rw [h]` ein. Danach sind beide Seiten gleich und Lean schließt das Ziel."),
    ("fr", "Le but est `2 * y = 2 * (x + 7)`. L’hypothèse `h : y = x + 7` permet de remplacer `y` à gauche par `x + 7`. Choisis `h` dans le bloc de réécriture ou saisis `rw [h]`. Les deux membres sont alors identiques et Lean clôt le but."),
    ("it", "L’obiettivo è `2 * y = 2 * (x + 7)`. L’ipotesi `h : y = x + 7` consente di sostituire `y` a sinistra con `x + 7`. Seleziona `h` nel blocco di riscrittura oppure inserisci `rw [h]`. I due membri coincidono e Lean chiude l’obiettivo."),
    ("ko", "목표는 `2 * y = 2 * (x + 7)`입니다. 가정 `h : y = x + 7`을 이용하면 왼쪽의 `y`를 `x + 7`로 바꿀 수 있습니다. 다시 쓰기 블록에서 `h`를 선택하거나 `rw [h]`를 입력하세요. 양변이 같아져 Lean이 이 한 단계로 증명을 마칩니다."),
    ("pt-BR", "O objetivo é `2 * y = 2 * (x + 7)`. A hipótese `h : y = x + 7` permite trocar o `y` à esquerda por `x + 7`. Escolha `h` no bloco de reescrita ou digite `rw [h]`. Os dois lados ficam iguais e o Lean conclui a prova."),
    ("ru", "Цель — `2 * y = 2 * (x + 7)`. Гипотеза `h : y = x + 7` позволяет заменить `y` слева на `x + 7`. Выберите `h` в блоке переписывания или введите `rw [h]`. Обе стороны совпадут, и Lean завершит доказательство за один шаг."),
    ("uk", "Мета — `2 * y = 2 * (x + 7)`. Гіпотеза `h : y = x + 7` дає змогу замінити `y` ліворуч на `x + 7`. Оберіть `h` у блоці переписування або введіть `rw [h]`. Обидві частини стануть однаковими, і Lean завершить доведення.")
  ]
  completedDraftUpdates := [("rw [h]\nrfl", "rw [h]")]
  blocks := #[
    Bricks.reflexivity,
    Bricks.rewriteRule #[choice "h", choice "← h"]
  ]
  hints := #[
    help "stage" "目标左边含有 y。找一条左边正好是 y 的已知等式。",
    help "toolbox" "用「改写」选择 h，对应的代码是 rw [h]。",
    onError "workspace" "看一看要替换的是 y 还是 x + 7，再决定使用 h 的方向。"
  ]
  conclusion := "用 h 改写后，等号两边完全相同。这一关的 rw 会自动完成证明。"
  tacticExamples := #[
    tacticStep "rw [h]" #[]
      "`h` 给出的替换只改变左边的 `y`。两边相同后，这一关的 `rw` 自动收尾。"
      "The replacement supplied by `h` changes the `y` on the left. Here `rw` closes the resulting reflexive goal."
  ]
  solutions := #[
    proofRoute "改写乘积" "Rewrite inside the product"
      "用 `h` 把左边的 `y` 换成 `x + 7`。两边都是 `2 * (x + 7)`，这一关的 `rw` 就关掉了目标。"
      "With `h`, the left operand after the multiplication sign becomes `x + 7`. Both sides are the same and this level’s `rw` closes the goal.",
    proofRoute "对等式两边做同一件事" "Apply the same function"
      "把 `n ↦ 2 * n` 作用在 `h` 两边。`congrArg` 给出的正好是题目要证的等式。"
      "Apply the function that multiplies by two to each side of `h`. The equality produced by `congrArg` is exactly the goal." (steps% by
        exact congrArg (fun n : ℕ => 2 * n) h)
  ]
  fixtures := {
    valid := #[
      "exact congrArg (fun n : ℕ => 2 * n) h"
    ]
    invalid := #["rfl", "skip", "exact h"]
  }

end NNG.Tutorial
