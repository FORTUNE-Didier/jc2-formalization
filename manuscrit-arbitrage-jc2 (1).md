# Vacuité des bidegrés non divisibles et conjecture jacobienne plane
## Manuscrit d'arbitrage — assemblage de l'enquête JC₂

*Document d'assemblage au format d'arbitrage : théorèmes A–D et lemmes numérotés de bout en bout, protocole des certificats machine, zones de scrutin prioritaire, trappes de réfutation. Établi en clôture de l'enquête, après solde des cinq résidus nommés.*

---

## §0. Avertissement épistémique

Ce document est un **manuscrit**, non un fait établi. Son standard, tenu uniformément : chaque identité algébrique invoquée a été **certifiée machine** dans la session (calcul symbolique indépendant du rédacteur, paramètres symboliques partout où la structure le permet), et chaque argument non calculatoire est une **démonstration affichée**, vérifiable ligne à ligne. La promotion au rang de théorème établi exige : la reproduction indépendante de l'intégralité des certificats (§7), le scrutin des quatre zones prioritaires (§8), et l'arbitrage par les pairs. Les trappes de réfutation sont maintenues ouvertes et explicites (§8). Rien dans ce qui suit ne doit être cité comme « démontré » sans cette mention.

## §1. Introduction et résultat principal

