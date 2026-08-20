/- ============================================================================
   JC2_Tout.lean — FICHIER UNIQUE : l'integralite des composants verifies
   (Core + Verified + Cascade fusionnes). Lean 4 noyau pur, ZERO sorry.
   USAGE : coller tel quel dans l'editeur en ligne live.lean-lang.org ;
   aucune erreur affichee = tout est verifie par le noyau.
   ============================================================================ -/
/- ============================================================================
   JC2Verified.lean — Démonstrations vérifiées par Lean 4 (noyau pur, ZÉRO sorry)
   ============================================================================
   Les squelettes arithmétiques des mises à mort du manuscrit JC₂, chacun mappé
   à son lemme. Honnêteté de périmètre : ce fichier vérifie les moitiés
   ARITHMÉTIQUES des lemmes (celles où vivent les kills) ; leurs moitiés
   structurelles (identifications de coefficients, polynômes) relèvent du
   projet Mathlib décrit dans le blueprint. -/

namespace JC2

/-! ## §1. Lemme 3.7 — Sommets multinomiaux (forme entière)
    Si q ∤ p (s = p/q non entier), le produit descendant ∏(p − iq) est non
    nul : tout sommet du polytope de Newton est vivant. -/

def descProd (p q : Int) : Nat → Int
  | 0 => 1
  | k+1 => descProd p q k * (p - (k : Int) * q)

theorem factor_ne_zero (p q : Int) (h : ¬ q ∣ p) (i : Nat) :
    p - (i : Int) * q ≠ 0 := by
  intro hz
  apply h
  refine ⟨(i : Int), ?_⟩
  have h1 := congrArg (· + (i : Int) * q) hz
  simp [Int.sub_add_cancel] at h1
  rw [h1, Int.mul_comm]

theorem mul_ne_zero' {a b : Int} (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0 := by
  intro hab
  cases Int.mul_eq_zero.mp hab with
  | inl h1 => exact ha h1
  | inr h1 => exact hb h1

theorem descProd_ne_zero (p q : Int) (h : ¬ q ∣ p) :
    ∀ k, descProd p q k ≠ 0
  | 0 => show (1:Int) ≠ 0 by decide
  | k+1 => mul_ne_zero' (descProd_ne_zero p q h k) (factor_ne_zero p q h k)

/-! ## §2. Lemme 5.2 — Arithmétique des diviseurs de la loi maîtresse
    h(𝒩′)^e = C·𝒩^{e−1} : les équations locales de valuation. -/

