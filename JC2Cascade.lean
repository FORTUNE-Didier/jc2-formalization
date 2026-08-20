/- ============================================================================
   JC2Cascade.lean — Le mécanisme des cascades à mémoire morte (Lemme 5.6)
   Lean 4 noyau pur, ZÉRO sorry. Étape logique suivante après JC2Verified :
   des lames (identités) au mécanisme (dynamique des récurrences).
   Contenu : sur une suite abstraite c : Nat → Int soumise à la récurrence
   du binôme (dénominateurs chassés), deux zéros consécutifs se propagent
   vers l'arrière — SAUF à l'indice de mort n = D′+d′−1, où le coefficient
   de mémoire s'annule et protège les coefficients bas : le forçage du coin.
   Instances : d′ = 2 (s = 3/2, mort en n = 4) et d′ = 3 (s = 5/3, n = 7). -/

namespace JC2

theorem mul_ne_zero' {a b : Int} (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0 := by
  intro hab
  cases Int.mul_eq_zero.mp hab with
  | inl h1 => exact absurd h1 ha
  | inr h1 => exact hb h1

theorem right_zero {a b : Int} (ha : a ≠ 0) (h : a * b = 0) : b = 0 := by
  cases Int.mul_eq_zero.mp h with
  | inl h1 => exact absurd h1 ha
  | inr h1 => exact h1

/-! ## §1. La cascade d′ = 2 (exposant 3/2, récurrence chassée par 2)
    2(n+1)·c(n+1) = σ₅(3−2n)·c(n) + 2σ₄(4−n)·c(n−1)
    Coefficient de mémoire : 2σ₄(4−n) — il meurt en n = 4 = D′+d′−1. -/

/-- **Le pas arrière** : hors de l'indice de mort, deux zéros consécutifs
    forcent le précédent. -/
theorem backward_step2 (c : Nat → Int) (s5 s4 : Int) (hs4 : s4 ≠ 0)
    (hrec : ∀ n : Nat, 1 ≤ n →
      2 * ((n : Int) + 1) * c (n+1)
        = s5 * (3 - 2 * (n : Int)) * c n
          + 2 * s4 * (4 - (n : Int)) * c (n-1))
    (n : Nat) (hn : 1 ≤ n) (hne : (n : Int) ≠ 4)
    (h0 : c n = 0) (h1 : c (n+1) = 0) : c (n-1) = 0 := by
  have hr := hrec n hn
  rw [h0, h1] at hr
  simp at hr
  have hcoef : 2 * s4 * (4 - (n : Int)) ≠ 0 :=
    mul_ne_zero' (mul_ne_zero' (by decide) hs4) (by omega)
  exact right_zero hcoef hr.symm

/-- **Le pas avant** : deux zéros consécutifs se propagent toujours en avant
    (le coefficient de tête 2(n+1) ne meurt jamais). -/
theorem forward_step2 (c : Nat → Int) (s5 s4 : Int)
    (hrec : ∀ n : Nat, 1 ≤ n →
      2 * ((n : Int) + 1) * c (n+1)
        = s5 * (3 - 2 * (n : Int)) * c n
          + 2 * s4 * (4 - (n : Int)) * c (n-1))
    (n : Nat) (hn : 1 ≤ n)
    (h0 : c (n-1) = 0) (h1 : c n = 0) : c (n+1) = 0 := by
  have hr := hrec n hn
  rw [h0, h1] at hr
  simp at hr
  have hcoef : 2 * ((n : Int) + 1) ≠ 0 := by omega
  exact right_zero hcoef hr

/-- **La cascade arrière complète** : les deux zéros de troncature c₁₀ = c₁₁ = 0
    exterminent tout jusqu'à c₄ inclus — et s'arrêtent LÀ : le pas suivant
    exigerait n = 4, où le coefficient de mémoire 2σ₄(4−4) est mort.
    C'est le forçage du coin : la série est contrainte d'être le développement
    d'une puissance parfaite (les coefficients bas restent seuls libres). -/
