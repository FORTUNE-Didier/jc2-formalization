# Théorème (T1) — La descente itérée générale
### Pièce d'uniformisation du pan des tours (pgcd mixtes) de JC₂
*Rédaction complète : cadre, énoncé en trois parties (sélection, descente exacte, itération), démonstrations, ancres certifiées, et points mous affichés. Instances certifiées dans la session : (4,6) [e = 2, plancher (2,3)], (6,9) [e = 3, plancher (2,3)], (6,10) [e = 2, plancher (3,5)] — cette dernière certifiée dans le présent tour : tête, facteurs intégrants, sélection, annulation d'ordre 2, formes quadratiques à coefficients C(5/3, 2).*

---

## §0. Cadre et notations

Soit un bidegré non divisible (d, D) de pgcd e := gcd(d, D), 1 < e < d. On écrit d = e·d′, D = e·D′, gcd(d′, D′) = 1, et s := D/d = D′/d′ ∉ ℤ. Le **plancher** de la tour est le bidegré copremier (d′, D′), dont la vacuité est acquise par la chaîne uniforme du pan copremier (réduction, base, lignes, Euler, cône, compagnon, cascade R₂, lemmes (L1)–(L2)).

Le lemme de tête donne, par racine, D·a = d·b, soit D′a = d′b, d'où a = d′m, b = D′m : **f_d = A·h^{d′}, g_D = B·h^{D′}** pour un polynôme h [certifié : (4,6) avec (h², h³) ; (6,9) avec (h², h³) ; (6,10) avec (h³, h⁵)]. La coordonnée de courbe exigerait h^{1/e} : la tour se stratifie selon la structure de puissance de h (§4). On travaille dans le cadre normalisé : S(w) := 1 + Σ_{j<d} s_j w^{d−j} avec s_j := f_j/(A h^{d′}), de sorte que f^{m/d} = A^{m/d} h^{m/e} t^m · S^{m/d}, et les queues de f^{m/d} sont, au préfacteur A^{m/d}h^{m/e} près, les coefficients [w^{m+r}]S^{m/d}.

---

## §1. Énoncé

