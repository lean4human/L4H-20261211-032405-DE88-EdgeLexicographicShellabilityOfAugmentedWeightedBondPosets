import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) (r : Option ℕ),
    (∀ m : ℕ, r = some m → 0 < m) →
    let WeightedPartition := {p : Finset (Finset (Fin n)) ×
        (Finset (Fin n) → (ℕ →₀ ℕ)) //
      (∀ v : Fin n, ∃! B : Finset (Fin n), B ∈ p.1 ∧ v ∈ B) ∧
      (∀ B ∈ p.1,
        B.Nonempty ∧ (G.induce (↑B : Set (Fin n))).Connected ∧
        (p.2 B).sum (fun (_ : ℕ) (count : ℕ) => count) = B.card - 1 ∧
        (∀ m : ℕ, r = some m → ∀ i : ℕ, m ≤ i → p.2 B i = 0)) ∧
      (∀ B : Finset (Fin n), B ∉ p.1 → p.2 B = 0)}
    let P := Option WeightedPartition
    let leP : P → P → Prop := fun p q =>
      match p, q with
      | _, none => True
      | none, some _ => False
      | some p, some q =>
        (∀ A ∈ p.val.1, ∃ B ∈ q.val.1, A ⊆ B) ∧
        (∀ B ∈ q.val.1, ∀ i : ℕ,
          Finset.sum (p.val.1.filter (fun A => A ⊆ B))
            (fun A => p.val.2 A i) ≤ q.val.2 B i)
    let ltP : P → P → Prop := fun p q => leP p q ∧ p ≠ q
    let cover : P → P → Prop := fun p q =>
      ltP p q ∧ ¬ (∃ z : P, ltP p z ∧ ltP z q)
    let Chain := Σ k : ℕ, Fin (k + 1) → P
    let isChain : P → P → Chain → Prop := fun x y c =>
      c.2 ⟨0, Nat.zero_lt_succ c.1⟩ = x ∧
      c.2 ⟨c.1, Nat.lt_succ_self c.1⟩ = y ∧
      (∀ i : Fin c.1, cover (c.2 i.castSucc) (c.2 i.succ))
    ∃ (Label : Type) (labelLT : Label → Label → Prop)
        (label : P → P → Label),
      let word : Chain → List Label := fun c =>
        List.ofFn (fun i : Fin c.1 => label (c.2 i.castSucc) (c.2 i.succ))
      let rising : Chain → Prop := fun c =>
        ∀ i j : Fin c.1, i < j →
          labelLT (label (c.2 i.castSucc) (c.2 i.succ))
            (label (c.2 j.castSucc) (c.2 j.succ))
      let lex : List Label → List Label → Prop := fun w z =>
        (∃ tail : List Label, tail ≠ [] ∧ z = w ++ tail) ∨
        (∃ (initial : List Label) (a b : Label) (tailW tailZ : List Label),
          w = initial ++ (a :: tailW) ∧ z = initial ++ (b :: tailZ) ∧
          labelLT a b)
      (∀ a : Label, ¬ labelLT a a) ∧
      (∀ a b c : Label, labelLT a b → labelLT b c → labelLT a c) ∧
      (∀ x y : P, leP x y →
        ∃ c : Chain, isChain x y c ∧ rising c ∧
          (∀ d : Chain, isChain x y d → rising d → d = c) ∧
          (∀ d : Chain, isChain x y d → d ≠ c → lex (word c) (word d)))