theorem cascade2 (c : Nat → Int) (s5 s4 : Int) (hs4 : s4 ≠ 0)
    (hrec : ∀ n : Nat, 1 ≤ n →
      2 * ((n : Int) + 1) * c (n+1)
        = s5 * (3 - 2 * (n : Int)) * c n
          + 2 * s4 * (4 - (n : Int)) * c (n-1))
    (h10 : c 10 = 0) (h11 : c 11 = 0) :
    c 9 = 0 ∧ c 8 = 0 ∧ c 7 = 0 ∧ c 6 = 0 ∧ c 5 = 0 ∧ c 4 = 0 := by
  have h9 : c 9 = 0 := backward_step2 c s5 s4 hs4 hrec 10 (by decide) (by decide) h10 h11
  have h8 : c 8 = 0 := backward_step2 c s5 s4 hs4 hrec 9 (by decide) (by decide) h9 h10
  have h7 : c 7 = 0 := backward_step2 c s5 s4 hs4 hrec 8 (by decide) (by decide) h8 h9
  have h6 : c 6 = 0 := backward_step2 c s5 s4 hs4 hrec 7 (by decide) (by decide) h7 h8
  have h5 : c 5 = 0 := backward_step2 c s5 s4 hs4 hrec 6 (by decide) (by decide) h6 h7
  have h4 : c 4 = 0 := backward_step2 c s5 s4 hs4 hrec 5 (by decide) (by decide) h5 h6
  exact ⟨h9, h8, h7, h6, h5, h4⟩

/- L'indice de mort est bien D′ + d′ − 1 = 3 + 2 − 1 : -/
example : (4 : Int) - 4 = 0 := by decide
example : (4 : Nat) = 3 + 2 - 1 := by decide

/-! ## §2. La cascade d′ = 3 (exposant 5/3, récurrence chassée par 3)
    3(n+1)·c(n+1) = σ₁(5−3n)·c(n) + σ₂(13−3n)·c(n−1) + σ₃(21−3n)·c(n−2)
    Mémoire profonde : σ₃(21−3n) — morte en n = 7 = D′+d′−1 = 5+3−1. -/

theorem backward_step3 (c : Nat → Int) (s1 s2 s3 : Int) (hs3 : s3 ≠ 0)
    (hrec : ∀ n : Nat, 2 ≤ n →
      3 * ((n : Int) + 1) * c (n+1)
        = s1 * (5 - 3 * (n : Int)) * c n
          + s2 * (13 - 3 * (n : Int)) * c (n-1)
          + s3 * (21 - 3 * (n : Int)) * c (n-2))
    (n : Nat) (hn : 2 ≤ n) (hne : (n : Int) ≠ 7)
    (h0 : c (n-1) = 0) (h1 : c n = 0) (h2 : c (n+1) = 0) : c (n-2) = 0 := by
  have hr := hrec n hn
  rw [h0, h1, h2] at hr
  simp at hr
  have hcoef : s3 * (21 - 3 * (n : Int)) ≠ 0 :=
    mul_ne_zero' hs3 (by omega)
  exact right_zero hcoef hr.symm

/-- Trois zéros de troncature (c₉ = c₁₀ = c₁₁ = 0) exterminent c₈, c₇, c₆ —
    puis le pas vers c₅ exigerait n = 7 : la mémoire est morte, le forçage
    en puissance d′-ième parfaite prend le relais (σᵢ = C(3,i)ρⁱ, la solution
    unique certifiée). -/
theorem cascade3 (c : Nat → Int) (s1 s2 s3 : Int) (hs3 : s3 ≠ 0)
    (hrec : ∀ n : Nat, 2 ≤ n →
      3 * ((n : Int) + 1) * c (n+1)
        = s1 * (5 - 3 * (n : Int)) * c n
          + s2 * (13 - 3 * (n : Int)) * c (n-1)
          + s3 * (21 - 3 * (n : Int)) * c (n-2))
    (h9 : c 9 = 0) (h10 : c 10 = 0) (h11 : c 11 = 0) :
    c 8 = 0 ∧ c 7 = 0 ∧ c 6 = 0 := by
  have h8 : c 8 = 0 := backward_step3 c s1 s2 s3 hs3 hrec 10 (by decide) (by decide) h9 h10 h11
  have h7 : c 7 = 0 := backward_step3 c s1 s2 s3 hs3 hrec 9 (by decide) (by decide) h8 h9 h10
  have h6 : c 6 = 0 := backward_step3 c s1 s2 s3 hs3 hrec 8 (by decide) (by decide) h7 h8 h9
  exact ⟨h8, h7, h6⟩

/- La mémoire profonde meurt exactement en n = 7 = D′ + d′ − 1 : -/
example : (21 : Int) - 3 * 7 = 0 := by decide
example : (7 : Nat) = 5 + 3 - 1 := by decide

end JC2
