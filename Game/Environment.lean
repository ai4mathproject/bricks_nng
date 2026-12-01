import Lean4Bricks

/-! The exact source of the teaching environment is sent to the Lean worker.
It is shared across levels; numerical operations and previously proved facts
are included only where the curriculum makes them available. -/
namespace NNG
open Lean4Bricks

def sourceRoot := "https://github.com/leanprover-community/NNG4/blob/6dfc8b9a46b1e6d7bf928b0e1c8fe86d9f377e37/Game/Levels"

def sourceLevel (world file : String) : String :=
  sourceRoot ++ "/" ++ world ++ "/" ++ file ++ ".lean"

def sourceWorld (world : String) : String :=
  sourceRoot ++ "/" ++ world ++ ".lean"

namespace Env

def join (parts : List String) : String := String.intercalate "\n\n" parts

/-- Reuse a completed level's actual declaration and solution as a named theorem. -/
def theoremFrom (l : Level) (name : String) : String :=
  l.challenge.theoremHeader.replace "theorem brickChallenge " ("theorem " ++ name ++ " ") ++ "\n" ++
    String.intercalate "\n" ((l.challenge.proof.splitOn "\n").map ("  " ++ ·))

def naturals : String := r##"inductive MyNat where
  | zero : MyNat
  | succ : MyNat → MyNat

def MyNat.fromNat : Nat → MyNat
  | 0 => .zero
  | n + 1 => .succ (fromNat n)

instance (n : Nat) : OfNat MyNat n := ⟨MyNat.fromNat n⟩

local notation "ℕ" => MyNat
open MyNat"##

def arithmetic : String := r##"def MyNat.add (x : MyNat) : MyNat → MyNat
  | .zero => x
  | .succ y => .succ (add x y)

def MyNat.mul (x : MyNat) : MyNat → MyNat
  | .zero => .zero
  | .succ y => add (mul x y) x

instance : Add MyNat := ⟨MyNat.add⟩
instance : Mul MyNat := ⟨MyNat.mul⟩"##

def tutorialTactics : String := r##"macro (priority := high) "rfl" : tactic => `(tactic| with_reducible exact Eq.refl _)
open Lean.Parser.Tactic in
macro (priority := high) "rw" rules:rwRuleSeq : tactic => `(tactic| rewrite $rules:rwRuleSeq)
open Lean.Parser.Tactic in
macro "nth_rewrite" n:num rules:rwRuleSeq : tactic => `(tactic| rewrite (occs := .pos [$n]) $rules:rwRuleSeq)"##

def numerals : String := r##"theorem one_eq_succ_zero : (1 : ℕ) = succ 0 := rfl
theorem two_eq_succ_one : (2 : ℕ) = succ 1 := rfl
theorem three_eq_succ_two : (3 : ℕ) = succ 2 := rfl
theorem four_eq_succ_three : (4 : ℕ) = succ 3 := rfl"##

def arithmeticLaws : String := r##"theorem add_zero (a : ℕ) : a + 0 = a := rfl
theorem add_succ (a b : ℕ) : a + succ b = succ (a + b) := rfl
theorem mul_zero (a : ℕ) : a * 0 = 0 := rfl
theorem mul_succ (a b : ℕ) : a * succ b = a * b + a := rfl"##

def succEqAddOne : String := r##"theorem succ_eq_add_one (n : ℕ) : succ n = n + 1 := rfl"##

def inductionTactic : String := r##"theorem MyNat.gameInduction {P : ℕ → Prop} (zero : P 0)
    (succ : (n : ℕ) → P n → P (MyNat.succ n)) (n : ℕ) : P n :=
  MyNat.rec zero succ n

open Lean Lean.Parser.Tactic in
macro (priority := high) "induction " n:elimTarget " with " d:binderIdent ih:binderIdent : tactic =>
  `(tactic| focus
    induction $n:elimTarget using MyNat.gameInduction
    rotate_left
    rename_i $d:binderIdent $ih:binderIdent
    rotate_left)"##

def powers : String := r##"def MyNat.pow (a : ℕ) : ℕ → ℕ
  | .zero => 1
  | .succ n => MyNat.pow a n * a
instance : Pow ℕ ℕ := ⟨MyNat.pow⟩
macro_rules | `($a ^ $b) => `(HPow.hPow ($a : MyNat) ($b : MyNat))
theorem pow_zero (a : ℕ) : a ^ 0 = 1 := Eq.refl _
theorem pow_succ (a n : ℕ) : a ^ (succ n) = a ^ n * a := Eq.refl _"##

def fermatStory : String := r##"namespace NNGStory
axiom xyzzyAxiom (a b c n : ℕ) : (a + 1) ^ (n + 3) + (b + 1) ^ (n + 3) ≠ (c + 1) ^ (n + 3)
end NNGStory
macro "xyzzy" : tactic => `(tactic| exact NNGStory.xyzzyAxiom _ _ _ _)"##

def implicationTools : String := r##"theorem succ_eq_add_one (a : ℕ) : succ a = a + 1 := by
  exact Eq.refl _
theorem succ_inj (a b : ℕ) (h : succ a = succ b) : a = b := MyNat.succ.inj h
theorem zero_ne_succ (a : ℕ) : (0 : ℕ) ≠ succ a := by
  intro h; cases h