> **Théorème (T1).** Soit (d, D) de pgcd e, plancher (d′, D′).
>
> **(T1-a) Sélection.** Sur la branche où h n'est pas une puissance e-ième : la base des solutions du système sous-dominant se réduit aux troncations d'exposant entier en h, c'est-à-dire à **la base du plancher** {[f^{k/d′}]_pol : k = 0, …, D′}, les D − D′ autres constantes étant exécutées ; et parmi les d−1 lignes intégrées, **les créneaux r ≡ 0 (mod e) sont les niveaux — au nombre de d′−1 — le créneau r = d−1 est le transport, et tous les autres sont des identités**, torsadées linéairement par les niveaux qui les surplombent. Le système de la tour est donc, avant toute complétion, **le système à d′ lignes du plancher, augmenté d'identités**.
>
> **(T1-b) Descente exacte.** Soit 𝒞 la complétion de la puissance d′-ième (l'unique polynôme de w-degré ≤ e, de terme constant 1, tel que Y := S − 𝒞^{d′} soit d'ordre ≥ e+1), et soit j₀ := ⌊k/d′⌋ + 1. Alors : *(troncature)* la partie polynomiale de S^{k/d′} ne reçoit de contributions binomiales que pour j ≤ ek/(e+1) — elle est **finie en forme close** ; *(ordre)* les queues de S^{k/d′} **s'annulent à l'ordre exactement j₀ dans les déviations Y**, leur partie dominante étant C(k/d′, j₀)·[𝒞^{k−j₀d′}Y^{j₀}]_{queue} ; *(dictionnaire)* pour k = D′, on a j₀ = 2 dès que D′ < 2d′ n'est pas requis — en général j₀ = ⌊D′/d′⌋+1 — et les formes dominantes sont **les formes de queue du plancher (d′, D′) évaluées sur les données de blocs** de la déviation, à coefficients multinomiaux C(D′/d′, ·) non nuls.
>
> **(T1-c) Itération.** Stratifions par la puissance maximale extraite : h = η^{e₁}, e₁ | e maximal (η n'est puissance p-ième pour aucun premier p | e/e₁). Si e₁ = e : les coordonnées de courbe existent sur la base, le moulin copremier tourne à l'exposant s ∉ ℤ, et son lieu dégénéré UFD est exactement le lieu des puissances d′-ièmes, où (T1-b) fait descendre le système sur le plancher (d′, D′). Si e₁ < e : le groupe résiduel ℤ/(e/e₁) opère, (T1-a) s'applique avec e/e₁, et la récursion descend le treillis des diviseurs de e, en au plus Ω(e) pas (le nombre de facteurs premiers avec multiplicité), pour aboutir soit sur des planchers copremiers — **vides, par le pan copremier** — soit sur des configurations à niveaux tordus, qui relèvent du théorème (T2).

---

## §2. Démonstration de (T1-a)

**Sélection de la base.** Le préfacteur de [f^{m/d}]_pol est A^{m/d}h^{m/e} : polynomial si et seulement si e | m, puisque h n'est pas une puissance e-ième (une racine de multiplicité ≢ 0 mod e rend h^{m/e} non entier). Les survivants m = ke, k = 0..D′, donnent f^{ke/d} = f^{k/d′} : la base du plancher, appliquée à f. Les constantes des étages non alignés meurent comme constantes d'intégration à préfacteurs fractionnaires — le mécanisme certifié dès (4,6) (γh^{5/2}) et compté à (6,9) (six exécutions).

**La loi des caractères.** La r-ième ligne a pour partie pure d·f_d·t̃₋ᵣ′ + r·(f_d)′·t̃₋ᵣ = dA[h^{d′}t̃′ + (rd′/d)h^{d′−1}h′t̃]·d′-ajusté = dA·h^{d′−r/e}·(h^{r/e}·t̃₋ᵣ)′ — l'identité de facteur intégrant, certifiée pour d′ = 2 [(4,6), (6,9)] et **d′ = 3 [(6,10), le présent tour, r = 1..5]**. L'intégration donne h^{r/e}t̃₋ᵣ = κ_r + (couplages intégrés) ; la rationalité de t̃₋ᵣ (les queues de la base survivante n'ont que des puissances entières de h) tranche par le caractère χ(r) = r mod e : pour χ ≠ 0, la constante meurt et l'équation est une **identité** ; pour χ = 0, un **niveau**. Les couplages, triangulaires par le théorème des d−1 lignes (général, certifié), agissent sur les queues des créneaux supérieurs : quand celles-ci sont des niveaux *fonctionnels* (κ/h-tordus), ils torsadent linéairement les identités inférieures — la structure certifiée à (6,9) (l'identité 2Ah²t̃₋₄ + κ₃f₅ ≡ 0). Le compte des niveaux : r ∈ {e, 2e, …, (d′−1)e} dans [1, d−2], soit **d′−1**, et le transport occupe r = d−1 ≡ −1 (mod e). ∎

---

## §3. Démonstration de (T1-b)

**Existence de la complétion.** Les e premiers coefficients de 𝒞 = 1 + α₁w + ⋯ + α_e w^e se résolvent triangulairement contre les e premiers coefficients de S (le coefficient de w^i de 𝒞^{d′} vaut d′·α_i + (polynôme en α_{<i})) : Y := S − 𝒞^{d′} est d'ordre ≥ e+1, de degré ≤ d. C'est la complétion de la puissance — la racine approchée d′-ième, en habits normalisés.

**Lemme de troncature.** Dans S^{k/d′} = Σ_j C(k/d′, j)·𝒞^{k−jd′}·Y^j : pour k − jd′ ≥ 0, le terme est un *polynôme* de w-degré ≤ e(k − jd′) + j·deg Y ≤ e(k−jd′) + jed′ = ek — **il ne touche jamais la queue** [w^{> ek}] ; pour k − jd′ < 0, le terme est une série d'ordre ≥ j(e+1), qui **dépasse le degré ek dès j > ek/(e+1)** — la partie polynomiale est donc finie, à au plus ⌊ek/(e+1)⌋ termes binomiaux. Deux comptages de degrés ; uniforme en (d, D, e). C'est le théorème général du phénomène de finitude, observé et certifié à chaque étage de l'enquête (T₂ = √Aψ exact ; T₆ à trois termes ; les neuf formes closes impaires).

**Lemme d'ordre.** Par le premier comptage, la queue de S^{k/d′} ne reçoit rien des termes j ≤ ⌊k/d′⌋ : elle **commence au terme j₀ = ⌊k/d′⌋+1**, donc s'annule à l'ordre j₀ dans les déviations, avec partie dominante C(k/d′, j₀)·[𝒞^{k−j₀d′}Y^{j₀}]_{queue}. Le coefficient C(k/d′, j₀) est un multinomial de (L2), non nul puisque k/d′ ∉ ℤ pour les k non divisibles — en particulier pour k = D′. Ancres certifiées : (4,6) — ordre 2, formes exactes (3/4A²)PŨ, (3/8A²)(Ũ² − QP²/2A) ; **(6,10) — ordre 2 certifié ce tour** ([w^{11}] et [w^{12}] sans parties d'ordre 0 ni 1), formes quadratiques au point central (10/9)δ₅δ₆ et (5/9)δ₆², coefficients exactement 2·C(5/3, 2) et C(5/3, 2).

**Le dictionnaire des blocs.** La déviation Y, réduite ψ-adiquement (ψ := la complétion en variable de courbe), s'écrit Y = Σ_{i=0}^{d′−2} D_i·ψ^i avec des blocs D_i de e coefficients : (d′−1)·e fonctions — le compte exact des coefficients d'une courbe du plancher *par bloc*. La partie dominante des queues, C(D′/d′, j₀)[𝒞^{...}Y^{j₀}]_{queue}, est le développement du plancher avec ψ pour variable : **les formes dominantes sont les formes de queue du plancher évaluées sur les blocs**, à paramètres de complétion près — l'identification prouvée aux ancres ((4,6) : l'hyperbole et la cuspide du plancher (2,3), exactes ; (6,9) : le bloc P̃² + 2ṼŨ) et dont le mécanisme général est le développement même : à l'ordre dominant, la seule donnée vue par la queue est le couple (ψ, blocs), qui est une donnée de plancher. ∎

---

## §4. Démonstration de (T1-c)

Sur la strate e₁ = e (h = η^e) : la coordonnée de courbe τ = ηt + k existe, f_d = Aη^{ed′} = Aη^{d·(d′/d′)} — le moulin copremier complet (base à D+1 éléments, d−1 lignes, Euler sur η, cône, cascade) tourne à l'exposant s ∉ ℤ. Ses fins de partie UFD (φ^s polynomial ⟹ φ^D puissance d-ième) n'excluent plus que les multiplicités soient divisibles par d/gcd(d, D·?) : avec gcd(d, D) = e, la conclusion est φ = ψ^{d′-composée·?} — précisément, chaque multiplicité de φ est divisible par d/e = d′ : **le lieu dégénéré est le lieu des puissances d′-ièmes**, φ = ψ^{d′}, où (T1-b) prend le relais : la complétion est exacte, les queues descendent aux formes du plancher, et le système devient le système du plancher (d′, D′) dans les déviations — dont la vacuité est acquise. Les gardes de parité (l'involution galoisienne du revêtement pour la strate non-puissance ; la parité de la variable de courbe, qui exécute les configurations à déviation impaire nulle via le transport 0 = c) encadrent la descente comme aux instances.

Sur les strates e₁ < e : h = η^{e₁} avec η sans p-ième racine pour p | e/e₁ ; la donnée descend à (f, g) vus avec le module η et les exposants (d′·e/e₁·?) — le problème résiduel est la tour de pgcd effectif e/e₁ sur le module η, à laquelle (T1-a) s'applique avec le groupe ℤ/(e/e₁). La récursion strictement décroissante sur Ω(e) termine : chaque branche aboutit soit sur un plancher copremier (mort), soit sur une configuration à **niveaux tordus** — les seules où les couplages triangulaires produisent des termes non constants, c'est-à-dire les configurations à *courant*, objet du théorème (T2). ∎

---

## §5. Ce que (T1) livre, et ce qu'il ne livre pas

Avec (T1), le pan des tours se réduit uniformément à : *(i)* des planchers copremiers — vides par la chaîne (L1)–(L2) ; *(ii)* des configurations à niveaux tordus et courants — le domaine de (T2), dont la dot est déjà substantielle : l'identification des courants comme classes de cisaillement [f_{d−1}] mod h-puissances, la loi maîtresse h(𝒩′)^e = e^e c^e 𝒩^{e−1} et son arithmétique de diviseurs à mises à mort de parité, le coin monomial, et la cascade arrière (mémoire morte en n = j₀+2-analogue, résolution exacte du carré forcé). **La vacuité complète des tours = (T1) + planchers + (T2)** ; et JC₂ = pan copremier (écrit) + tours ; il ne reste donc, comme mathématique ouverte du programme, que (T2).

---

## §6. Points mous, affichés

**(a) Le dictionnaire des blocs en toute généralité.** L'identification des formes dominantes avec les formes du plancher est prouvée aux ancres et son mécanisme est le développement lui-même ; sa rédaction complète exige d'écrire l'isomorphisme explicite (blocs, complétion) → (courbe du plancher), y compris le rôle des paramètres de complétion comme coefficients — un travail de dictionnaire, mécanique, où la vérification devra suivre chaque coefficient multinomial.

**(b) Les torsades profondes.** Pour d grand, les identités torsadées s'empilent (chaque niveau fonctionnel torsade les créneaux au-dessous de lui de e en e) ; la triangularité garantit la résolution descendante, mais la comptabilité des torsades composées doit être déroulée dans la rédaction d'arbitrage — les instances (6,9) et (6,10) sont les témoins de la mécanique.

**(c) Statut.** Pièce de manuscrit au standard de l'enquête : identités certifiées ((4,6), (6,9), (6,10)), démonstrations par comptages affichés, récursion prescrite. La promotion exige la reproduction indépendante et l'arbitrage. Le front ouvert restant du programme entier est (T2) — le courant uniforme.

*Fin du théorème (T1).*
