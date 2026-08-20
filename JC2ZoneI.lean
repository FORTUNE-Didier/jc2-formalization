/- ============================================================================
   JC2ZoneI.lean — Zone (i) : LA MESURE DE TERMINAISON de la cascade de gel
   Lean 4 noyau pur, ZÉRO sorry. La consigne de la tombe Moh, exécutée :
   formaliser la mesure AVANT les preuves. Contenu : l'état abstrait de la
   cascade (L1b), l'ordre lexicographique (gels, épinglages, ordres), sa
   BONNE FONDATION démontrée (récurrence forte incluse), et le théorème
   « aucune chaîne de descente infinie ». Le reliquat de la zone (i) est
   l'instanciation : chaque opération concrète décroît cette mesure. -/

namespace JC2

/-- L'état abstrait de la cascade de gel : la somme des ordres dominants
    positifs, le nombre de constantes λ non gelées, le nombre de valeurs
    non épinglées. -/
structure Etat where
  gels : Nat
  epingles : Nat
  ordres : Nat

/-- La décroissance lexicographique stricte, priorité (gels, épingles, ordres) :
    un gel peut bouleverser les ordres, un épinglage aussi — d'où l'ordre
    des priorités ; un pas d'arête ne touche qu'aux ordres. -/
def LexLt (t s : Etat) : Prop :=
  t.gels < s.gels
  ∨ (t.gels = s.gels ∧ t.epingles < s.epingles)
  ∨ (t.gels = s.gels ∧ t.epingles = s.epingles ∧ t.ordres < s.ordres)

/-- Récurrence forte sur Nat, démontrée à la main (noyau pur). -/
theorem strong_ind {P : Nat → Prop}
    (h : ∀ n, (∀ m, m < n → P m) → P n) : ∀ n, P n := by
  have hQ : ∀ n, ∀ m, m ≤ n → P m := by
    intro n
    induction n with
    | zero =>
      intro m hm
      have hm0 : m = 0 := by omega
      subst hm0
      exact h 0 (fun k hk => by omega)
    | succ n ih =>
      intro m hm
      cases Nat.lt_or_ge m (n+1) with
      | inl hlt => exact ih m (by omega)
      | inr hge =>
        have hm1 : m = n+1 := by omega
        subst hm1
        exact h (n+1) (fun k hk => ih k (by omega))
  intro n
  exact hQ n n (Nat.le_refl n)

/-- **La bonne fondation de la mesure** : tout état est accessible —
    triple récurrence forte emboîtée sur (gels, épingles, ordres). -/
theorem acc_lex : ∀ s : Etat, Acc LexLt s := by
  have H : ∀ g, ∀ s : Etat, s.gels = g → Acc LexLt s := by
    refine strong_ind (fun g IH1 => ?_)
    have H2 : ∀ e, ∀ s : Etat, s.gels = g → s.epingles = e → Acc LexLt s := by
      refine strong_ind (fun e IH2 => ?_)
      have H3 : ∀ o, ∀ s : Etat,
          s.gels = g → s.epingles = e → s.ordres = o → Acc LexLt s := by
        refine strong_ind (fun o IH3 => ?_)
        intro s hg he ho
        constructor
        intro t ht
        cases ht with
        | inl h1 =>
          exact IH1 t.gels (by omega) t rfl
        | inr h' =>
          cases h' with
          | inl h2 =>
            exact IH2 t.epingles (by omega) t (by omega) rfl
          | inr h3 =>
            exact IH3 t.ordres (by omega) t (by omega) (by omega) rfl
      intro s hg he
      exact H3 s.ordres s hg he rfl
    intro s hg
    exact H2 s.epingles s hg rfl
  intro s
  exact H s.gels s rfl

/-- La mesure est bien fondée. -/
theorem cascade_bien_fondee : WellFounded LexLt := ⟨acc_lex⟩

/-- **Le théorème de terminaison** : aucune exécution infinie de la cascade
    n'existe — toute suite d'états strictement décroissante pour la mesure
    est finie. C'est l'ossature formelle du Lemme (L1b). -/
theorem pas_de_chaine_infinie (f : Nat → Etat)
    (hd : ∀ n, LexLt (f (n+1)) (f n)) : False := by
  have key : ∀ s, Acc LexLt s →
      ∀ (g : Nat → Etat), g 0 = s → (∀ n, LexLt (g (n+1)) (g n)) → False := by
    intro s hs
    induction hs with
    | intro x hx ih =>
      intro g hg0 hgd
      have h1 : LexLt (g 1) x := by rw [← hg0]; exact hgd 0
      exact ih (g 1) h1 (fun n => g (n+1)) rfl (fun n => hgd (n+1))
  exact key (f 0) (acc_lex (f 0)) f rfl hd


/-! ## La machine à états : les pas concrets et le théorème d'aboutissement -/

/-- Les trois pas de la cascade, chacun portant sa clause de décroissance :
    le gel d'une constante λ (priorité 1), l'épinglage d'une valeur
    (priorité 2, à gels constants), la chute d'arête (priorité 3, à gels et
    épinglages constants). La quatrième sortie — le sommet-B, contradiction
    immédiate — n'a pas d'état suivant : elle est traitée à l'instanciation. -/
inductive Pas : Etat → Etat → Prop
  | gel {s t : Etat} (h : t.gels < s.gels) : Pas s t
  | epinglage {s t : Etat} (h1 : t.gels = s.gels)
      (h2 : t.epingles < s.epingles) : Pas s t
  | arete {s t : Etat} (h1 : t.gels = s.gels) (h2 : t.epingles = s.epingles)
      (h3 : t.ordres < s.ordres) : Pas s t

/-- Chaque pas décroît strictement la mesure. -/
theorem pas_decroit {s t : Etat} (h : Pas s t) : LexLt t s := by
  cases h with
  | gel h => exact Or.inl h
  | epinglage h1 h2 => exact Or.inr (Or.inl ⟨h1, h2⟩)
  | arete h1 h2 h3 => exact Or.inr (Or.inr ⟨h1, h2, h3⟩)

/-- Atteignabilité en un nombre fini de pas. -/
inductive Atteint : Etat → Etat → Prop
  | refl (s : Etat) : Atteint s s
  | pas {s u t : Etat} (h : Pas s u) (h' : Atteint u t) : Atteint s t

/-- Un état est terminal si aucun pas ne s'y applique. -/
def Terminal (s : Etat) : Prop := ∀ u, ¬ Pas s u

/-- **Le théorème de la machine** : toute exécution de la cascade de gel
    atteint, en un nombre fini de pas, un état terminal. Jointe à la bonne
    fondation, c'est la seconde moitié du squelette logique du Lemme (L1b) :
    la classification ne peut ni boucler, ni s'égarer — elle aboutit, et il
    ne reste à l'instanciation qu'à identifier les terminaux aux
    configurations classées de la dichotomie (L1c). -/
theorem toute_execution_aboutit :
    ∀ s : Etat, ∃ t : Etat, Atteint s t ∧ Terminal t := by
  intro s
  have hacc := acc_lex s
  induction hacc with
  | intro x hx ih =>
    cases Classical.em (∃ u, Pas x u) with
    | inl h =>
      cases h with
      | intro u hu =>
        cases ih u (pas_decroit hu) with
        | intro t ht =>
          exact ⟨t, Atteint.pas hu ht.1, ht.2⟩
    | inr h =>
      exact ⟨x, Atteint.refl x, fun u hu => h ⟨u, hu⟩⟩


end JC2
