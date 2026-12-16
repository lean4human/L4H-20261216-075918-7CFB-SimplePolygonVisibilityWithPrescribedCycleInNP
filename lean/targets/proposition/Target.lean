import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Connected.Basic

abbrev Pt17 := ℝ × ℝ
abbrev Curve17 := ℝ → Pt17
abbrev Graph17 (n : ℕ) := Fin n → Fin n → Bool
abbrev Input17 := (n : ℕ) × Graph17 n

def encode17 (x : Input17) : List Bool :=
  (List.ofFn fun i => List.ofFn (x.2 i)).flatten

def next17 {n : ℕ} (i : Fin n) : Fin n :=
  ⟨(i.val + 1) % n, Nat.mod_lt _ (Nat.lt_of_le_of_lt (Nat.zero_le _) i.isLt)⟩

def inputOK17 {n : ℕ} (g : Graph17 n) : Prop :=
  3 ≤ n ∧ (∀ i j, g i j = g j i) ∧ (∀ i, g i i = false) ∧
  ∀ i, g i (next17 i) = true

def inside17 (wall : Set Pt17) (z : Pt17) : Prop :=
  z ∈ wall ∨ ∃ r : ℝ, ∀ w ∈ connectedComponentIn wallᶜ z,
    |w.1| ≤ r ∧ |w.2| ≤ r

def realizes17 {n : ℕ} (g : Graph17 n) (p : Fin n → Pt17)
    (arc : Fin n → Fin n → Set Pt17) : Prop :=
  let e := fun i => arc i (next17 i)
  let wall := {z | ∃ i, z ∈ e i}
  Function.Injective p ∧
  (∀ i j, i ≠ j → ∀ z, z ∈ e i → z ∈ e j →
    (next17 i = j ∧ z = p j) ∨ (next17 j = i ∧ z = p i)) ∧
  ∀ i j, i ≠ j → (g i j = true ↔ ∀ z ∈ arc i j, inside17 wall z)

def seg17 (a b : Pt17) : Set Pt17 :=
  {z | ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧
    z = ((1-t)*a.1 + t*b.1, (1-t)*a.2 + t*b.2)}

def polygon17 {n : ℕ} (g : Graph17 n) : Prop :=
  ∃ p : Fin n → Pt17, realizes17 g p (fun i j => seg17 (p i) (p j))

def pack17 (t : Input17 × List Bool) : List (Option Bool) :=
  (encode17 t.1).map some ++ [none] ++ t.2.map some

def wishpool_target_prop : Prop :=
  ∃ (d : ℕ) (V : Input17 × List Bool → Bool),
    Nonempty (Turing.TM2ComputableInPolyTime pack17 (fun b : Bool => [b]) V) ∧
    ∀ x : Input17, inputOK17 x.2 →
      (polygon17 x.2 ↔ ∃ w : List Bool, w.length ≤ ((encode17 x).length+2)^d ∧ V (x,w) = true)