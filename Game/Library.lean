import Lean4Bricks.Library

namespace NNG
open Lean4Bricks

/-- Reference material, independently verified signatures, and the per-level
unlock lists for the Natural Number Game. -/
def library : Library where
  theorems := #[
    { id := "one_eq_succ_zero",
      signature := "one_eq_succ_zero : 1 = succ 0",
      declaration := "one_eq_succ_zero : 1 = succ 0",
      origin := "tutorial-3",
      meaning := [
        ("zh", "1 是 0 的后继。"),
        ("en", "One is the successor of zero.")
      ],
      rewrite := some { params := #[], left := "1", right := "succ 0", iff := false } },
    { id := "two_eq_succ_one",
      signature := "two_eq_succ_one : 2 = succ 1",
      declaration := "two_eq_succ_one : 2 = succ 1",
      origin := "tutorial-3",
      meaning := [
        ("zh", "2 是 1 的后继。"),
        ("en", "Two is the successor of one.")
      ],
      rewrite := some { params := #[], left := "2", right := "succ 1", iff := false } },
    { id := "three_eq_succ_two",
      signature := "three_eq_succ_two : 3 = succ 2",
      declaration := "three_eq_succ_two : 3 = succ 2",
      origin := "tutorial-3",
      meaning := [
        ("zh", "3 是 2 的后继。"),
        ("en", "Three is the successor of two.")
      ],
      rewrite := some { params := #[], left := "3", right := "succ 2", iff := false } },
    { id := "four_eq_succ_three",
      signature := "four_eq_succ_three : 4 = succ 3",
      declaration := "four_eq_succ_three : 4 = succ 3",
      origin := "tutorial-3",
      meaning := [
        ("zh", "4 是 3 的后继。"),
        ("en", "Four is the successor of three.")
      ],
      rewrite := some { params := #[], left := "4", right := "succ 3", iff := false } },
    { id := "add_zero",
      signature := "add_zero : ∀ (a : ℕ), a + 0 = a",
      declaration := "add_zero (a : ℕ) : a + 0 = a",
      origin := "tutorial-5",
      meaning := [
        ("zh", "任意自然数加 0，结果还是原数。"),
        ("en", "Adding zero on the right leaves the number unchanged.")
      ],
      rewrite := some { params := #["a"], left := "a + 0", right := "a", iff := false } },
    { id := "add_succ",
      signature := "add_succ : ∀ (a b : ℕ), a + b.succ = (a + b).succ",
      declaration := "add_succ (a b : ℕ) : a + b.succ = (a + b).succ",
      origin := "tutorial-7",
      meaning := [
        ("zh", "第二个加数加 1，和也加 1。"),
        ("en", "Increasing the right addend by one increases the sum by one.")
      ],
      rewrite := some { params := #["a", "b"], left := "a + succ b", right := "succ (a + b)", iff := false } },
    { id := "succ_eq_add_one",
      signature := "succ_eq_add_one : ∀ (n : ℕ), n.succ = n + 1",
      declaration := "succ_eq_add_one (n : ℕ) : n.succ = n + 1",
      origin := "tutorial-7",
      meaning := [
        ("zh", "一个自然数的后继就是它加 1 所得的数。"),
        ("en", "The successor of a number equals that number plus one.")
      ],
      rewrite := some { params := #["n"], left := "succ n", right := "n + 1", iff := false } },
    { id := "zero_add",
      signature := "zero_add : ∀ (n : ℕ), 0 + n = n",
      declaration := "zero_add (n : ℕ) : 0 + n = n",
      origin := "addition-1",
      meaning := [
        ("zh", "0 加任意自然数，都等于这个数。"),
        ("en", "Adding a natural number to zero gives that number.")
      ],
      rewrite := some { params := #["n"], left := "0 + n", right := "n", iff := false } },
    { id := "succ_add",
      signature := "succ_add : ∀ (a b : ℕ), a.succ + b = (a + b).succ",
      declaration := "succ_add (a b : ℕ) : a.succ + b = (a + b).succ",
      origin := "addition-2",
      meaning := [
        ("zh", "第一个加数加 1，和也加 1。"),
        ("en", "Increasing the left addend by one increases the sum by one.")
      ],
      rewrite := some { params := #["a", "b"], left := "succ a + b", right := "succ (a + b)", iff := false } },
    { id := "add_comm",
      signature := "add_comm : ∀ (a b : ℕ), a + b = b + a",
      declaration := "add_comm (a b : ℕ) : a + b = b + a",
      origin := "addition-3",
      meaning := [
        ("zh", "交换两个加数的位置，和不变。"),
        ("en", "Swapping the two addends gives the same sum.")
      ],
      rewrite := some { params := #["a", "b"], left := "a + b", right := "b + a", iff := false } },
    { id := "add_assoc",
      signature := "add_assoc : ∀ (a b c : ℕ), a + b + c = a + (b + c)",
      declaration := "add_assoc (a b c : ℕ) : a + b + c = a + (b + c)",
      origin := "addition-4",
      meaning := [
        ("zh", "三个数相加，可以先算前两个，也可以先算后两个。"),
        ("en", "When adding three numbers, you may group the first two or the last two.")
      ],
      rewrite := some { params := #["a", "b", "c"], left := "a + b + c", right := "a + (b + c)", iff := false } },
    { id := "add_right_comm",
      signature := "add_right_comm : ∀ (a b c : ℕ), a + b + c = a + c + b",
      declaration := "add_right_comm (a b c : ℕ) : a + b + c = a + c + b",
      origin := "addition-5",
      meaning := [
        ("zh", "三个数相加，交换后两个加数，和不变。"),
        ("en", "In a sum of three numbers, keep the first term fixed and swap the last two.")
      ],
      rewrite := some { params := #["a", "b", "c"], left := "a + b + c", right := "a + c + b", iff := false } },
    { id := "mul_zero",
      signature := "mul_zero : ∀ (a : ℕ), a * 0 = 0",
      declaration := "mul_zero (a : ℕ) : a * 0 = 0",
      origin := "multiplication-1",
      meaning := [
        ("zh", "任意自然数乘以 0 都等于 0。"),
        ("en", "Multiplying a number by zero on the right gives zero.")
      ],
      rewrite := some { params := #["a"], left := "a * 0", right := "0", iff := false } },
    { id := "mul_succ",
      signature := "mul_succ : ∀ (a b : ℕ), a * b.succ = a * b + a",
      declaration := "mul_succ (a b : ℕ) : a * b.succ = a * b + a",
      origin := "multiplication-1",
      meaning := [
        ("zh", "a * (b + 1) 比 a * b 多一个 a。"),
        ("en", "Increasing the right factor by one adds one copy of the left factor to the product.")
      ],
      rewrite := some { params := #["a", "b"], left := "a * succ b", right := "a * b + a", iff := false } },
    { id := "mul_one",
      signature := "mul_one : ∀ (m : ℕ), m * 1 = m",
      declaration := "mul_one (m : ℕ) : m * 1 = m",
      origin := "multiplication-1",
      meaning := [
        ("zh", "任意自然数乘以 1，都等于原数。"),
        ("en", "Multiplying a number by one on the right gives the same number.")
      ],
      rewrite := some { params := #["m"], left := "m * 1", right := "m", iff := false } },
    { id := "zero_mul",
      signature := "zero_mul : ∀ (m : ℕ), 0 * m = 0",
      declaration := "zero_mul (m : ℕ) : 0 * m = 0",
      origin := "multiplication-2",
      meaning := [
        ("zh", "0 乘以任意自然数都等于 0。"),
        ("en", "Zero times any natural number is zero.")
      ],
      rewrite := some { params := #["m"], left := "0 * m", right := "0", iff := false } },
    { id := "succ_mul",
      signature := "succ_mul : ∀ (a b : ℕ), a.succ * b = a * b + b",
      declaration := "succ_mul (a b : ℕ) : a.succ * b = a * b + b",
      origin := "multiplication-3",
      meaning := [
        ("zh", "(a + 1) * b 比 a * b 多一个 b。"),
        ("en", "Increasing the left factor by one adds one copy of the right factor to the product.")
      ],
      rewrite := some { params := #["a", "b"], left := "succ a * b", right := "a * b + b", iff := false } },
    { id := "mul_comm",
      signature := "mul_comm : ∀ (a b : ℕ), a * b = b * a",
      declaration := "mul_comm (a b : ℕ) : a * b = b * a",
      origin := "multiplication-4",
      meaning := [
        ("zh", "交换两个因数的位置，积不变。"),
        ("en", "Swapping the two factors gives the same product.")
      ],
      rewrite := some { params := #["a", "b"], left := "a * b", right := "b * a", iff := false } },
    { id := "one_mul",
      signature := "one_mul : ∀ (m : ℕ), 1 * m = m",
      declaration := "one_mul (m : ℕ) : 1 * m = m",
      origin := "multiplication-5",
      meaning := [
        ("zh", "1 乘以任意自然数，都等于这个数。"),
        ("en", "One times a natural number is that number.")
      ],
      rewrite := some { params := #["m"], left := "1 * m", right := "m", iff := false } },
    { id := "two_mul",
      signature := "two_mul : ∀ (m : ℕ), 2 * m = m + m",
      declaration := "two_mul (m : ℕ) : 2 * m = m + m",
      origin := "multiplication-6",
      meaning := [
        ("zh", "2 乘以一个数，等于两个这样的数相加。"),
        ("en", "Twice a number is its sum with itself.")
      ],
      rewrite := some { params := #["m"], left := "2 * m", right := "m + m", iff := false } },
    { id := "mul_add",
      signature := "mul_add : ∀ (a b c : ℕ), a * (b + c) = a * b + a * c",
      declaration := "mul_add (a b c : ℕ) : a * (b + c) = a * b + a * c",
      origin := "multiplication-7",
      meaning := [
        ("zh", "用一个数乘两数之和，可以先用这个数分别乘两个加数，再把两个积相加。"),
        ("en", "Multiply a sum on the left by multiplying each addend and adding the products.")
      ],
      rewrite := some { params := #["a", "b", "c"], left := "a * (b + c)", right := "a * b + a * c", iff := false } },
    { id := "add_mul",
      signature := "add_mul : ∀ (a b c : ℕ), (a + b) * c = a * c + b * c",
      declaration := "add_mul (a b c : ℕ) : (a + b) * c = a * c + b * c",
      origin := "multiplication-8",
      meaning := [
        ("zh", "两数之和乘以一个数，可以先把两个加数分别乘以这个数，再把两个积相加。"),
        ("en", "Multiply a sum on the right by multiplying each addend by the same factor and adding the products.")
      ],
      rewrite := some { params := #["a", "b", "c"], left := "(a + b) * c", right := "a * c + b * c", iff := false } },
    { id := "mul_assoc",
      signature := "mul_assoc : ∀ (a b c : ℕ), a * b * c = a * (b * c)",
      declaration := "mul_assoc (a b c : ℕ) : a * b * c = a * (b * c)",
      origin := "multiplication-9",
      meaning := [
        ("zh", "三个数相乘，可以先算前两个，也可以先算后两个。"),
        ("en", "When multiplying three numbers, you may group the first two or the last two.")
      ],
      rewrite := some { params := #["a", "b", "c"], left := "(a * b) * c", right := "a * (b * c)", iff := false } },
    { id := "pow_zero",
      signature := "pow_zero : ∀ (a : ℕ), a ^ 0 = 1",
      declaration := "pow_zero (a : ℕ) : a ^ 0 = 1",
      origin := "power-1",
      meaning := [
        ("zh", "任意自然数的零次幂都等于 1。"),
        ("en", "Any natural number raised to the zeroth power is one.")
      ],
      rewrite := some { params := #["a"], left := "a ^ 0", right := "1", iff := false } },
    { id := "pow_succ",
      signature := "pow_succ : ∀ (a n : ℕ), a ^ n.succ = a ^ n * a",
      declaration := "pow_succ (a n : ℕ) : a ^ n.succ = a ^ n * a",
      origin := "power-1",
      meaning := [
        ("zh", "指数加 1，相当于再乘一次底数。"),
        ("en", "Increasing the exponent by one multiplies the result by the base once more.")
      ],
      rewrite := some { params := #["a", "n"], left := "a ^ (succ n)", right := "a ^ n * a", iff := false } },
    { id := "zero_pow_zero",
      signature := "zero_pow_zero : 0 ^ 0 = 1",
      declaration := "zero_pow_zero : 0 ^ 0 = 1",
      origin := "power-1",
      meaning := [
        ("zh", "在自然数的幂运算中，0 的零次幂等于 1。"),
        ("en", "In this course, zero to the zeroth power equals one.")
      ],
      rewrite := some { params := #[], left := "0 ^ 0", right := "1", iff := false } },
    { id := "pow_succ@2",
      name := "pow_succ",
      signature := "pow_succ : ∀ (a n : ℕ), a ^ n.succ = a ^ n * a",
      declaration := "pow_succ (a n : ℕ) : a ^ n.succ = a ^ n * a",
      origin := "power-2",
      meaning := [
        ("zh", "指数加 1，相当于再乘一次底数。"),
        ("en", "Increasing the exponent by one multiplies the result by the base once more.")
      ],
      rewrite := some { params := #["a", "n"], left := "a ^ (succ n)", right := "a ^ n * a", iff := false } },
    { id := "zero_pow_succ",
      signature := "zero_pow_succ : ∀ (m : ℕ), 0 ^ m.succ = 0",
      declaration := "zero_pow_succ (m : ℕ) : 0 ^ m.succ = 0",
      origin := "power-2",
      meaning := [
        ("zh", "0 的任意正整数次幂都等于 0。"),
        ("en", "Zero raised to any positive natural-number exponent is zero.")
      ],
      rewrite := some { params := #["m"], left := "0 ^ (succ m)", right := "0", iff := false } },
    { id := "pow_one",
      signature := "pow_one : ∀ (a : ℕ), a ^ 1 = a",
      declaration := "pow_one (a : ℕ) : a ^ 1 = a",
      origin := "power-3",
      meaning := [
        ("zh", "一个数的一次幂等于它本身。"),
        ("en", "Raising a number to the first power gives the number itself.")
      ],
      rewrite := some { params := #["a"], left := "a ^ 1", right := "a", iff := false } },
    { id := "one_pow",
      signature := "one_pow : ∀ (m : ℕ), 1 ^ m = 1",
      declaration := "one_pow (m : ℕ) : 1 ^ m = 1",
      origin := "power-4",
      meaning := [
        ("zh", "1 的任意自然数次幂都等于 1。"),
        ("en", "One raised to any natural-number exponent is one.")
      ],
      rewrite := some { params := #["m"], left := "1 ^ m", right := "1", iff := false } },
    { id := "pow_two",
      signature := "pow_two : ∀ (a : ℕ), a ^ 2 = a * a",
      declaration := "pow_two (a : ℕ) : a ^ 2 = a * a",
      origin := "power-5",
      meaning := [
        ("zh", "一个数的平方等于它与自身的乘积。"),
        ("en", "Squaring a number means multiplying it by itself.")
      ],
      rewrite := some { params := #["a"], left := "a ^ 2", right := "a * a", iff := false } },
    { id := "pow_add",
      signature := "pow_add : ∀ (a m n : ℕ), a ^ (m + n) = a ^ m * a ^ n",
      declaration := "pow_add (a m n : ℕ) : a ^ (m + n) = a ^ m * a ^ n",
      origin := "power-6",
      meaning := [
        ("zh", "同底数幂相乘，底数不变，指数相加。"),
        ("en", "Multiplying powers with the same base adds their exponents.")
      ],
      rewrite := some { params := #["a", "m", "n"], left := "a ^ (m + n)", right := "a ^ m * a ^ n", iff := false } },
    { id := "mul_pow",
      signature := "mul_pow : ∀ (a b n : ℕ), (a * b) ^ n = a ^ n * b ^ n",
      declaration := "mul_pow (a b n : ℕ) : (a * b) ^ n = a ^ n * b ^ n",
      origin := "power-7",
      meaning := [
        ("zh", "积的幂等于各因数同次幂的积。"),
        ("en", "A power of a product equals the product of the same powers of its factors.")
      ],
      rewrite := some { params := #["a", "b", "n"], left := "(a * b) ^ n", right := "a ^ n * b ^ n", iff := false } },
    { id := "pow_pow",
      signature := "pow_pow : ∀ (a m n : ℕ), (a ^ m) ^ n = a ^ (m * n)",
      declaration := "pow_pow (a m n : ℕ) : (a ^ m) ^ n = a ^ (m * n)",
      origin := "power-8",
      meaning := [
        ("zh", "幂的乘方，底数不变，指数相乘。"),
        ("en", "Raising a power to another power multiplies the exponents.")
      ],
      rewrite := some { params := #["a", "m", "n"], left := "(a ^ m) ^ n", right := "a ^ (m * n)", iff := false } },
    { id := "add_sq",
      signature := "add_sq : ∀ (a b : ℕ), (a + b) ^ 2 = a ^ 2 + b ^ 2 + 2 * a * b",
      declaration := "add_sq (a b : ℕ) : (a + b) ^ 2 = a ^ 2 + b ^ 2 + 2 * a * b",
      origin := "power-9",
      meaning := [
        ("zh", "两数和的平方，等于两数的平方和加上它们乘积的两倍。"),
        ("en", "The square of a sum equals the two squares plus twice the product.")
      ],
      rewrite := some { params := #["a", "b"], left := "(a + b) ^ 2", right := "a ^ 2 + b ^ 2 + 2 * a * b", iff := false } },
    { id := "succ_eq_add_one@2",
      name := "succ_eq_add_one",
      signature := "succ_eq_add_one : ∀ (a : ℕ), a.succ = a + 1",
      declaration := "succ_eq_add_one (a : ℕ) : a.succ = a + 1",
      origin := "tutorial-7",
      meaning := [
        ("zh", "一个自然数的后继就是它加 1 所得的数。"),
        ("en", "The successor of a number equals that number plus one.")
      ],
      rewrite := some { params := #["a"], left := "succ a", right := "a + 1", iff := false } },
    { id := "succ_inj",
      signature := "succ_inj : ∀ (a b : ℕ), a.succ = b.succ → a = b",
      declaration := "succ_inj (a b : ℕ) (h : a.succ = b.succ) : a = b",
      origin := "implication-4",
      meaning := [
        ("zh", "若两个自然数的后继相等，这两个数也相等。"),
        ("en", "If two successors are equal, the numbers they came from are equal.")
      ] },
    { id := "zero_ne_succ",
      signature := "zero_ne_succ : ∀ (a : ℕ), 0 ≠ a.succ",
      declaration := "zero_ne_succ (a : ℕ) : 0 ≠ a.succ",
      origin := "implication-9",
      meaning := [
        ("zh", "0 不等于任何自然数的后继。"),
        ("en", "Zero is distinct from every successor.")
      ] },
    { id := "zero_ne_one",
      signature := "zero_ne_one : 0 ≠ 1",
      declaration := "zero_ne_one : 0 ≠ 1",
      origin := "implication-9",
      meaning := [
        ("zh", "0 不等于 1。"),
        ("en", "Zero is distinct from one.")
      ] },
    { id := "one_ne_zero",
      signature := "one_ne_zero : 1 ≠ 0",
      declaration := "one_ne_zero : 1 ≠ 0",
      origin := "implication-10",
      meaning := [
        ("zh", "1 不等于 0。"),
        ("en", "One is distinct from zero.")
      ] },
    { id := "succ_ne_zero",
      signature := "succ_ne_zero : ∀ (a : ℕ), a.succ ≠ 0",
      declaration := "succ_ne_zero (a : ℕ) : a.succ ≠ 0",
      origin := "algorithm-6",
      meaning := [
        ("zh", "任何自然数的后继都不等于 0。"),
        ("en", "Every successor is distinct from zero.")
      ] },
    { id := "add_right_cancel",
      signature := "add_right_cancel : ∀ (a b n : ℕ), a + n = b + n → a = b",
      declaration := "add_right_cancel (a b n : ℕ) : a + n = b + n → a = b",
      origin := "advaddition-1",
      meaning := [
        ("zh", "若 a + n = b + n，就可以消去两边的 n，得到 a = b。"),
        ("en", "Equal sums with the same right addend have equal left addends.")
      ] },
    { id := "add_left_cancel",
      signature := "add_left_cancel : ∀ (a b n : ℕ), n + a = n + b → a = b",
      declaration := "add_left_cancel (a b n : ℕ) : n + a = n + b → a = b",
      origin := "advaddition-2",
      meaning := [
        ("zh", "若 n + a = n + b，就可以消去两边的 n，得到 a = b。"),
        ("en", "Equal sums with the same left addend have equal right addends.")
      ] },
    { id := "add_left_eq_self",
      signature := "add_left_eq_self : ∀ (x y : ℕ), x + y = y → x = 0",
      declaration := "add_left_eq_self (x y : ℕ) : x + y = y → x = 0",
      origin := "advaddition-3",
      meaning := [
        ("zh", "如果 x + y = y，那么 x 一定是 0。"),
        ("en", "If a sum equals its right addend, its left addend must be zero.")
      ] },
    { id := "add_right_eq_self",
      signature := "add_right_eq_self : ∀ (x y : ℕ), x + y = x → y = 0",
      declaration := "add_right_eq_self (x y : ℕ) : x + y = x → y = 0",
      origin := "advaddition-4",
      meaning := [
        ("zh", "如果 x + y = x，那么 y 一定是 0。"),
        ("en", "If a sum equals its left addend, its right addend must be zero.")
      ] },
    { id := "add_right_eq_zero",
      signature := "add_right_eq_zero : ∀ (a b : ℕ), a + b = 0 → a = 0",
      declaration := "add_right_eq_zero (a b : ℕ) : a + b = 0 → a = 0",
      origin := "advaddition-5",
      meaning := [
        ("zh", "两个自然数相加等于 0，第一个加数一定是 0。"),
        ("en", "If two natural numbers sum to zero, the left addend must be zero.")
      ] },
    { id := "add_left_eq_zero",
      signature := "add_left_eq_zero : ∀ (a b : ℕ), a + b = 0 → b = 0",
      declaration := "add_left_eq_zero (a b : ℕ) : a + b = 0 → b = 0",
      origin := "advaddition-6",
      meaning := [
        ("zh", "两个自然数相加等于 0，第二个加数一定是 0。"),
        ("en", "If two natural numbers sum to zero, the right addend must be zero.")
      ] },
    { id := "le_refl",
      signature := "le_refl : ∀ (x : ℕ), x ≤ x",
      declaration := "le_refl (x : ℕ) : x ≤ x",
      origin := "less-or-equal-1",
      meaning := [
        ("zh", "对任意自然数 x，都有 x ≤ x。"),
        ("en", "Every natural number is less than or equal to itself.")
      ] },
    { id := "zero_le",
      signature := "zero_le : ∀ (x : ℕ), 0 ≤ x",
      declaration := "zero_le (x : ℕ) : 0 ≤ x",
      origin := "less-or-equal-2",
      meaning := [
        ("zh", "任意自然数都大于或等于 0。"),
        ("en", "Zero is less than or equal to every natural number.")
      ] },
    { id := "le_succ_self",
      signature := "le_succ_self : ∀ (x : ℕ), x ≤ x.succ",
      declaration := "le_succ_self (x : ℕ) : x ≤ x.succ",
      origin := "less-or-equal-3",
      meaning := [
        ("zh", "对任意自然数 x，都有 x ≤ succ x。"),
        ("en", "Every natural number is less than or equal to its successor.")
      ] },
    { id := "le_trans",
      signature := "le_trans : ∀ (x y z : ℕ), x ≤ y → y ≤ z → x ≤ z",
      declaration := "le_trans (x y z : ℕ) (hxy : x ≤ y) (hyz : y ≤ z) : x ≤ z",
      origin := "less-or-equal-4",
      meaning := [
        ("zh", "若 x ≤ y 且 y ≤ z，则 x ≤ z。"),
        ("en", "Two inequalities with a shared middle number give an inequality from the first number to the last.")
      ] },
    { id := "le_zero",
      signature := "le_zero : ∀ (x : ℕ), x ≤ 0 → x = 0",
      declaration := "le_zero (x : ℕ) (hx : x ≤ 0) : x = 0",
      origin := "less-or-equal-5",
      meaning := [
        ("zh", "如果一个自然数不大于 0，它就只能是 0。"),
        ("en", "A natural number at most zero must equal zero.")
      ] },
    { id := "le_antisymm",
      signature := "le_antisymm : ∀ (x y : ℕ), x ≤ y → y ≤ x → x = y",
      declaration := "le_antisymm (x y : ℕ) (hxy : x ≤ y) (hyx : y ≤ x) : x = y",
      origin := "less-or-equal-6",
      meaning := [
        ("zh", "若 x ≤ y 且 y ≤ x，则 x = y。"),
        ("en", "If each number is at most the other, they are equal.")
      ] },
    { id := "le_total",
      signature := "le_total : ∀ (x y : ℕ), x ≤ y ∨ y ≤ x",
      declaration := "le_total (x y : ℕ) : x ≤ y ∨ y ≤ x",
      origin := "less-or-equal-8",
      meaning := [
        ("zh", "任取两个自然数 x 和 y，x ≤ y 与 y ≤ x 中至少有一个成立。"),
        ("en", "Any two natural numbers are comparable. At least one is less than or equal to the other.")
      ] },
    { id := "le_of_succ_le_succ",
      signature := "le_of_succ_le_succ : ∀ (x y : ℕ), x.succ ≤ y.succ → x ≤ y",
      declaration := "le_of_succ_le_succ (x y : ℕ) (hx : x.succ ≤ y.succ) : x ≤ y",
      origin := "less-or-equal-9",
      meaning := [
        ("zh", "如果 x 的后继不大于 y 的后继，那么 x 也不大于 y。"),
        ("en", "An inequality between two successors implies the same inequality between their predecessors.")
      ] },
    { id := "le_one",
      signature := "le_one : ∀ (x : ℕ), x ≤ 1 → x = 0 ∨ x = 1",
      declaration := "le_one (x : ℕ) (hx : x ≤ 1) : x = 0 ∨ x = 1",
      origin := "less-or-equal-10",
      meaning := [
        ("zh", "不大于 1 的自然数只有 0 和 1。"),
        ("en", "A natural number at most one must be zero or one.")
      ] },
    { id := "le_two",
      signature := "le_two : ∀ (x : ℕ), x ≤ 2 → x = 0 ∨ x = 1 ∨ x = 2",
      declaration := "le_two (x : ℕ) (hx : x ≤ 2) : x = 0 ∨ x = 1 ∨ x = 2",
      origin := "less-or-equal-11",
      meaning := [
        ("zh", "不大于 2 的自然数只有 0、1 和 2。"),
        ("en", "A natural number at most two must be zero, one, or two.")
      ] },
    { id := "mul_le_mul_right",
      signature := "mul_le_mul_right : ∀ (a b t : ℕ), a ≤ b → a * t ≤ b * t",
      declaration := "mul_le_mul_right (a b t : ℕ) (h : a ≤ b) : a * t ≤ b * t",
      origin := "advanced-multiplication-1",
      meaning := [
        ("zh", "不等式两边同时乘以同一个自然数，不等号的方向不变。"),
        ("en", "Multiplying both sides of a natural-number inequality on the right by the same number preserves it.")
      ] },
    { id := "mul_left_ne_zero",
      signature := "mul_left_ne_zero : ∀ (a b : ℕ), a * b ≠ 0 → b ≠ 0",
      declaration := "mul_left_ne_zero (a b : ℕ) (h : a * b ≠ 0) : b ≠ 0",
      origin := "advanced-multiplication-2",
      meaning := [
        ("zh", "如果两个自然数的积不为 0，第二个因数就不为 0。"),
        ("en", "A nonzero product has a nonzero right factor.")
      ] },
    { id := "eq_succ_of_ne_zero",
      signature := "eq_succ_of_ne_zero : ∀ (a : ℕ), a ≠ 0 → ∃ n, a = n.succ",
      declaration := "eq_succ_of_ne_zero (a : ℕ) (ha : a ≠ 0) : ∃ n, a = n.succ",
      origin := "advanced-multiplication-3",
      meaning := [
        ("zh", "每个非零自然数都是某个自然数的后继。"),
        ("en", "Every nonzero natural number is the successor of some natural number.")
      ] },
    { id := "one_le_of_ne_zero",
      signature := "one_le_of_ne_zero : ∀ (a : ℕ), a ≠ 0 → 1 ≤ a",
      declaration := "one_le_of_ne_zero (a : ℕ) (ha : a ≠ 0) : 1 ≤ a",
      origin := "advanced-multiplication-4",
      meaning := [
        ("zh", "非零自然数都大于或等于 1。"),
        ("en", "A nonzero natural number is at least one.")
      ] },
    { id := "le_mul_right",
      signature := "le_mul_right : ∀ (a b : ℕ), a * b ≠ 0 → a ≤ a * b",
      declaration := "le_mul_right (a b : ℕ) (h : a * b ≠ 0) : a ≤ a * b",
      origin := "advanced-multiplication-5",
      meaning := [
        ("zh", "若两个自然数的积不为 0，这个积就不小于第一个因数。"),
        ("en", "A nonzero product is at least as large as its left factor.")
      ] },
    { id := "mul_right_eq_one",
      signature := "mul_right_eq_one : ∀ (x y : ℕ), x * y = 1 → x = 1",
      declaration := "mul_right_eq_one (x y : ℕ) (h : x * y = 1) : x = 1",
      origin := "advanced-multiplication-6",
      meaning := [
        ("zh", "两个自然数相乘等于 1，第一个因数一定是 1。"),
        ("en", "If a product of natural numbers is one, its left factor must be one.")
      ] },
    { id := "mul_ne_zero",
      signature := "mul_ne_zero : ∀ (a b : ℕ), a ≠ 0 → b ≠ 0 → a * b ≠ 0",
      declaration := "mul_ne_zero (a b : ℕ) (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0",
      origin := "advanced-multiplication-7",
      meaning := [
        ("zh", "两个非零自然数的积不为 0。"),
        ("en", "Multiplying two nonzero natural numbers gives a nonzero product.")
      ] },
    { id := "mul_eq_zero",
      signature := "mul_eq_zero : ∀ (a b : ℕ), a * b = 0 → a = 0 ∨ b = 0",
      declaration := "mul_eq_zero (a b : ℕ) (h : a * b = 0) : a = 0 ∨ b = 0",
      origin := "advanced-multiplication-8",
      meaning := [
        ("zh", "两个自然数相乘等于 0，至少有一个因数是 0。"),
        ("en", "If a product of two natural numbers is zero, at least one factor must be zero.")
      ] },
    { id := "mul_left_cancel",
      signature := "mul_left_cancel : ∀ (a b c : ℕ), a ≠ 0 → a * b = a * c → b = c",
      declaration := "mul_left_cancel (a b c : ℕ) (ha : a ≠ 0) (h : a * b = a * c) : b = c",
      origin := "advanced-multiplication-9",
      meaning := [
        ("zh", "若 a 不为 0，且 a * b = a * c，就可以消去两边的 a，得到 b = c。"),
        ("en", "Equal products with the same nonzero left factor have equal right factors.")
      ] },
    { id := "add_left_comm",
      signature := "add_left_comm : ∀ (a b c : ℕ), a + (b + c) = b + (a + c)",
      declaration := "add_left_comm (a b c : ℕ) : a + (b + c) = b + (a + c)",
      origin := "algorithm-1",
      meaning := [
        ("zh", "三个数相加，交换前两个加数，和不变。"),
        ("en", "In a sum of three numbers, keep the last term fixed and swap the first two.")
      ],
      rewrite := some { params := #["a", "b", "c"], left := "a + (b + c)", right := "b + (a + c)", iff := false } },
    { id := "pred_succ",
      signature := "pred_succ : ∀ (n : ℕ), pred n.succ = n",
      declaration := "pred_succ (n : ℕ) : pred n.succ = n",
      origin := "algorithm-5",
      meaning := [
        ("zh", "一个数的后继的前驱，就是这个数本身。"),
        ("en", "Taking the predecessor of a successor gives back the original number.")
      ],
      rewrite := some { params := #["n"], left := "pred (succ n)", right := "n", iff := false } },
    { id := "is_zero_zero",
      signature := "is_zero_zero : is_zero 0 = True",
      declaration := "is_zero_zero : is_zero 0 = True",
      origin := "algorithm-6",
      meaning := [
        ("zh", "对 0 使用 is_zero，得到 True。"),
        ("en", "The course predicate that tests for zero gives True at zero.")
      ],
      rewrite := some { params := #[], left := "is_zero 0", right := "True", iff := false } },
    { id := "is_zero_succ",
      signature := "is_zero_succ : ∀ (n : ℕ), is_zero n.succ = False",
      declaration := "is_zero_succ (n : ℕ) : is_zero n.succ = False",
      origin := "algorithm-6",
      meaning := [
        ("zh", "对任意自然数的后继使用 is_zero，得到 False。"),
        ("en", "The course predicate that tests for zero gives False at every successor.")
      ],
      rewrite := some { params := #["n"], left := "is_zero (succ n)", right := "False", iff := false } },
    { id := "succ_ne_succ",
      signature := "succ_ne_succ : ∀ (m n : ℕ), m ≠ n → m.succ ≠ n.succ",
      declaration := "succ_ne_succ (m n : ℕ) (h : m ≠ n) : m.succ ≠ n.succ",
      origin := "algorithm-7",
      meaning := [
        ("zh", "两个不同的自然数，其后继也不同。"),
        ("en", "Different natural numbers have different successors.")
      ] }
  ]
  definitions := #[
    { id := "conjunction", label := "∧ · And", signature := "And (P Q : Prop) : Prop",
      origin := "workshop-3", meaning := [
        ("zh", "证明 P ∧ Q 需要一对证明。若 h : P ∧ Q，h.left 证明 P，h.right 证明 Q。"),
        ("en", "A proof of P ∧ Q is a pair. For h : P ∧ Q, h.left proves P and h.right proves Q.")] },
    { id := "conditional", label := "if · ite", signature := "@ite : {α : Sort u} → (p : Prop) → [Decidable p] → α → α → α",
      origin := "workshop-5", meaning := [
        ("zh", "当 p 成立时取 x，否则取 y。Decidable p 提供对这个条件的判定。"),
        ("en", "Take x when p holds and y otherwise. Decidable p supplies the decision for this condition.")] },
    { id := "equality",
      label := "= · Eq",
      signature := "@Eq : {α : Sort u_1} → α → α → Prop",
      origin := "tutorial-1",
      meaning := [
        ("zh", "a = b 表示 a 和 b 相等。等号两边的式子必须具有相同的类型。"),
        ("en", "Equality of two terms of the same type.")
      ] },
    { id := "numbers",
      label := "ℕ · MyNat",
      signature := "MyNat : Type",
      origin := "tutorial-1",
      meaning := [
        ("zh", "游戏中的自然数，由零和后继构成。"),
        ("en", "The game’s natural numbers are built from zero and successors.")
      ],
      source := "inductive MyNat",
      doc := "MyNat",
      revisit := "tutorial-3",
      «example» := "(2 : ℕ) = succ (succ 0)" },
    { id := "zero",
      label := "0 · MyNat.zero",
      signature := "MyNat.zero : ℕ",
      origin := "tutorial-1",
      meaning := [
        ("zh", "自然数的起点，记作 0。"),
        ("en", "The constructor for the natural number zero.")
      ],
      doc := "MyNat",
      revisit := "tutorial-3",
      «example» := "(0 : ℕ) = MyNat.zero" },
    { id := "successor",
      label := "succ · MyNat.succ",
      signature := "MyNat.succ : ℕ → ℕ",
      origin := "tutorial-1",
      meaning := [
        ("zh", "succ n 表示紧接在 n 后面的自然数，也就是 n 的后继。"),
        ("en", "Construct the successor of a natural number.")
      ],
      doc := "MyNat",
      revisit := "tutorial-3",
      «example» := "succ 0 = (1 : ℕ)" },
    { id := "addition",
      label := "+ · MyNat.add",
      signature := "MyNat.add (x : ℕ) : ℕ → ℕ",
      origin := "tutorial-1",
      meaning := [
        ("zh", "加法按第二个加数递归定义。a + 0 等于 a；要算 a + succ b，就先算 a + b，再取这个和的后继。"),
        ("en", "To compute a + b, look at b. At zero, return a. At succ n, first compute a + n and then take the successor of that sum. The original game gives these two rules as add_zero and add_succ. Here they follow from the recursive definition.")
      ],
      source := "def MyNat.add",
      doc := "Add",
      revisit := "tutorial-5",
      «example» := "3 + succ 0 = succ (3 + 0)" },
    { id := "multiplication",
      label := "* · MyNat.mul",
      signature := "MyNat.mul (x : ℕ) : ℕ → ℕ",
      origin := "tutorial-1",
      meaning := [
        ("zh", "乘法按第二个因数递归定义。a * 0 等于 0，a * succ b 等于 a * b 再加一个 a。"),
        ("en", "Recurse on the right factor, adding another copy of the left factor at each successor.")
      ],
      source := "def MyNat.mul",
      doc := "Mul",
      revisit := "multiplication-1",
      «example» := "3 * succ 0 = 3 * 0 + 3" },
    { id := "power",
      label := "^ · MyNat.pow",
      signature := "MyNat.pow (a : ℕ) : ℕ → ℕ",
      origin := "power-1",
      meaning := [
        ("zh", "任何自然数的零次幂都等于 1。指数每增加 1，就把原来的结果再乘一次底数。"),
        ("en", "The zeroth power is one; at each successor exponent multiply by the base once more.")
      ],
      source := "def MyNat.pow",
      doc := "Pow" },
    { id := "ne",
      label := "≠ · Ne",
      signature := "@Ne : {α : Sort u_1} → α → α → Prop",
      origin := "power-10",
      meaning := [
        ("zh", "a ≠ b 表示 a 与 b 不相等，即从 a = b 可以推出矛盾。"),
        ("en", "The proposition a ≠ b means a = b → False.")
      ],
      doc := "Ne" },
    { id := "implication",
      label := "P → Q",
      signature := "fun P Q => P → Q : Prop → Prop → Prop",
      origin := "implication-3",
      meaning := [
        ("zh", "P → Q 表示“若 P 成立，则 Q 成立”。在 Lean 中，它的证明是一个函数，能把 P 的证明变成 Q 的证明。"),
        ("en", "An implication is a function type. It takes evidence of P to evidence of Q.")
      ] },
    { id := "false",
      label := "False",
      signature := "False : Prop",
      origin := "implication-8",
      meaning := [
        ("zh", "False 表示假命题。从假设推出 False，就说明这些假设彼此矛盾。"),
        ("en", "A proposition with no constructors, often the goal when deriving a contradiction.")
      ] },
    { id := "not",
      label := "¬ · Not",
      signature := "Not (a : Prop) : Prop",
      origin := "implication-8",
      meaning := [
        ("zh", "¬ P 表示“P 不成立”。要证明它，可以先假设 P 成立，再推出矛盾。"),
        ("en", "The proposition ¬P is defined as P → False.")
      ] },
    { id := "ne@2",
      name := "ne",
      label := "≠ · Ne",
      signature := "@Ne : {α : Sort u_1} → α → α → Prop",
      origin := "implication-8",
      meaning := [
        ("zh", "a ≠ b 表示 a 与 b 不相等，即从 a = b 可以推出矛盾。"),
        ("en", "The proposition a ≠ b means a = b → False.")
      ],
      doc := "Ne" },
    { id := "true",
      label := "True",
      signature := "True : Prop",
      origin := "algorithm-6",
      meaning := [
        ("zh", "True 表示真命题。可以用 True.intro 直接证明。"),
        ("en", "The proposition proved by True.intro.")
      ] },
    { id := "order",
      label := "≤ · LE.le",
      signature := "LE.le : ℕ → ℕ → Prop",
      origin := "less-or-equal-1",
      meaning := [
        ("zh", "对自然数来说，a ≤ b 意味着存在自然数 d，使得 b = a + d。"),
        ("en", "For these natural numbers, a ≤ b means that there exists d with b = a + d.")
      ],
      doc := "LE" },
    { id := "exists",
      label := "∃ · Exists",
      signature := "@Exists : {α : Sort u_1} → (α → Prop) → Prop",
      origin := "less-or-equal-1",
      meaning := [
        ("zh", "∃ x, P x 表示“至少有一个 x 满足 P”。证明时先给出这样的 x，再证明它满足 P。"),
        ("en", "An existential claim requires a witness together with evidence that it has the stated property.")
      ] },
    { id := "or",
      label := "∨ · Or",
      signature := "Or (a b : Prop) : Prop",
      origin := "less-or-equal-7",
      meaning := [
        ("zh", "P ∨ Q 表示“P 或 Q 成立”。证明其中任意一个就够了。"),
        ("en", "A disjunction is built from evidence for either the left or the right alternative.")
      ] },
    { id := "predecessor",
      label := "pred",
      signature := "pred : ℕ → ℕ",
      origin := "algorithm-5",
      meaning := [
        ("zh", "pred 取自然数的前驱。例如，pred (succ n) = n。本关特别约定 pred 0 = 37。"),
        ("en", "The course predecessor sends succ n to n. This exercise deliberately defines pred 0 as 37.")
      ] },
    { id := "is-zero",
      label := "is_zero",
      signature := "is_zero : ℕ → Prop",
      origin := "algorithm-6",
      meaning := [
        ("zh", "is_zero 表示“这个数是零”。它在 0 上取值为 True，在任何数的后继上取值为 False。"),
        ("en", "A predicate on natural numbers, returning True at zero and False at successors.")
      ] },
    { id := "decidable-eq",
      label := "gameDecEq",
      signature := "gameDecEq (a b : ℕ) : Decidable (a = b)",
      origin := "algorithm-8",
      meaning := [
        ("zh", "gameDecEq 判断两个自然数是否相等，同时给出相等或不相等的证明。"),
        ("en", "Compare two course natural numbers, returning evidence of equality or of inequality.")
      ] }
  ]
  tactics := #[
    { id := "calc", origin := "workshop-1", «example» := "calc\n  a = b := hab\n  _ = c := hbc",
      meaning := [("zh", "把等式分成首尾相接的几段。每行写一个等式，用 := 给出这一段的证明。下一行的 _ 接着上一行的右端。"),
        ("en", "Break the equality into links. Justify each link after :=. The next line starts with an underscore standing for the previous right endpoint.")] },
    { id := "constructor", origin := "workshop-3", «example» := "constructor",
      meaning := [("zh", "用构造子建立目标。对于 P ∧ Q，先留下 P，再留下 Q，需要分别证明。"),
        ("en", "Build the goal with a constructor. For P ∧ Q this leaves two obligations in order, P and then Q.")] },
    { id := "refine", origin := "workshop-3", «example» := "refine ⟨h.right, ?_⟩",
      meaning := [("zh", "写出证明中已经知道的部分，用 ?_ 标出空位。Lean 根据目标推断每个空位的类型，仍需填写的空位成为新目标。"),
        ("en", "Write the parts of a proof you know and mark a hole with ?_. Lean infers its type from the surrounding goal. Each unresolved hole becomes a new goal.")] },
    { id := "if", origin := "workshop-5", «example» := "if hp : p then\n  simpa only [if_pos hp] using h\nelse\n  exact if_neg hp",
      meaning := [("zh", "把两段证明写在条件的两个分支里。then 中 hp 证明 p，else 中 hp 证明 ¬p。每一段都要完成同一个原目标。"),
        ("en", "Write a proof of the original goal in each arm. The name hp proves p in the then arm and its negation in the else arm. Both arms must finish.")] },
    { id := "split", origin := "workshop-5", «example» := "split",
      meaning := [("zh", "沿目标中已有的 if 或 match 拆成分支。每个分支中，条件式会化为该分支的结果。"),
        ("en", "Split on an if or match already in the target. In each branch the expression reduces to its corresponding result.")] },
    { id := "rfl",
      meaning := [
        ("zh", "等号两边本来就是同一个式子时，用 rfl 即可证明。这用的是等号的自反性。"),
        ("en", "When both sides of an equality are the same expression, rfl closes the goal by reflexivity. Compare the sides before doing any arithmetic.")
      ],
      origin := "tutorial-1",
      «example» := "rfl" },
    { id := "rw",
      meaning := [
        ("zh", "若 h : A = B，rw [h] 把目标中匹配的 A 换成 B，rw [← h] 则把 B 换成 A。要改写假设 hx，用 rw [h] at hx。"),
        ("en", "Given h : A = B, rw [h] replaces matching A with B. Use rw [← h] to replace B with A, or rw [h] at hx to rewrite the hypothesis hx.")
      ],
      origin := "tutorial-2",
      «example» := "rw [h]" },
    { id := "nth_rewrite",
      meaning := [
        ("zh", "同一个式子出现多次时，可以只改其中一处。匹配位置从 1 开始数，nth_rewrite 2 [h] 只改第二处。"),
        ("en", "When an expression occurs several times, count the matches starting at 1. nth_rewrite 2 [h] rewrites just the second match.")
      ],
      origin := "tutorial-8",
      «example» := "nth_rewrite 2 [two_eq_succ_one]" },
    { id := "induction",
      meaning := [
        ("zh", "对自然数 n 做归纳，先证 n = 0 的情形，再证后继情形。induction n with d hd 中，d 是任意自然数，hd 是归纳假设。用 hd 证明结论对 succ d 也成立。"),
        ("en", "Induction gives a zero case and a successor case. In with d hd, d names the smaller natural number and hd is a proof of the claim for d. Use hd to prove the claim for succ d.")
      ],
      origin := "addition-1",
      «example» := "induction n with d hd" },
    { id := "repeat",
      meaning := [
        ("zh", "反复执行指定策略，直到这一步不能再用。"),
        ("en", "Repeatedly apply a tactic until it no longer succeeds.")
      ],
      origin := "power-7",
      «example» := "repeat rw [mul_assoc]" },
    { id := "xyzzy",
      meaning := [
        ("zh", "完成费马大定理这一关的剧情彩蛋。这里记录的是剧情进度。"),
        ("en", "Trigger the Fermat epilogue. This action records story completion.")
      ],
      origin := "power-10",
      «example» := "xyzzy" },
    { id := "exact",
      meaning := [
        ("zh", "若假设 h 恰好就是要证的命题，用 exact h 即可。也可以给出一个已经证明的定理。"),
        ("en", "When the type of a hypothesis or theorem matches the goal, give its name or proof term to exact. Compare what follows the colon with the current goal.")
      ],
      origin := "implication-1",
      «example» := "exact h1" },
    { id := "apply",
      meaning := [
        ("zh", "若 h : P → Q，要证 Q，可用 apply h 将目标化为 P。若已有 hp : P，用 apply h at hp 可把 hp 改为 Q 的证明。"),
        ("en", "If h takes a proof of P to a proof of Q, use apply h on a goal Q to leave P to prove. If you already have hp : P, apply h at hp changes hp into evidence for Q.")
      ],
      origin := "implication-3",
      «example» := "apply h2 at h1" },
    { id := "intro",
      meaning := [
        ("zh", "要证 P → Q，用 intro h 引入假设 h : P，接下来只需证明 Q。目标以“对任意 x”开头时，也可用 intro x 引入这个变量。"),
        ("en", "For a goal P → Q, intro h adds h : P to the assumptions and leaves Q to prove. It can also name an input of a universally quantified goal.")
      ],
      origin := "implication-6",
      «example» := "intro h" },
    { id := "symm",
      meaning := [
        ("zh", "symm 交换等式两边。比如，要证 b = a，而手里的定理写成 a = b，就可以先用 symm。"),
        ("en", "Use symm when a known fact points the other way. For instance, it changes a goal b = a into a = b.")
      ],
      origin := "implication-10",
      «example» := "symm" },
    { id := "cases",
      meaning := [
        ("zh", "对自然数用 cases，可以分零和后继两种情况讨论。对假设 h : P ∨ Q 用 cases，则分 P 成立和 Q 成立两种情况。"),
        ("en", "Inspect how an object was constructed. A natural number gives zero and successor cases. A hypothesis h : P ∨ Q gives one case assuming P and one assuming Q.")
      ],
      origin := "advaddition-5",
      «example» := "cases b with d" },
    { id := "use",
      meaning := [
        ("zh", "要证明某个对象存在，先给出一个具体的候选值。例如，use 0 表示选 0，接下来要证明 0 满足所要求的条件。"),
        ("en", "For an existential goal, choose a witness. With use 0 the remaining task is to prove the required property for 0.")
      ],
      origin := "less-or-equal-1",
      «example» := "use 0" },
    { id := "obtain",
      meaning := [
        ("zh", "若 h 说明存在满足条件的对象，obtain ⟨d, hd⟩ := h 就给这个对象取名 d，给它满足条件的证明取名 hd。"),
        ("en", "Given h asserting existence, obtain ⟨d, hd⟩ := h names the witness d and its evidence hd for use in later steps.")
      ],
      origin := "less-or-equal-4",
      «example» := "obtain ⟨a, ha⟩ := hxy" },
    { id := "have",
      meaning := [
        ("zh", "用 have 给中间结论取名。已有证明 t 时可写 have hp := t；要先证一个命题 P，可写 have hp : P，然后给出证明。"),
        ("en", "Name an intermediate fact for later steps. Write have hp := t to save existing evidence, or have hp : P and supply a proof of P.")
      ],
      origin := "less-or-equal-6",
      «example» := "have hs := add_right_eq_self x (a + b) hb" },
    { id := "right",
      meaning := [
        ("zh", "要证 P ∨ Q，若打算证明 Q，就用 right。接下来的目标是 Q。"),
        ("en", "For a goal P ∨ Q, choose the right alternative. After right, the remaining goal is Q.")
      ],
      origin := "less-or-equal-7",
      «example» := "right" },
    { id := "left",
      meaning := [
        ("zh", "要证 P ∨ Q，若打算证明 P，就用 left。接下来的目标是 P。"),
        ("en", "For a goal P ∨ Q, choose the left alternative. After left, the remaining goal is P.")
      ],
      origin := "less-or-equal-7",
      «example» := "left" },
    { id := "rcases",
      meaning := [
        ("zh", "按指定的形式拆开假设。h₁ | h₂ 表示分两种情况讨论，⟨a, ha⟩ 表示取出一个对象 a 以及它满足条件的证明 ha。"),
        ("en", "Break a hypothesis into named pieces. The pattern h₁ | h₂ describes two alternatives. The pattern ⟨a, ha⟩ extracts a witness and its evidence.")
      ],
      origin := "less-or-equal-8",
      «example» := "rcases hd with h1 | h2" },
    { id := "tauto",
      meaning := [
        ("zh", "用命题逻辑自动推理。例如，假设中同时有 P 和 ¬ P 时，可以用 tauto 从矛盾推出结论。"),
        ("en", "Try to solve the goal by propositional reasoning.")
      ],
      origin := "advanced-multiplication-3",
      «example» := "tauto" },
    { id := "by_cases",
      meaning := [
        ("zh", "by_cases h : P 把证明分成两种情况。在第一种情况下可以用 h : P，在第二种情况下可以用 h : ¬ P。两种情况都要证明。"),
        ("en", "Choose a proposition P and prove two cases. The first assumes h : P and the second h : ¬ P. Both cases must be proved.")
      ],
      origin := "advanced-multiplication-8",
      «example» := "by_cases h : a = 0" },
    { id := "simp",
      meaning := [
        ("zh", "反复使用化简规则整理目标。写 simp [h] 可以把 h 加入这次化简。"),
        ("en", "Add facts to the simplifier and let it apply rules repeatedly. With simp [h], Lean can use h together with its existing simplification rules.")
      ],
      origin := "algorithm-3",
      «example» := "simp [add_left_comm, add_comm]" },
    { id := "simp_add",
      meaning := [
        ("zh", "用加法结合律、交换律和左交换律整理加数的顺序和括号。"),
        ("en", "This course tactic uses associativity, commutativity, and left commutativity to arrange sums in a common order and grouping.")
      ],
      origin := "algorithm-4",
      «example» := "simp_add" },
    { id := "trivial",
      meaning := [
        ("zh", "当目标已经化为 True 时，用 trivial 即可完成证明。"),
        ("en", "In this level, use trivial to finish once the goal has become True.")
      ],
      origin := "algorithm-6",
      «example» := "trivial" },
    { id := "contrapose",
      meaning := [
        ("zh", "用逆否命题来证明原命题。若已知 h : P，目标是 Q，就改为从 ¬ Q 推出 ¬ P。"),
        ("en", "With h : P and a goal Q, contraposition lets you reason from ¬ Q toward ¬ P. Look at the new assumption and goal before continuing.")
      ],
      origin := "algorithm-7",
      «example» := "contrapose h" },
    { id := "decide",
      meaning := [
        ("zh", "如果待证命题可以直接计算判定，decide 会让 Lean 算出结果。例如，具体数字之间的等式就可以这样证明。"),
        ("en", "For a proposition with a decision procedure, Lean can compute its truth and supply evidence. With concrete numbers, predict the answer before using decide.")
      ],
      origin := "algorithm-8",
      «example» := "decide" }
  ]
  examples := #[
    { kind := "calc",
      title := [
        ("zh", "用两个等式推出第三个等式"),
        ("en", "Chain two equalities")
      ],
      header := "example (a b c : Nat) (hab : a = b) (hbc : b = c) : a = c := by",
      body := "calc\n  a = b := hab\n  _ = c := hbc" },
    { kind := "calc",
      title := [
        ("zh", "先将一条等式反向"),
        ("en", "Reverse an equality first")
      ],
      header := "example (a b c : Nat) (hca : c = a) (hcb : c = b) : a = b := by",
      body := "calc\n  a = c := hca.symm\n  _ = b := hcb" },
    { kind := "calc",
      title := [
        ("zh", "用相等的参数替换函数的输入"),
        ("en", "Substitute equal arguments under a function")
      ],
      header := "example (a b c : Nat) (hab : a = b) (hbc : b = c) : Nat.succ a = Nat.succ c := by",
      body := "calc\n  Nat.succ a = Nat.succ b := congrArg Nat.succ hab\n  _ = Nat.succ c := congrArg Nat.succ hbc" },
    { kind := "calc",
      title := [
        ("zh", "用两个不等式推出第三个"),
        ("en", "Compose two inequalities")
      ],
      header := "example (a b c : Nat) (hab : a ≤ b) (hbc : b ≤ c) : a ≤ c := by",
      body := "calc\n  a ≤ b := hab\n  _ ≤ c := hbc" },
    { kind := "grind",
      title := [
        ("zh", "用已有等式自动推理"),
        ("en", "Use the available equalities automatically")
      ],
      header := "example (a b c : Nat) (hab : a = b) (hbc : b = c) : a = c := by",
      body := "grind" }
  ]
  levels := #[
    {id := "workshop-1", definitions := #["numbers", "equality"]},
    {id := "workshop-2", definitions := #["implication"]},
    {id := "workshop-3", definitions := #["conjunction"]},
    {id := "workshop-4", definitions := #["numbers", "addition", "exists", "equality"]},
    {id := "workshop-5", definitions := #["numbers", "equality", "conditional"]},
    { id := "tutorial-1",
      theorems := #[],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "tutorial-2",
      theorems := #[],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "tutorial-3",
      theorems := #["one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "four_eq_succ_three"],
      definitions := #["equality", "numbers", "zero", "successor"] },
    { id := "tutorial-4",
      theorems := #["one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "four_eq_succ_three"],
      definitions := #["equality", "numbers", "zero", "successor"] },
    { id := "tutorial-5",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero",
        "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "tutorial-6",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero",
        "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "tutorial-7",
      proves := "succ_eq_add_one",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "tutorial-8",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "addition-1",
      proves := "zero_add",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "addition-2",
      proves := "succ_add",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "addition-3",
      proves := "add_comm",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "addition-4",
      proves := "add_assoc",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "addition-5",
      proves := "add_right_comm",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "multiplication-1",
      proves := "mul_one",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "multiplication-2",
      proves := "zero_mul",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "multiplication-3",
      proves := "succ_mul",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "multiplication-4",
      proves := "mul_comm",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "multiplication-5",
      proves := "one_mul",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "multiplication-6",
      proves := "two_mul",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul",
        "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "multiplication-7",
      proves := "mul_add",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "multiplication-8",
      proves := "add_mul",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "mul_add", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "multiplication-9",
      proves := "mul_assoc",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "mul_add", "add_mul", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "power-1",
      proves := "zero_pow_zero",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "mul_add", "add_mul", "mul_assoc", "pow_zero", "pow_succ", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication", "power"] },
    { id := "power-2",
      proves := "zero_pow_succ",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "mul_add", "add_mul", "mul_assoc", "pow_zero", "zero_pow_zero", "pow_succ@2",
        "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication", "power"] },
    { id := "power-3",
      proves := "pow_one",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "mul_add", "add_mul", "mul_assoc", "pow_zero", "zero_pow_zero", "pow_succ@2",
        "zero_pow_succ", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication", "power"] },
    { id := "power-4",
      proves := "one_pow",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "mul_add", "add_mul", "mul_assoc", "pow_zero", "zero_pow_zero", "pow_succ@2",
        "zero_pow_succ", "pow_one", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication", "power"] },
    { id := "power-5",
      proves := "pow_two",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "mul_add", "add_mul", "mul_assoc", "pow_zero", "zero_pow_zero", "pow_succ@2",
        "zero_pow_succ", "pow_one", "one_pow", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication", "power"] },
    { id := "power-6",
      proves := "pow_add",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "mul_add", "add_mul", "mul_assoc", "pow_zero", "zero_pow_zero", "pow_succ@2",
        "zero_pow_succ", "pow_one", "one_pow", "pow_two", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication", "power"] },
    { id := "power-7",
      proves := "mul_pow",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "mul_add", "add_mul", "mul_assoc", "pow_zero", "zero_pow_zero", "pow_succ@2",
        "zero_pow_succ", "pow_one", "one_pow", "pow_two", "pow_add", "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication", "power"] },
    { id := "power-8",
      proves := "pow_pow",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "mul_add", "add_mul", "mul_assoc", "pow_zero", "zero_pow_zero", "pow_succ@2",
        "zero_pow_succ", "pow_one", "one_pow", "pow_two", "pow_add", "mul_pow",
        "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication", "power"] },
    { id := "power-9",
      proves := "add_sq",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "mul_add", "add_mul", "mul_assoc", "pow_zero", "zero_pow_zero", "pow_succ@2",
        "zero_pow_succ", "pow_one", "one_pow", "pow_two", "pow_add", "mul_pow", "pow_pow",
        "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication", "power"] },
    { id := "power-10",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "mul_zero",
        "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul", "two_mul",
        "mul_add", "add_mul", "mul_assoc", "pow_zero", "zero_pow_zero", "pow_succ@2",
        "zero_pow_succ", "pow_one", "one_pow", "pow_two", "pow_add", "mul_pow", "pow_pow",
        "add_sq", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication", "power",
        "ne"
      ] },
    { id := "implication-1",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "implication-2",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "four_eq_succ_three"
      ],
      definitions := #["equality", "numbers", "zero", "successor", "addition", "multiplication"] },
    { id := "implication-3",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication"
      ] },
    { id := "implication-4",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication"
      ] },
    { id := "implication-5",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication"
      ] },
    { id := "implication-6",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication"
      ] },
    { id := "implication-7",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication"
      ] },
    { id := "implication-8",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2"
      ] },
    { id := "implication-9",
      proves := "zero_ne_one",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2"
      ] },
    { id := "implication-10",
      proves := "one_ne_zero",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2"
      ] },
    { id := "implication-11",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2"
      ] },
    { id := "advaddition-1",
      proves := "add_right_cancel",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "succ_ne_zero",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "true"
      ] },
    { id := "advaddition-2",
      proves := "add_left_cancel",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "true"
      ] },
    { id := "advaddition-3",
      proves := "add_left_eq_self",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "true"
      ] },
    { id := "advaddition-4",
      proves := "add_right_eq_self",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "true"
      ] },
    { id := "advaddition-5",
      proves := "add_right_eq_zero",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "succ_ne_zero",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "true"
      ] },
    { id := "advaddition-6",
      proves := "add_left_eq_zero",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero",
        "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "true"
      ] },
    { id := "less-or-equal-1",
      proves := "le_refl",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero",
        "add_left_eq_zero", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "true"
      ] },
    { id := "less-or-equal-2",
      proves := "zero_le",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero",
        "add_left_eq_zero", "le_refl", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "true"
      ] },
    { id := "less-or-equal-3",
      proves := "le_succ_self",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero",
        "add_left_eq_zero", "le_refl", "zero_le", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "true"
      ] },
    { id := "less-or-equal-4",
      proves := "le_trans",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero",
        "add_left_eq_zero", "le_refl", "zero_le", "le_succ_self", "succ_ne_zero",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "true"
      ] },
    { id := "less-or-equal-5",
      proves := "le_zero",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero",
        "add_left_eq_zero", "le_refl", "zero_le", "le_succ_self", "le_trans", "succ_ne_zero",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "true"
      ] },
    { id := "less-or-equal-6",
      proves := "le_antisymm",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero",
        "add_left_eq_zero", "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero",
        "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "true"
      ] },
    { id := "less-or-equal-7",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero",
        "add_left_eq_zero", "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero",
        "le_antisymm", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "less-or-equal-8",
      proves := "le_total",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero",
        "add_left_eq_zero", "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero",
        "le_antisymm", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "less-or-equal-9",
      proves := "le_of_succ_le_succ",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero",
        "add_left_eq_zero", "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero",
        "le_antisymm", "le_total", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "less-or-equal-10",
      proves := "le_one",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero",
        "add_left_eq_zero", "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero",
        "le_antisymm", "le_total", "le_of_succ_le_succ", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "less-or-equal-11",
      proves := "le_two",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "succ_inj", "zero_ne_succ", "zero_ne_one", "one_ne_zero", "add_right_cancel",
        "add_left_cancel", "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero",
        "add_left_eq_zero", "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero",
        "le_antisymm", "le_total", "le_of_succ_le_succ", "le_one", "succ_ne_zero",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "advanced-multiplication-1",
      proves := "mul_le_mul_right",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "mul_zero", "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul",
        "two_mul", "mul_add", "add_mul", "mul_assoc", "succ_inj", "zero_ne_succ",
        "zero_ne_one", "one_ne_zero", "add_right_cancel", "add_left_cancel",
        "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero", "add_left_eq_zero",
        "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero", "le_antisymm", "le_total",
        "le_of_succ_le_succ", "le_one", "le_two", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "advanced-multiplication-2",
      proves := "mul_left_ne_zero",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "mul_zero", "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul",
        "two_mul", "mul_add", "add_mul", "mul_assoc", "succ_inj", "zero_ne_succ",
        "zero_ne_one", "one_ne_zero", "add_right_cancel", "add_left_cancel",
        "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero", "add_left_eq_zero",
        "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero", "le_antisymm", "le_total",
        "le_of_succ_le_succ", "le_one", "le_two", "mul_le_mul_right", "succ_ne_zero",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "advanced-multiplication-3",
      proves := "eq_succ_of_ne_zero",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "mul_zero", "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul",
        "two_mul", "mul_add", "add_mul", "mul_assoc", "succ_inj", "zero_ne_succ",
        "zero_ne_one", "one_ne_zero", "add_right_cancel", "add_left_cancel",
        "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero", "add_left_eq_zero",
        "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero", "le_antisymm", "le_total",
        "le_of_succ_le_succ", "le_one", "le_two", "mul_le_mul_right", "mul_left_ne_zero",
        "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "advanced-multiplication-4",
      proves := "one_le_of_ne_zero",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "mul_zero", "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul",
        "two_mul", "mul_add", "add_mul", "mul_assoc", "succ_inj", "zero_ne_succ",
        "zero_ne_one", "one_ne_zero", "add_right_cancel", "add_left_cancel",
        "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero", "add_left_eq_zero",
        "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero", "le_antisymm", "le_total",
        "le_of_succ_le_succ", "le_one", "le_two", "mul_le_mul_right", "mul_left_ne_zero",
        "eq_succ_of_ne_zero", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "advanced-multiplication-5",
      proves := "le_mul_right",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "mul_zero", "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul",
        "two_mul", "mul_add", "add_mul", "mul_assoc", "succ_inj", "zero_ne_succ",
        "zero_ne_one", "one_ne_zero", "add_right_cancel", "add_left_cancel",
        "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero", "add_left_eq_zero",
        "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero", "le_antisymm", "le_total",
        "le_of_succ_le_succ", "le_one", "le_two", "mul_le_mul_right", "mul_left_ne_zero",
        "eq_succ_of_ne_zero", "one_le_of_ne_zero", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "advanced-multiplication-6",
      proves := "mul_right_eq_one",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "mul_zero", "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul",
        "two_mul", "mul_add", "add_mul", "mul_assoc", "succ_inj", "zero_ne_succ",
        "zero_ne_one", "one_ne_zero", "add_right_cancel", "add_left_cancel",
        "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero", "add_left_eq_zero",
        "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero", "le_antisymm", "le_total",
        "le_of_succ_le_succ", "le_one", "le_two", "mul_le_mul_right", "mul_left_ne_zero",
        "eq_succ_of_ne_zero", "one_le_of_ne_zero", "le_mul_right", "succ_ne_zero",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "advanced-multiplication-7",
      proves := "mul_ne_zero",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "mul_zero", "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul",
        "two_mul", "mul_add", "add_mul", "mul_assoc", "succ_inj", "zero_ne_succ",
        "zero_ne_one", "one_ne_zero", "add_right_cancel", "add_left_cancel",
        "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero", "add_left_eq_zero",
        "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero", "le_antisymm", "le_total",
        "le_of_succ_le_succ", "le_one", "le_two", "mul_le_mul_right", "mul_left_ne_zero",
        "eq_succ_of_ne_zero", "one_le_of_ne_zero", "le_mul_right", "mul_right_eq_one",
        "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "advanced-multiplication-8",
      proves := "mul_eq_zero",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "mul_zero", "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul",
        "two_mul", "mul_add", "add_mul", "mul_assoc", "succ_inj", "zero_ne_succ",
        "zero_ne_one", "one_ne_zero", "add_right_cancel", "add_left_cancel",
        "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero", "add_left_eq_zero",
        "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero", "le_antisymm", "le_total",
        "le_of_succ_le_succ", "le_one", "le_two", "mul_le_mul_right", "mul_left_ne_zero",
        "eq_succ_of_ne_zero", "one_le_of_ne_zero", "le_mul_right", "mul_right_eq_one",
        "mul_ne_zero", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "advanced-multiplication-9",
      proves := "mul_left_cancel",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "mul_zero", "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul",
        "two_mul", "mul_add", "add_mul", "mul_assoc", "succ_inj", "zero_ne_succ",
        "zero_ne_one", "one_ne_zero", "add_right_cancel", "add_left_cancel",
        "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero", "add_left_eq_zero",
        "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero", "le_antisymm", "le_total",
        "le_of_succ_le_succ", "le_one", "le_two", "mul_le_mul_right", "mul_left_ne_zero",
        "eq_succ_of_ne_zero", "one_le_of_ne_zero", "le_mul_right", "mul_right_eq_one",
        "mul_ne_zero", "mul_eq_zero", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "advanced-multiplication-10",
      proves := "mul_right_eq_self",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "succ_eq_add_one@2", "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "mul_zero", "mul_succ", "mul_one", "zero_mul", "succ_mul", "mul_comm", "one_mul",
        "two_mul", "mul_add", "add_mul", "mul_assoc", "succ_inj", "zero_ne_succ",
        "zero_ne_one", "one_ne_zero", "add_right_cancel", "add_left_cancel",
        "add_left_eq_self", "add_right_eq_self", "add_right_eq_zero", "add_left_eq_zero",
        "le_refl", "zero_le", "le_succ_self", "le_trans", "le_zero", "le_antisymm", "le_total",
        "le_of_succ_le_succ", "le_one", "le_two", "mul_le_mul_right", "mul_left_ne_zero",
        "eq_succ_of_ne_zero", "one_le_of_ne_zero", "le_mul_right", "mul_right_eq_one",
        "mul_ne_zero", "mul_eq_zero", "mul_left_cancel", "succ_ne_zero", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "order", "exists", "or", "true"
      ] },
    { id := "algorithm-1",
      proves := "add_left_comm",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2"
      ] },
    { id := "algorithm-2",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "add_left_comm",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2"
      ] },
    { id := "algorithm-3",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "add_left_comm",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2"
      ] },
    { id := "algorithm-4",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "add_left_comm",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2"
      ] },
    { id := "algorithm-5",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "add_left_comm",
        "pred_succ", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "predecessor"
      ] },
    { id := "algorithm-6",
      proves := "succ_ne_zero",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "succ_inj",
        "add_left_comm", "pred_succ", "is_zero_zero", "is_zero_succ", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "predecessor", "is-zero", "true"
      ] },
    { id := "algorithm-7",
      proves := "succ_ne_succ",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "succ_inj",
        "add_left_comm", "pred_succ", "is_zero_zero", "is_zero_succ", "succ_ne_zero",
        "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "predecessor", "is-zero", "true"
      ] },
    { id := "algorithm-8",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "succ_inj",
        "add_left_comm", "pred_succ", "is_zero_zero", "is_zero_succ", "succ_ne_zero",
        "succ_ne_succ", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "predecessor", "is-zero", "true",
        "decidable-eq"
      ] },
    { id := "algorithm-9",
      theorems := #[
        "one_eq_succ_zero", "two_eq_succ_one", "three_eq_succ_two", "add_zero", "add_succ",
        "zero_add", "succ_add", "add_comm", "add_assoc", "add_right_comm", "succ_inj",
        "add_left_comm", "pred_succ", "is_zero_zero", "is_zero_succ", "succ_ne_zero",
        "succ_ne_succ", "four_eq_succ_three"
      ],
      definitions := #[
        "equality", "numbers", "zero", "successor", "addition", "multiplication",
        "implication", "false", "not", "ne@2", "predecessor", "is-zero", "true",
        "decidable-eq"
      ] }
  ]
  rewritePractice := "tutorial-5"

end NNG