/-- Cancellation linéaire (l'atome A remplace le produit e·ν). -/
theorem cancel_off {A e ν : Int} (h : A - e = A - ν) : ν = e := by omega

theorem cancel_at {A m e ν : Int} (h : m + (A - e) = A - ν) : ν = e - m := by omega

/-- Hors racines : e(ν−1) = (e−1)ν force ν = e — les zéros externes de la
    norme ont l'ordre exact e. -/
theorem order_off_roots (e ν : Int) (h : e * (ν - 1) = (e - 1) * ν) : ν = e := by
  rw [Int.mul_sub, Int.sub_mul, Int.mul_one, Int.one_mul] at h
  exact cancel_off h

/-- Aux racines de h (multiplicité m) : m + e(ν−1) = (e−1)ν force ν = e − m. -/
theorem order_at_roots (e m ν : Int) (h : m + e * (ν - 1) = (e - 1) * ν) :
    ν = e - m := by
  rw [Int.mul_sub, Int.sub_mul, Int.mul_one, Int.one_mul] at h
  exact cancel_at h

/-- La résonance indicielle : le coefficient du transport vaut e − m —
    il s'annule si et seulement si m = e. -/
theorem resonance_coeff (e m : Int) : e * (1 - m) + (e - 1) * m = e - m := by
  rw [Int.mul_sub, Int.sub_mul, Int.mul_one, Int.one_mul]
  generalize e * m = A
  omega

theorem resonance_iff (e m : Int) :
    e * (1 - m) + (e - 1) * m = 0 ↔ m = e := by
  rw [resonance_coeff]; omega

/-- Le bilan du diviseur : e·z + e·r = e avec e ≠ 0 force z + r = 1 —
    la monomialité de h, gratuite. -/
theorem divisor_count (e z r : Int) (he : e ≠ 0) (h : e * z + e * r = e) :
    z + r = 1 := by
  have h1 : e * (z + r - 1) = 0 := by
    rw [Int.mul_sub, Int.mul_add, Int.mul_one]
    omega
  cases Int.mul_eq_zero.mp h1 with
  | inl h2 => exact absurd h2 he
  | inr h2 => omega

/-! ## §3. Lemme 5.1 — L'identité d'exposants de la norme
    Le cœur du calcul h(𝒩′)^e = e^e c^e 𝒩^{e−1} : 1 + e(e−2) = (e−1)². -/

theorem master_exponent (e : Int) : 1 + e * (e - 2) = (e - 1) * (e - 1) := by
  rw [Int.mul_sub, Int.sub_mul, Int.mul_sub, Int.mul_one, Int.one_mul]
  generalize e * e = A
  omega

/-! ## §4. Lemme 3.4 (endgame) — Le pas UFD du cône
    φ^D = Q^d et gcd(d, D) = 1 : chaque multiplicité m de racine vérifie
    d ∣ mD, donc d ∣ m — la courbe est une puissance d-ième. -/

theorem cone_endgame_step (d D m : Nat) (hcop : Nat.gcd d D = 1)
    (h : d ∣ m * D) : d ∣ m := by
  have h1 : d ∣ Nat.gcd (d * m) (D * m) :=
    Nat.dvd_gcd ⟨m, rfl⟩ (by rw [Nat.mul_comm D m]; exact h)
  rw [Nat.gcd_mul_right, hcop, Nat.one_mul] at h1
  exact h1

/-! ## §5. Les coups de grâce par parité (théorèmes B et D)
    Les mises à mort finales de (4,6) et (6,9) : des demi-entiers exigés
    d'entiers, des carrés exigés de puissances impaires. -/

/-- (4,6), branche non-carrée : le bilan des degrés exige 2μ = 2r + 1. -/
theorem half_integer_kill_degree (μ r : Int) : 2 * μ ≠ 2 * r + 1 := by omega

/-- (4,6), cancellation : l'équation de multiplicité exige 2m = 1. -/
theorem half_integer_kill_mult (m : Int) : 2 * m ≠ 1 := by omega

/-- (6,9), coin de type (a) : un carré exige un ordre pair, la source
    en h′ impose 2v = 2m + 1 — impossible. -/
theorem odd_square_kill (v m : Int) : 2 * v ≠ 2 * m + 1 := by omega

/-! ## §6. Lemme 5.4 — Résidus du critère d'absorption (instances, decide)
    Le critère : absorption ⟺ bν = a(k−1). Les chaînes réelles le violent. -/

/-- (6,9) : (a,b,ν,k) = (9,10,2,3) — résidu a(k−1) − bν = −2 ≠ 0. -/
example : (9 : Int) * (3 - 1) - 10 * 2 = -2 := by decide

/-- (8,12), chaîne profonde : (20,35,3,6) — résidu 100 − 105 = −5 ≠ 0. -/
example : (20 : Int) * (6 - 1) - 35 * 3 = -5 := by decide

/-! ## §7. Instances génératrices, tranchées par le noyau -/

example : descProd 7 6 12 ≠ 0 := by decide      -- la colonne (6,7), s = 7/6
example : descProd 3 2 10 ≠ 0 := by decide      -- le plancher (2,3), s = 3/2
example : ¬ (2 : Int) ∣ 3 := by decide
example : Nat.gcd 6 7 = 1 := by decide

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
