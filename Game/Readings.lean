import Lean4Bricks

namespace NNG
open Lean4Bricks

private def conceptReadings : String → Array Reading
  | "tutorial-1" => #[
      { lang := "zh", title := "自然数是怎样定义的？",
        body := r##"题目中的 `x q : ℕ` 表示 `x` 和 `q` 可以是任意两个自然数。Lean 自带的自然数类型叫 `Nat`。游戏里的 `ℕ` 指我们自己定义的自然数类型 `MyNat`。

自然数的定义只有两条规则。第一条是 `zero : MyNat`，也就是“0 是自然数”。第二条是 `succ : MyNat → MyNat`：给定一个自然数 `n`，它的下一个数 `succ n` 也是自然数。这个数叫作 `n` 的**后继**。

`0 = zero`，`1 = succ 0`，`2 = succ (succ 0)`。从零出发，反复取后继就得到所有自然数。本关的等号两边是同一个式子，所以不论 `x` 和 `q` 取什么值，等式都成立。"##,
        definition := some "numbers" },
      { lang := "en", title := "How are the natural numbers defined?",
        body := r##"The declaration `x q : ℕ` means that `x` and `q` can be any two natural numbers. Lean’s built-in type is called `Nat`. In this game `ℕ` names a type we build from scratch, `MyNat`.

How do you make a number? The first constructor, `zero : MyNat`, gives the starting number 0. The second, `succ : MyNat → MyNat`, takes a number you already have and builds the next one, its **successor**.

`0 = zero`, `1 = succ 0`, and `2 = succ (succ 0)`. Every natural number comes from starting at zero and taking successors. In this level the same expression appears on both sides, so the equality holds whichever numbers `x` and `q` are."##,
        definition := some "numbers" }
    ]
  | "tutorial-5" => #[
      { lang := "zh", title := "加法是怎样定义的？",
        body := r##"计算 `a + b` 时，要看**第二个加数** `b`。它只有两种可能：要么是 0，要么是某个数的后继。这两种情况正好对应加法的两条规则。

* `a + 0 = a`。第二个加数是 0，和就等于第一个加数。本关用定理 `add_zero` 改写这种式子。
* `a + succ b = succ (a + b)`。第二个加数是 `b` 的后继，就先算 `a + b`，再取这个和的后继。到教程第 7 关，你会用 `add_succ` 来改写这样的式子。

例如，`2 + 1 = 2 + succ 0 = succ (2 + 0) = succ 2 = 3`。每用一次第二条规则，右边就少一个 `succ`，直到遇到零。

为什么还要证明 `0 + n = n`？在 `n + 0` 中，第二个加数就是 0，可以直接用第一条规则。换成 `0 + n`，第二个加数却是未知的 `n`。在加法世界，我们会用归纳法证明：不论 `n` 是零还是后继，结果都等于 `n`。"##,
        definition := some "addition" },
      { lang := "en", title := "How is addition defined?",
        body := r##"To compute `a + b`, look at how the **right-hand** number `b` was built. Every number is zero or a successor, so two rules suffice.

* `a + 0 = a`. When the right-hand number is zero, return the left-hand number. In this level the theorem `add_zero` lets you rewrite such a sum.
* `a + succ b = succ (a + b)`. For a successor, compute the smaller sum `a + b` and take its successor. You unlock this rule under the name `add_succ` in Tutorial level 7.

For example, `2 + 1 = 2 + succ 0 = succ (2 + 0) = succ 2 = 3`. Each use of the second rule removes a successor from the right-hand number until it reaches zero.

Why do we still need to prove `0 + n = n`? In `n + 0` the right-hand number is visibly zero, so the first rule applies immediately. In `0 + n` an arbitrary `n` might be zero or a successor. In Addition World we will use induction to prove the result is `n` in both cases."##,
        definition := some "addition" }
    ]
  | "addition-1" => #[
      { lang := "zh", title := "什么是数学归纳法？",
        body := r##"我们要证明：任取自然数 `n`，都有 `0 + n = n`。把关于 `n` 的这个命题记作 `P(n)`。

归纳证明分两步。先证 `P(0)`，这是**基础情形**。再任取自然数 `d`，假设 `P(d)` 成立，由此证明 `P(succ d)`，这就是**归纳步骤**。为什么这样就够了？因为每一个自然数都可以从 0 开始，一次次取后继得到。

## 在本关使用 `induction n with d hd`

在后继情形中，`d` 是任取的自然数，`hd` 是归纳假设，也就是 `P(d)` 的证明。这里要用 `hd` 证明 `P(succ d)`。Lean 也把 `succ d` 写作 `d.succ`。

```lean
零情形
⊢ 0 + 0 = 0
```

```lean
后继情形
d : ℕ
hd : 0 + d = d
⊢ 0 + d.succ = d.succ
```"## },
      { lang := "en", title := "What is mathematical induction?",
        body := r##"We want to prove a statement about every natural number n. Call that statement `P(n)`. Here `P(n)` means `0 + n = n`.

First prove the starting case `P(0)`. Then take an arbitrary natural number d. Assuming `P(d)`, prove `P(succ d)`. This proves the implication `P(d) → P(succ d)`. Every natural number can be reached from zero by taking successors, so these two steps cover them all.

## Applying this to the starting goal `induction n with d hd`

In `with d hd`, d names the smaller natural number and hd names the induction hypothesis, a proof of `P(d)`. These names are available in the successor branch. Lean also writes `succ d` as `d.succ`.

```lean
Zero case
⊢ 0 + 0 = 0
```

```lean
Successor case
d : ℕ
hd : 0 + d = d
⊢ 0 + d.succ = d.succ
```"## }
    ]
  | "addition-4" => #[
      { lang := "zh", title := "什么是数学归纳法？",
        body := r##"本关为什么对 c 做归纳？先固定 `a` 和 `b`，把 `(a + b) + c = a + (b + c)` 记作 `P(c)`。在左边的 `(a + b) + c` 和右边的 `b + c` 中，`c` 都是右加数。加法正是对右加数递归定义的，因此按 `c` 是零还是后继分开讨论，两边的加法就都能展开。

归纳证明分两步。先证 `P(0)`，这是**基础情形**。再任取自然数 `d`，假设 `P(d)` 成立，由此证明 `P(succ d)`，这就是**归纳步骤**。为什么这样就够了？因为每一个自然数都可以从 0 开始，一次次取后继得到。

## 在本关使用 `induction c with d hd`

在后继情形中，`d` 是任取的自然数，`hd` 是归纳假设，也就是 `P(d)` 的证明。这里要用 `hd` 证明 `P(succ d)`。Lean 也把 `succ d` 写作 `d.succ`。

```lean
零情形
a b : ℕ
⊢ a + b + 0 = a + (b + 0)
```

```lean
后继情形
a b d : ℕ
hd : a + b + d = a + (b + d)
⊢ a + b + d.succ = a + (b + d.succ)
```"## },
      { lang := "en", title := "What is mathematical induction?",
        body := r##"Why use induction on c here? Fix a and b. Let `P(c)` be `(a + b) + c = a + (b + c)`. Addition recurses on its right argument. On the left, c is the right argument of `(a + b) + c`. On the right, it is the right argument of `b + c`. Writing c as zero or a successor lets us unfold addition on both sides.

First prove the starting case `P(0)`. Then take an arbitrary natural number d. Assuming `P(d)`, prove `P(succ d)`. This proves the implication `P(d) → P(succ d)`. Every natural number can be reached from zero by taking successors, so these two steps cover them all.

## Applying this to the starting goal `induction c with d hd`

In `with d hd`, d names the smaller natural number and hd names the induction hypothesis, a proof of `P(d)`. These names are available in the successor branch. Lean also writes `succ d` as `d.succ`.

```lean
Zero case
a b : ℕ
⊢ a + b + 0 = a + (b + 0)
```

```lean
Successor case
a b d : ℕ
hd : a + b + d = a + (b + d)
⊢ a + b + d.succ = a + (b + d.succ)
```"## }
    ]
  | _ => #[]

def assignWorldReadings (world : World) : World :=
  let (group, description) := match world.id with
    | "tutorial" => ("认识自然数", "用自反性、改写和后继描述自然数。")
    | "addition" => ("算术运算", "用归纳证明加法的交换律和结合律。")
    | "multiplication" => ("算术运算", "从乘法定义推出分配律、交换律和结合律。")
    | "power" => ("算术运算", "从零次幂开始，证明积的乘方、幂的乘方等运算规律。")
    | "implication" => ("推理与顺序", "从假设推出结论，用矛盾证明不相等。")
    | "advaddition" => ("推理与顺序", "消去等式两边共同的加数。")
    | "less-or-equal" => ("推理与顺序", "用见证与加法刻画自然数的大小关系。")
    | "advanced-multiplication" => ("乘法与算法", "研究零因子、非零乘积和乘法消去。")
    | "algorithm" => ("乘法与算法", "化简加法表达式，并用算法判定自然数是否相等。")
    | _ => ("", "")
  { world with group, description, levels := world.levels.map fun level =>
      { level with readings := conceptReadings level.id } }

end NNG