theorem succ_ne_zero (a : ℕ) : succ a ≠ (0 : ℕ) := (zero_ne_succ a).symm
open Lean Parser Tactic in
macro (priority := high) "apply " f:term " at " h:ident : tactic =>
  `(tactic| first
    | replace $h:ident := ($f) $h:ident
    | replace $h:ident := ($f) _ $h:ident
    | replace $h:ident := ($f) _ _ $h:ident
    | replace $h:ident := ($f) _ _ _ $h:ident
    | replace $h:ident := by apply $f; exact $h:ident)
open Lean Parser Tactic in
macro (priority := high) "rw " r:rwRuleSeq " at " h:ident : tactic =>
  `(tactic| rewrite $r:rwRuleSeq at $h:ident)
open Lean Parser Tactic in
macro "nth_rewrite " n:num r:rwRuleSeq " at " h:ident : tactic =>
  `(tactic| rewrite (occs := .pos [$n]) $r:rwRuleSeq at $h:ident)
theorem MyNat.gameCases {P : ℕ → Prop} (zero : P 0)
    (succ : (d : ℕ) → P (MyNat.succ d)) (x : ℕ) : P x :=
  MyNat.rec zero (fun d _ => succ d) x
open Lean Parser Tactic in
macro (priority := high) "cases " n:elimTarget " with " d:binderIdent : tactic =>
  `(tactic| focus
    cases $n:elimTarget using MyNat.gameCases
    rotate_left
    rename_i $d:binderIdent
    rotate_left)"##

def order : String := r##"instance : LE MyNat := ⟨fun a b => ∃ d : ℕ, b = a + d⟩"##

def useTactic : String := r##"macro "use " witness:term : tactic => `(tactic| refine ⟨$witness, ?_⟩)"##

def casesTactic : String := r##"macro (priority := high) "cases " h:ident " with " x:ident ppSpace colGt y:ident : tactic =>
  `(tactic| first
    | (change _ ∨ _ at $h:ident; rcases $h:ident with $x:ident | $y:ident)
    | (obtain ⟨$x:ident, $y:ident⟩ := $h:ident))"##

def tautoTactic : String := r##"macro "tauto" : tactic => `(tactic| grind only)"##

def haveTactic : String := r##"macro (priority := high) "have " h:ident " : " p:term : tactic =>
  `(tactic| refine (have $h:ident : $p := ?_; ?_))"##

def generalizingInduction : String := r##"open Lean Lean.Parser.Tactic in
macro (priority := high) "induction " x:elimTarget " with " n:binderIdent ih:binderIdent " generalizing " v:ident : tactic =>
  `(tactic| focus
    induction $x:elimTarget using MyNat.gameInduction generalizing $v:ident
    rotate_left
    rename_i $n:binderIdent $ih:binderIdent
    rotate_left)"##

def simpAssociativity : String := r##"attribute [local simp] add_assoc"##

def simpAddTactic : String := r##"macro "simp_add" : tactic => `(tactic| simp only [add_assoc, add_left_comm, add_comm])"##

def predecessor : String := r##"def pred : ℕ → ℕ
  | .zero => 37
  | .succ n => n

theorem pred_succ (n : ℕ) : pred (succ n) = n := Eq.refl n"##

def isZero : String := r##"def is_zero : ℕ → Prop
  | .zero => True
  | .succ _ => False

theorem is_zero_succ (n : ℕ) : is_zero (succ n) = False := Eq.refl False
theorem is_zero_zero : is_zero 0 = True := Eq.refl True"##

def contraposition : String := r##"macro "contrapose " h:ident : tactic => `(tactic| (revert $h:ident; apply mt; intro $h:ident))

open Lean Parser Tactic in
macro (priority := high) "apply " f:term " at " h:ident : tactic =>
  `(tactic| first
    | replace $h:ident := ($f) $h:ident
    | replace $h:ident := ($f) _ $h:ident
    | replace $h:ident := ($f) _ _ $h:ident
    | replace $h:ident := ($f) _ _ _ $h:ident
    | replace $h:ident := by apply $f; exact $h:ident)"##

def decidableEquality : String := r##"def gameDecEq : (a b : ℕ) → Decidable (a = b)
  | .zero, .zero => isTrue rfl
  | .succ a, .zero => isFalse (succ_ne_zero a)
  | .zero, .succ b => isFalse (fun h => succ_ne_zero b h.symm)
  | .succ a, .succ b =>
    match gameDecEq a b with
    | isTrue h => isTrue (congrArg succ h)
    | isFalse h => isFalse (succ_ne_succ a b h)

instance : DecidableEq MyNat := gameDecEq"##

def arithmeticCore : String := join [naturals, arithmetic]
def arithmeticWithFacts : String := join [arithmeticCore, numerals, arithmeticLaws]

end Env

/- The authoring parser recognizes the course's short tactic spellings here.
The in-game implementations are provided by the level environments above. -/
namespace CourseSyntax
open Lean.Parser.Tactic
scoped syntax "induction " ident " with " ident ident (" generalizing " ident)? : tactic
scoped syntax "cases " ident " with " ident (ppSpace colGt ident)? : tactic
scoped syntax "nth_rewrite " num rwRuleSeq (location)? : tactic
scoped syntax "apply " term " at " ident : tactic
scoped syntax "use " term : tactic
scoped syntax "xyzzy" : tactic
scoped syntax "tauto" : tactic
scoped syntax "simp_add" : tactic
scoped syntax "contrapose " ident : tactic
scoped syntax "have " ident " : " term : tactic
end CourseSyntax
end NNG
