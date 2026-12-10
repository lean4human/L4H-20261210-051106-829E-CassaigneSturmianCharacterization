import Mathlib

/-!
The definitions of the word invariants and coding follow TrureTuring
(Apache-2.0), CassaigneRecurrenceTransport.lean.
-/

open scoped ENNReal Topology

/-- All contiguous factors of length n. -/
noncomputable def CassaigneSturmian.factorLanguage (u : ℕ → Bool) (n : ℕ) :
    Set (List Bool) :=
  {w | ∃ i : ℕ, w = List.ofFn (fun j : Fin n => u (i + j.1))}

/-- A positive period of a finite word. -/
def CassaigneSturmian.HasPeriod (w : List Bool) (p : ℕ) : Prop :=
  0 < p ∧ ∀ i : ℕ, i + p < w.length → w.getD i false = w.getD (i + p) false

/-- The least positive period. -/
noncomputable def CassaigneSturmian.per (w : List Bool) : ℕ :=
  sInf {p : ℕ | CassaigneSturmian.HasPeriod w p}

/-- The length of a word divided by its least positive period. -/
noncomputable def CassaigneSturmian.exponent (w : List Bool) : ℝ≥0∞ :=
  (w.length : ℝ≥0∞) / (CassaigneSturmian.per w : ℝ≥0∞)

/-- The supremum of the exponents at a fixed factor length. -/
noncomputable def CassaigneSturmian.indexAt (u : ℕ → Bool) (n : ℕ) : ℝ≥0∞ :=
  ⨆ (w : {w : List Bool // w ∈ CassaigneSturmian.factorLanguage u n}),
    CassaigneSturmian.exponent w.1

/-- The asymptotic index. -/
noncomputable def CassaigneSturmian.indStar (u : ℕ → Bool) : ℝ≥0∞ :=
  ⨅ N : ℕ, ⨆ n : ℕ, if N ≤ n then CassaigneSturmian.indexAt u n else 0

/-- Each length-N block contains every length-n factor. -/
def CassaigneSturmian.HasRecurrenceBound (u : ℕ → Bool) (n N : ℕ) : Prop :=
  ∀ w : List Bool, w ∈ CassaigneSturmian.factorLanguage u N →
    ∀ x : List Bool, x ∈ CassaigneSturmian.factorLanguage u n →
      ∃ i : ℕ, i + x.length ≤ w.length ∧
        ∀ j : Fin x.length, x.getD j.1 false = w.getD (i + j.1) false

/-- Finite bounds embedded in the extended natural numbers. -/
def CassaigneSturmian.recurrenceCandidates (u : ℕ → Bool) (n : ℕ) : Set ℕ∞ :=
  {r | ∃ N : ℕ, r = (N : ℕ∞) ∧ CassaigneSturmian.HasRecurrenceBound u n N}

/-- The least recurrence bound, with infinity when the set is empty. -/
noncomputable def CassaigneSturmian.recurrenceFunction (u : ℕ → Bool) (n : ℕ) : ℕ∞ :=
  sInf (CassaigneSturmian.recurrenceCandidates u n)

/-- The recurrence bound divided by the positive factor length. -/
noncomputable def CassaigneSturmian.recurrenceRatio (u : ℕ → Bool) (n : ℕ) : ℝ≥0∞ :=
  if n = 0 then 0 else
    (fun r : ℕ∞ => (r : ℝ≥0∞)) (CassaigneSturmian.recurrenceFunction u n) / (n : ℝ≥0∞)

/-- The recurrence quotient. -/
noncomputable def CassaigneSturmian.rhoStar (u : ℕ → Bool) : ℝ≥0∞ :=
  ⨅ n₀ : ℕ, ⨆ n : ℕ, if n₀ ≤ n then CassaigneSturmian.recurrenceRatio u n else 0

/-- Lower mechanical coding, with true denoting a. -/
def CassaigneSturmian.floorCoding (u : ℕ → Bool) (α β : ℝ) : Prop :=
  ∀ n : ℕ, u n = true ↔
    ⌊α * (n : ℝ) + β⌋ = ⌊α * ((n + 1 : ℕ) : ℝ) + β⌋

/-- Upper mechanical coding, with true denoting a. -/
def CassaigneSturmian.ceilCoding (u : ℕ → Bool) (α β : ℝ) : Prop :=
  ∀ n : ℕ, u n = true ↔
    ⌈α * (n : ℝ) + β⌉ = ⌈α * ((n + 1 : ℕ) : ℝ) + β⌉

/-- Mechanical coding with an irrational slope in the unit interval. -/
def CassaigneSturmian.IsSturmian (u : ℕ → Bool) : Prop :=
  ∃ α β : ℝ, Irrational α ∧ α ∈ Set.Icc 0 1 ∧
    (CassaigneSturmian.floorCoding u α β ∨ CassaigneSturmian.ceilCoding u α β)

/-- Cassaigne's characterization question, written as the converse implication. -/
def wishpool_target_prop : Prop :=
  ∀ u : ℕ → Bool,
    CassaigneSturmian.indStar u = CassaigneSturmian.rhoStar u →
      CassaigneSturmian.IsSturmian u