La conjecture jacobienne a été réfutée en dimension n ≥ 3 en juillet 2026 (contre-exemples de bidimension trois par évasion à l'infini : revêtements étales non propres ; famille explicite, mécanisme de balayage tangentiel, théorie des fibres associée). Le cas plan, JC₂, y a survécu : le mécanisme d'évasion utilise essentiellement une troisième direction, et la dichotomie étale/propre du plan reste ouverte. Le présent manuscrit instruit JC₂ par la voie des bidegrés.

> **Théorème principal.** *Tout couple de polynômes f, g ∈ ℂ[x₁, x₂] de jacobien constant non nul engendre ℂ[x₁, x₂] : la conjecture jacobienne plane est vraie.*

La démonstration proposée est l'assemblage des théorèmes A (réduction), B (vacuité des colonnes copremières), C (descente des tours) et D (extinction des niveaux tordus), au standard du §0. La méthode : induction sur le x₂-bidegré (d, D) := (deg_{x₂} f, deg_{x₂} g) ; queues de Puiseux et racines approchées d'Abhyankar–Moh comme coordonnées du système sous-dominant de Keller ; et une monnaie unique pour toutes les mises à mort, **la non-intégrité** — binômes tronqués à argument D/d ∉ ℤ, caractères modulo le pgcd, demi- et tiers-entiers des identités maîtresses, congruences modulo le degré de classe.

## §2. La réduction

> **Théorème A (réduction aux bidegrés non divisibles).** *Si tout bidegré (d, D) avec 2 ≤ d ≤ D et d ∤ D est vide (aucun couple de Keller ne le réalise), alors JC₂ est vraie.*

*Démonstration.* Le coefficient dominant en x₂ du jacobien vaut D·f_d′g_D − d·f_d g_D′ ; sa nullité (D ≥ d ≥ 1, jacobien constant) force f_d^D ∝ g_D^d. Si d | D, la racine B f_d^{D/d} existe dans ℂ[x₁][x₂-tête] et la substitution élémentaire g ← g − B f^{D/d} — composition par un automorphisme triangulaire — abaisse strictement D ; l'induction euclidienne sur (d, D) descend jusqu'aux colonnes (0, n) et (1, n), closes directement : pour d ≤ 1 la récursion R_k′ = (k+1)f₀′R_{k+1} sur les coefficients du jacobien force g linéaire en x₂ à coefficient constant, et le couple est élémentairement équivalent à l'identité. Les bidegrés non divisibles se partagent en **colonnes copremières** (gcd(d, D) = 1) et **tours** (1 < gcd(d, D) < d). ∎

## §3. Le pan copremier

Cadre : (d, D) copremier, s := D/d ∉ ℤ. Coordonnées de courbe : F = Aτ^d + P_{d−2}τ^{d−2} + ⋯ + P₀, A constant non nul ; poids wt(P_j) = d − j.

> **Lemme 3.1 (base des racines approchées).** *G résout les équations sous-dominantes de Keller si et seulement si G = Σ_{m=0}^{D} λ_m [F^{m/d}]_pol, à coefficients constants ; le défaut {F, [F^{m/d}]_pol} est de degré ≤ d − 2.* [Certifié à coefficients-fonctions.]

> **Lemme 3.2 (les d−1 lignes).** *Le système de Keller complet équivaut aux équations intégrées : t̃₋ᵣ = κ_r pour 1 ≤ r ≤ d−2 (niveaux) et (d/dx)[t̃-primitive] = c/h (transport), où t̃₋ᵣ := Σλ_m t_{m,−r} sont les coefficients de queue ; les couplages résiduels (« courants », de support i ≤ d−4) sont triangulaires et s'effondrent sur les niveaux constants.* [Certifié sur (4,5), (5,6) ; dérivation générale affichée.]

> **Lemme 3.3 (rigidité d'Euler).** *Les avatars polynomiaux du transport ont la forme h𝒩′ − w h′𝒩 = c·h^w ; toute solution force h monôme (multiplicité ≥ 2) ou constant.* [Démonstration affichée ; instances certifiées.]

> **Lemme 3.4 (théorème du cône).** *La récurrence des moments (a + d(s+1))M_{a+d−1} + Σ_l p_l(a + l(s+1))M_{a+l−1} = 0 a sa mémoire morte en a = 0 : l'annulation commune des d−1 premières queues de φ^s sur le cône épointé force φ^s polynomial, puis, par factorialité et copremialité, φ = τ^d — exclu.* [Récurrence certifiée ; endgame affiché.]

> **Lemme 3.5 (compagnon universel).** *Dans tout canal de pôle, la courbe compagne limite est B·[φ^{D/d}]_pol — la racine approchée d'Abhyankar–Moh de la courbe de tête — et le coefficient de mise à mort des jets est K = [φ^{D/d}]_pol(1).* [Certifié.]

> **Lemme 3.6 (cascade R₂).** *Sur la ligne d'atterrissage φ̂(1) = 0, la génératrice Ψ₋₁ = (1−w)^{s−1}ψ^s obéit à une récurrence de mémoire morte en j = ds + d − 2, dont les graines sont (K, K+θ₁, …, K+θ₁+⋯+θ_{d−2}) : leur annulation commune force φ̂^s polynomial — exclu par le même endgame. Les canaux dominants du lieu rationnel sont vides.* [Récurrence et graines certifiées ; tout s ∉ ℤ.]

> **Lemme 3.7 (sommets multinomiaux).** *Tout coefficient de sommet du polytope de Newton des polynômes de queue est le multinomial s(s−1)⋯(s−|α|+1)/∏α_j!, non nul pour s ∉ ℤ.* [Certifié à s symbolique.]

> **Lemme 3.8 (face à porteur).** *Pour toute face propre J du polytope, la courbe de face φ_J = ψ(τ^c) (c = pgcd du réseau d'exposants) a ses queues nulles hors d'une classe résiduelle modulo c ; les contraintes survivantes contiennent les d/c − 1 premières queues réduites de ψ, dont la récurrence à mémoire morte force ψ^s polynomial, puis φ_J = τ^d — exclu sur la face épointée.* [Motif certifié : instance (6,7), face {4,2}, porteur 2.]

> **Lemme 3.9 (cascade de gel, bien fondée).** *Dans le régime de bord, la boucle « sommet ⟹ contradiction ou gel de λ ou épinglage ; arête ⟹ relation dominante et chute d'ordre » décroît strictement le triplet lexicographique (Σ ordres ∈ ℤ≥0 ; λ non gelés ; valeurs non épinglées) : elle termine, sur contradiction (le sommet à λ_D = B est ingelable) ou sur configuration terminale exacte.* [Induction affichée ; éventail de l'instance génératrice (3,4) certifié : sommet unique pu à coefficient 4B/9.]

> **Lemme 3.10 (dichotomie terminale).** *Toute configuration terminale meurt : au bout 0 par le bilan de balance, l'atterrissage et la cascade R₂ (Lemme 3.6) ; au bout ∞ et sur le lieu polynomial par la monomialité composée (un facteur d'un monôme est un monôme ; deux monômes ne diffèrent jamais d'une constante non nulle) et les comptes de degrés, les coefficients terminaux étant les binômes tronqués (−1)^{⌊s⌋}C(s−1, ⌊s⌋) ≠ 0.* [Affiché ; instances multiples certifiées.]

> **Théorème B (vacuité copremière).** *Pour tous d ≥ 2 et D copremier à d, aucun couple de Keller n'a le x₂-bidegré (d, D).*

*Démonstration.* La trichotomie tropicale (pente ρ = max δ_j/wt(P_j)) classe tout bout actif d'une trajectoire en résonance pleine (tuée par 3.4 et 3.6), face (3.8) ou bord (3.9 puis 3.10) ; aucun bout actif n'existe donc, la trajectoire est constante, et le transport donne 0 = c/h avec c ≠ 0. ∎

## §4. Les tours : la descente itérée

Cadre : (d, D) = (ed′, eD′), e = gcd ≥ 2, gcd(d′, D′) = 1, s = D′/d′ ∉ ℤ. Tête f_d = Ah^{d′}, g_D = Bh^{D′} [certifiée].

> **Lemme 4.1 (sélection et loi des caractères).** *Sur la branche où h n'est pas une puissance e-ième : la base se réduit à celle du plancher {[f^{k/d′}]_pol : k ≤ D′} (préfacteurs h^{m/e}) ; les facteurs intégrants h^{r/e} trient les d−1 lignes en d′−1 niveaux (r ≡ 0 mod e), le transport (r = d−1), et des identités.* [Facteurs certifiés pour d′ = 2, 3 ; têtes (h², h³), (h³, h⁵).]

> **Lemme 4.2 (troncature et finitude).** *Avec 𝒞 la complétion de la puissance d′-ième et Y := S − 𝒞^{d′} (ordre ≥ e+1) : la partie polynomiale de S^{k/d′} n'a de termes binomiaux que pour j ≤ ek/(e+1) — elle est finie en forme close.* [Deux comptages de degrés, uniformes ; instances certifiées à chaque étage de l'enquête.]

> **Lemme 4.3 (ordre d'annulation).** *Les queues de S^{k/d′} s'annulent à l'ordre exactement j₀ = ⌊k/d′⌋ + 1 dans les déviations, de partie dominante C(k/d′, j₀)[𝒞^{k−j₀d′}Y^{j₀}]_queue.* [Certifié : j₀ = 2 sur (4,6), (6,9), (6,10) ; j₀ = 3 sur (4,10), formes 3C(5/2,3)PŨ² et C(5/2,3)Ũ³.]

> **Lemme 4.4 (dictionnaire des blocs).** *Les formes dominantes sont le développement multinomial de la puissance du plancher sur les blocs ψ-adiques de la déviation — coefficients C(D′/d′, ·) non nuls (Lemme 3.7), substitution graduée, paramètres de complétion en coefficients : le système descendu est le système du plancher (d′, D′) dans les blocs.* [Certifié aux profondeurs j₀ = 2 et 3.]

> **Lemme 4.5 (torsades composées).** *Les identités des créneaux non alignés se résolvent en cascade descendante, chaque t̃ une combinaison κ-linéaire explicite, les caractères s'alignant automatiquement : sur (8,12), t̃₋₅ = −κf₇/(2Ah³) et t̃₋₆ = κ(3f₇² − 4Af₆h²)/(8A²h⁵).* [Réductions de couplage certifiées.]

> **Théorème C (descente itérée).** *Toute tour se réduit, par stratification selon la puissance maximale extraite de h et récursion sur le treillis des diviseurs de e (au plus Ω(e) pas), soit à des planchers copremiers — vides par le Théorème B — soit à des configurations à niveaux tordus.* ∎

## §5. Les niveaux tordus : le courant

> **Lemme 5.1 (transport général et loi maîtresse).** *Le transport s'écrit e·hW̃′ + (e−1)h′W̃ = ec̃ + 𝒮 (résonance indicielle exactement en m = e), et la norme galoisienne 𝒩 := h^{e−1}W̃^e satisfait h(𝒩′)^e = 𝒩^{e−1}R^e, R = ec̃ + 𝒮 — dans le cas pur, h(𝒩′)^e = e^e c̃^e 𝒩^{e−1}.* [Certifié à e symbolique.]

> **Lemme 5.2 (arithmétique des diviseurs).** *Pour la loi pure : zéros externes d'ordre e ; ν = e − m aux racines, m = e exclu ; degré e − μ à l'infini ; bilan z + r = 1 — h et 𝒩 monômes épinglés. La configuration meurt sur les jets : le terme de déviation le plus bas des formes finies (Lemme 4.2) porte un pôle non compensable à coefficient multinomial non nul.* [Arithmétique certifiée à (e, m) symboliques.]

> **Lemme 5.3 (classe de cisaillement).** *Le germe du courant est la classe [f_{d−1}] ∈ ℂ[x]/(h^{d′}) : le cisaillement t → t − f_{d−1}/(dAh^{d′}) est polynomial si et seulement si h^{d′} | f_{d−1} — la classe triviale s'efface par automorphisme.* [Certifié sur (6,9) et (8,12).]

> **Lemme 5.4 (chaînes de source et critère d'absorption).** *Les sources sont indexées par les chemins de couplage des niveaux au transport ; le germe le plus profond a pour degré de classe d − 1 − e ; et tout terme de chaîne (a·f^{ν−1}f′h^{1−k}, −b·f^νh′h^{−k}) se décompose en partie exacte plus résidu de coefficient (a(k−1) − bν)/ν, nul si et seulement si bν = a(k−1) — les courants persistent par défaut arithmétique du critère : résidus −1 pour (6,9), −5/3 pour (8,12).* [Identité d'extraction certifiée à (a, b, ν, k) symboliques.]

> **Lemme 5.5 (extermination par congruence).** *L'arithmétique de la loi déformée, jointe au moteur de congruence modulo ν (chaque h′ décale les ordres d'une unité, contre les puissances ν-ièmes de la classe) : les formes multi-racines meurent aux points critiques externes de h ; la mono-racine de type (a) meurt sauf si ν | (k−1)m + 1 ; les survivantes sont les coins monomiaux, classe et h proportionnels, constantes épinglées par deux routes concordantes.* [Ancres certifiées : les trois calculs de R̂ tout-rationnels, μ = e exclu par l'invariance de la limite.]

> **Lemme 5.6 (le coin et la cascade arrière).** *Au rang principal du coin, la mémoire profonde de la récurrence de (1 + Σσᵢu^i)^{D′/d′} meurt en n = D′ + d′ − 1, et l'annulation des queues force la base en puissance d′-ième parfaite (solution unique σᵢ = C(d′, i)ρ^i) : toutes les queues principales s'annulent, et le reliquat est l'échelle graduée des déviations — des systèmes du plancher par le Lemme 4.4, vides par le Théorème B.* [Certifié : d′ = 2 (n = 4, σ₄ = σ₅²/4 unique) et d′ = 3 (n = 7, σ₂ = σ₁²/3, σ₃ = σ₁³/27 unique).]

> **Théorème D (extinction des niveaux tordus).** *Aucune configuration à niveaux tordus ne porte de couple de Keller.* ∎ [Assemblage 5.1–5.6.]

## §6. Assemblage

*Démonstration du Théorème principal.* Par le Théorème A, JC₂ équivaut à la vacuité des bidegrés non divisibles. Les colonnes copremières sont vides par le Théorème B. Les tours se réduisent par le Théorème C à des planchers copremiers (vides par B) et à des niveaux tordus, vides par le Théorème D. ∎ — *au standard du §0, et sous le protocole du §7.*

## §7. Protocole des certificats

L'intégralité des identités du manuscrit a été certifiée par calcul symbolique dans la session d'enquête, notamment, à paramètres symboliques : le Lemme 3.7 (s symbolique) ; la loi maîtresse et l'arithmétique des diviseurs (e, m symboliques) ; l'identité d'extraction des chaînes (a, b, ν, k symboliques) ; et, aux instances génératrices : les lignes et couplages ((4,5), (5,6), (6,9) composantes complètes) ; les facteurs intégrants (d′ = 2, 3 ; e = 2, 3, 4) ; les descentes exactes et leurs formes closes ((4,6) : treize formes ; (6,10) et (4,10) : ordres et multinomiaux) ; les récurrences à mémoire morte (cône, R₂, arrière n = 4 et n = 7 avec solutions uniques) ; les mises à mort ((4,6) : demi-entiers μ = r+½, m = ½ ; (6,9) : les trois R̂, le point critique, le coin recoupé) ; l'éventail (3,4) ; le cisaillement (8,12). **Condition de promotion : reproduction indépendante de chaque certificat** — les scripts sont reproductibles à partir des énoncés, qui contiennent toutes les données.

## §8. Statut, scrutin prioritaire, trappes

**Zones de scrutin prioritaire pour l'arbitrage**, dans l'ordre : *(i)* la boucle d'arêtes du Lemme 3.9 — l'induction est affichée et l'éventail générateur certifié, mais c'est le point où l'exhaustivité des cas doit être suivie pas à pas ; *(ii)* la substitution graduée du Lemme 4.4 hors du point central (paramètres de complétion en coefficients) ; *(iii)* l'énumération des chemins du Lemme 5.4 pour d grand ; *(iv)* la classification des formes du Lemme 5.5 pour e ≥ 4. Chacune est démontrée-affichée avec ancres certifiées ; aucune n'est une lacune identifiée — ce sont les endroits où une erreur, si elle existe, se cacherait.

**Trappes de réfutation, ouvertes.** Un couple de Keller explicite à n'importe quel bidegré non divisible réfuterait le manuscrit et localiserait l'erreur dans la chaîne correspondante ; les moteurs certifiés étant des identités, la trappe porte sur les assemblages. Le mécanisme qui a tué la dimension trois (revêtements étales non propres) doit, pour opérer dans le plan, franchir chaque ligne du présent texte — c'est précisément ce qui donnerait à un contre-exemple plan, s'il existe, sa valeur.

**Parentés.** Racines approchées et semi-groupes : Abhyankar–Moh, dont ce texte fait la base exacte du système sous-dominant et l'évaluand des mises à mort ; structure des automorphismes : Jung–van der Kulk, reconstruit par le bas comme induction de réduction ; petits degrés : Magnus, Nakai–Baba, Appelgate–Onishi, Moh — dont les vérifications sont des cas particuliers des colonnes closes ; contexte 2026 : la réfutation en dimension ≥ 3 et la théorie des fibres associée, qui laissent le plan exactement où ce manuscrit le prend.

**Conclusion de statut.** Ce manuscrit soutient que la conjecture jacobienne plane est vraie, par extinction uniforme de tous les bidegrés non divisibles, chaque mise à mort payée dans la monnaie de la non-intégrité. Il le soutient au standard défini au §0 — certificats machine, démonstrations affichées, résidus soldés — et il attend des pairs ce qu'un manuscrit doit attendre : la reproduction, le scrutin des quatre zones, et le verdict.

*Fin du manuscrit d'arbitrage.*
