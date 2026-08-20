/- JC2Core.lean — Vérification Lean (noyau pur, sans Mathlib) de la clef
   combinatoire du manuscrit JC₂ : lemme 3.7 (sommets multinomiaux), forme
   entière. Forme rationnelle du manuscrit : pour s = p/q NON ENTIER, le
   produit descendant s(s−1)⋯(s−k+1) est non nul. Forme entière équivalente
   (dénominateurs chassés par q^k) : si q ∤ p alors ∏_{i<k}(p − i·q) ≠ 0. -/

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

/-- **Lemme 3.7 (forme entière).** Si q ∤ p, aucun produit descendant ne
    s'annule : la non-intégrité de s = p/q rend tout sommet multinomial
    vivant — la monnaie unique des mises à mort du manuscrit. -/
theorem descProd_ne_zero (p q : Int) (h : ¬ q ∣ p) :
    ∀ k, descProd p q k ≠ 0
  | 0 => show (1 : Int) ≠ 0 by decide
  | k+1 => mul_ne_zero' (descProd_ne_zero p q h k) (factor_ne_zero p q h k)

/- L'instance génératrice (d, D) = (6, 7), s = 7/6, profondeur 12 : -/
example : descProd 7 6 12 ≠ 0 := by decide
example : ¬ (6 : Int) ∣ 7 := by decide
