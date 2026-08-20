/-
  jc2_statements.lean — Squelette d'énoncés pour la formalisation du manuscrit JC₂
  ================================================================================
  AVERTISSEMENT : fichier NON COMPILÉ (produit hors chaîne Lean). Lean 4 + Mathlib,
  noms d'API à ajuster selon la version. Étape zéro du protocole (voir blueprint) :
  revue humaine de ces ÉNONCÉS avant toute preuve — le problème de spécification
  (« l'énoncé Lean dit-il ce que le manuscrit veut dire ? ») est le premier juge.
  Convention : chaque `sorry` de couche [I] correspond à un certificat SymPy de la
  session, référencé en commentaire ; les puissances fractionnaires sont partout
  remplacées par leurs caractérisations (EDO, normes galoisiennes).
-/
import Mathlib

open MvPolynomial Finset

noncomputable section
namespace JC2

/-- Le jacobien d'un couple de polynômes du plan. -/
def jac (f g : MvPolynomial (Fin 2) ℂ) : MvPolynomial (Fin 2) ℂ :=
  pderiv 0 f * pderiv 1 g - pderiv 1 f * pderiv 0 g

/-- Couple de Keller : jacobien constant non nul. -/
def IsKeller (f g : MvPolynomial (Fin 2) ℂ) : Prop :=
  ∃ c : ℂ, c ≠ 0 ∧ jac f g = C c

/-- Le x₂-bidegré (le degré en la seconde variable). -/
def biDeg (f : MvPolynomial (Fin 2) ℂ) : ℕ := degreeOf 1 f

/-! ## Théorème principal (JC₂) -/

/-- **Conjecture jacobienne plane** : tout couple de Keller provient d'un
    automorphisme de l'algèbre de polynômes. -/
theorem jc2_main (f g : MvPolynomial (Fin 2) ℂ) (h : IsKeller f g) :
    ∃ φ : MvPolynomial (Fin 2) ℂ ≃ₐ[ℂ] MvPolynomial (Fin 2) ℂ,
      φ (X 0) = f ∧ φ (X 1) = g := by
  sorry -- Assemblage : thm_A + thm_B + thm_CD (manuscrit §6)

/-! ## Théorème A — Réduction aux bidegrés non divisibles -/

/-- Vacuité des bidegrés non divisibles ⟹ JC₂. (Manuscrit §2 ; lemme de tête [I,
    certifié] + descente euclidienne par automorphismes triangulaires [II] +
    colonnes d ≤ 1 [II].) -/
theorem thm_A
    (H : ∀ f g : MvPolynomial (Fin 2) ℂ, IsKeller f g →
      2 ≤ biDeg f → biDeg f ≤ biDeg g → ¬ (biDeg f ∣ biDeg g) → False)
    (f g : MvPolynomial (Fin 2) ℂ) (h : IsKeller f g) :
    ∃ φ : MvPolynomial (Fin 2) ℂ ≃ₐ[ℂ] MvPolynomial (Fin 2) ℂ,
      φ (X 0) = f ∧ φ (X 1) = g := by
  sorry

/-! ## Théorème B — Vacuité des colonnes copremières (manuscrit §3) -/

theorem thm_B (f g : MvPolynomial (Fin 2) ℂ) (h : IsKeller f g)
    (hd : 2 ≤ biDeg f) (hle : biDeg f ≤ biDeg g)
    (hcop : Nat.Coprime (biDeg f) (biDeg g)) : False := by
  sorry -- Lemmes 3.1–3.10 ; zones de scrutin : 3.9 (gel) et 3.10 (terminaux)

/-- **Lemme 3.7 (sommets multinomiaux, couche [I], certifié à s symbolique).**
    Le produit descendant s(s−1)⋯(s−k+1) est non nul pour s non entier :
    la clef combinatoire unique de toutes les mises à mort de sommet. -/
theorem lem_3_7_multinomial (s : ℚ) (hs : ∀ n : ℤ, s ≠ (n : ℚ)) (k : ℕ) :
    ∏ i ∈ range k, (s - (i : ℚ)) ≠ 0 := by
  refine prod_ne_zero_iff.mpr fun i _ hzero => hs (i : ℤ) ?_
  push_cast
  linarith [sub_eq_zero.mp hzero]

/-- **Lemme 3.4 (récurrence du cône, forme EDO, couche [I], certifié).**
    Les puissances fractionnaires sont remplacées par la caractérisation :
    si d • φ * F′ = D • φ′ * F (dans les séries), alors les « moments »
    (coefficients de queue) satisfont la récurrence à mémoire morte en a = 0. -/
theorem lem_3_4_cone_recurrence
    (d D : ℕ) (φ : Polynomial ℂ) (F : PowerSeries ℂ)
    (hODE : (d : ℂ) • ((PowerSeries.C ℂ).comp φ.toPowerSeries * PowerSeries.derivative ℂ F)
          = sorry) : sorry := by
  sorry -- Spécification à finaliser en revue : voir blueprint §1 (option LaurentSeries)

/-! ## Théorème C∪D — Vacuité des tours (manuscrit §4–§5) -/

theorem thm_CD (f g : MvPolynomial (Fin 2) ℂ) (h : IsKeller f g)
    (hd : 2 ≤ biDeg f) (hle : biDeg f ≤ biDeg g)
    (hnd : ¬ (biDeg f ∣ biDeg g)) : False := by
  sorry -- (T1) sélection/descente/itération + (T2) courant : lemmes 4.1–4.5, 5.1–5.6

/-- **Lemme 5.1 (loi maîtresse, couche [I], certifié à e symbolique).**
    Cadre différentiel abstrait : K corps, ∂ dérivation. La norme galoisienne
    N = h^{e−1}W^e transforme le transport pur en identité rationnelle. -/
theorem lem_5_1_master_law
    {K : Type*} [Field K] (∂ : Derivation ℚ K K)
    (h W c : K) (e : ℕ) (he : 2 ≤ e)
    (transport : (e : K) * h * ∂ W + ((e : K) - 1) * ∂ h * W = (e : K) * c) :
    h * (∂ (h ^ (e - 1) * W ^ e)) ^ e
      = (e : K) ^ e * c ^ e * (h ^ (e - 1) * W ^ e) ^ (e - 1) := by
  sorry -- Certificat : loi maîtresse à e symbolique ; cible `ring`-adjacente après Leibniz

/-- **Lemme 5.4 (identité d'extraction des chaînes, couche [I], certifié à
    (a, b, ν, k) symboliques).** Tout terme de chaîne se décompose en partie
    exacte + résidu de coefficient (a(k−1) − bν)/ν : le critère bν = a(k−1). -/
theorem lem_5_4_extraction
    {K : Type*} [Field K] (∂ : Derivation ℚ K K)
    (f h : K) (hh : h ≠ 0) (a b : K) (ν k : ℕ) (hν : 1 ≤ ν) :
    a * f ^ (ν - 1) * ∂ f * h ^ (1 - (k : ℤ)) - b * f ^ ν * ∂ h * h ^ (-(k : ℤ))
      = (a / ν) * ∂ (f ^ ν * h ^ (1 - (k : ℤ)))
        + ((a * ((k : K) - 1) - b * ν) / ν) * f ^ ν * ∂ h * h ^ (-(k : ℤ)) := by
  sorry -- zpow sur corps ; certificat symbolique de la session

/-- **Lemme 5.6 (cascade arrière, forme algébrique).** L'unicité de la puissance
    parfaite : sur ℚ, les conditions de queue {c_{n} = 0 consécutifs} du binôme
    (1 + Σσᵢuⁱ)^{D′/d′} n'ont pour solution que σᵢ = C(d′, i)ρⁱ.
    Certifié aux instances (d′, n-mort) = (2, 4) et (3, 7) ; l'énoncé général
    est la cible [II] avec la récurrence pour seul outil. -/
theorem lem_5_6_backward_cascade : sorry := by sorry

end JC2
