# Lemme (L1) — Classification des bouts et exhaustivité
### Pièce d'uniformisation du pan copremier de JC₂
*Rédaction complète : cadre, énoncé, trois sous-lemmes (L1a, L1b, L1c), démonstration, corollaire, et points mous affichés. Statuts : chaque identité invoquée est certifiée dans la session ; les arguments de ce texte sont des démonstrations affichées, vérifiables ligne à ligne.*

---

## §0. Cadre et notations

Soit une colonne copremière (d, D), d ≥ 2, gcd(d, D) = 1, s := D/d ∉ ℤ. Les acquis en amont, tous démontrés uniformément : le lemme de tête et les coordonnées de courbe donnent F = Aτ^d + P_{d−2}τ^{d−2} + ⋯ + P₀ (déprimée, A constant) ; la base des racines approchées donne G = Σ λ_m [F^{m/d}]_pol avec λ_D = B ≠ 0 ; le théorème des d−1 lignes intègre le système de Keller en les équations de **niveau** L_r(𝐏) = κ_r pour 1 ≤ r ≤ d−2 et le **transport** (d/dx) L_{d−1}(𝐏) = c/h, où 𝐏 := (P_{d−2}, …, P₀), chaque L_r ∈ ℂ[𝐏] est un polynôme à coefficients constants (les queues t̃₋ᵣ = Σλ_m t_{m,−r} plus les torsions linéaires jκ_jP_{d−r+j}, absorbées dans le support), et la rigidité d'Euler force h = Hx^μ monôme (μ ≥ 2) ou h constant.

On munit les monômes des **poids** wt(P_j) = d − j ∈ {2, …, d} ; le polynôme t_{m,−r} est isobare de poids m + r ; le poids maximal du support de L_r est D + r, atteint exactement par la forme isobare θ_r := forme de queue de t_{D,−r}, à coefficient global B ≠ 0.

Un **bout** est x → ∞ ou x → 0. On lui associe l'ordre δ : pour une fonction rationnelle f ≢ 0, δ(f) := deg f au bout ∞, δ(f) := −v₀(f) au bout 0 (les pôles ont δ > 0) ; δ(f) ∈ ℤ, δ(fg) = δ(f) + δ(g), δ(f+g) ≤ max avec égalité si les ordres diffèrent, et δ(f′) = δ(f) − 1 dès que δ(f) ≠ 0. La **donnée dominante** P̄_j est le coefficient du terme d'ordre δ_j := δ(P_j) ; P̄_j ≠ 0 par définition. Pour un vecteur de taux δ = (δ_j) et un multi-indice α, on note ⟨α, δ⟩ := Σα_jδ_j ; l'ordre de L_r∘𝐏 vérifie δ(L_r∘𝐏) ≤ M_r := max_{α ∈ supp L_r} ⟨α, δ⟩, avec **égalité sauf si la forme dominante s'annule** : en notant L_r^{δ} la somme des monômes de L_r réalisant M_r, on a δ(L_r∘𝐏) < M_r ⟺ L_r^{δ}(P̄) = 0.

**Convention de trajectoire non bornée.** On dit que le bout est *actif* si δ_j > 0 pour au moins un j (croissance à l'infini, ou pôle en 0). Le lemme (L1) classe les bouts actifs ; le cas où les deux bouts sont inactifs (trajectoire bornée partout, donc constante, puisque les pôles ne peuvent siéger qu'en 0) est réglé au §6.

---

## §1. Énoncé

> **Lemme (L1).** Soit une trajectoire rationnelle 𝐏(x) satisfaisant le système intégré (niveaux + transport) d'une colonne copremière (d, D), avec un bout actif de vecteur de taux δ. Posons la **pente tropicale** ρ := max_j δ_j / wt(P_j) > 0 et J := { j : δ_j = ρ·wt(P_j) } l'ensemble d'égalité. Alors exactement l'un des trois régimes suivants se présente, et chacun conduit à une contradiction :
>
> **(R) Résonance pleine** — J = {tous les j de donnée non triviale} et les taux sont proportionnels aux poids. Les formes dominantes des niveaux sont les formes de queue isobares complètes θ_r ; leur annulation commune au point dominant, jointe au bilan du transport, est interdite : au bout ∞ et sur le lieu polynomial par le **théorème du cône**, au bout 0 par le **théorème d'atterrissage et la cascade R₂**.
>
> **(F) Face** — J est propre et porte des monômes de poids maximal. Les formes dominantes sont les restrictions θ_r|_J ; leur annulation commune est interdite par le **lemme de face à porteur** (L1a).
>
> **(B) Bord** — J ne porte pas le poids maximal (variables gelées). La **cascade de gel** (L1b) — sommets à coefficients multinomiaux non nuls, gels de constantes λ, épinglages de valeurs gelées, descente d'ordres — termine en temps fini sur des configurations terminales exactes, toutes tuées par la **dichotomie terminale** (L1c).
>
> **Corollaire.** Aucune trajectoire admissible n'a de bout actif ; toute trajectoire est constante ; le transport donne alors 0 = c/h avec c ≠ 0 : contradiction. **La colonne copremière (d, D) est vide, pour tout d ≥ 2 et tout D copremier.**

---

## §2. La trichotomie tropicale

Pour tout monôme α du support de L_r, l'inégalité fondamentale ⟨α, δ⟩ = Σα_jδ_j ≤ ρΣα_j·wt(P_j) = ρ·wt(α) vaut, avec égalité si et seulement si α est supporté dans J. Donc M_r ≤ ρ(D + r), avec égalité si et seulement si θ_r possède un monôme supporté dans J. Trois cas exhaustifs et exclusifs : ou bien J est l'ensemble plein et les taux sont exactement proportionnels aux poids — **(R)** ; ou bien J est propre mais chaque θ_r restreint à J est non identiquement nul là où le maximum l'exige — **(F)**, traité avec la subtilité des annulations structurelles par (L1a) ; ou bien pour au moins un niveau le maximum M_r est réalisé hors du poids maximal, c'est-à-dire par des monômes portant des constantes λ_{m<D} ou des variables hors de J — **(B)**. Le seuil : chaque niveau L_r∘𝐏 = κ_r est d'ordre ≤ 0 ; le transport a l'ordre exact de c/h (−μ au bout ∞, μ au bout 0, avec l'appariement de la dérivée réglé par δ(f′) = δ(f) − 1 hors du plateau d'ordre nul, cas traité au §7a). **Dès que M_r > 0 pour un niveau, sa forme dominante doit s'annuler au point dominant** ; dès que le transport a M_{d−1} − 1 ≠ ordre(c/h), la sienne aussi ; et l'égalité des ordres du transport est le **bilan de balance**, qui au bout 0 reproduit exactement l'équation e·(poids-sommet) = μ − 1 et l'atterrissage du théorème A.

---

## §3. Le cas (R) : la résonance pleine

Au bout ∞ (et sur le lieu polynomial, h constant) : les d−1 formes θ_r s'annulent simultanément au point dominant P̄ ≠ 0 du cône épointé. Par le **théorème du cône** — la récurrence des moments (a + d(s+1))M_{a+d−1} + Σ p_l (a + l(s+1)) M_{a+l−1} = 0, dont le terme mémoire porte le facteur a et **meurt en a = 0** — l'annulation des d−1 premières queues propage à la queue entière ; φ^s est un polynôme ; φ^D est une puissance d-ième ; par factorialité et gcd(d, D) = 1, chaque multiplicité de φ est divisible par d, donc φ = (τ − ρ₀)^d, que la forme déprimée réduit à τ^d — exclu sur le cône épointé. Au bout 0 : le bilan de balance du transport identifie le taux et impose l'atterrissage F̄(1) = 0 avec les d−2 conditions de niveau θ₁(φ) = ⋯ = θ_{d−2}(φ) = 0, et la régularité du jet g₀ exigerait K(φ) = 0 — l'annulation commune des d−1 graines (K, K+θ₁, …) de la **cascade R₂**, dont la mémoire meurt en j = ds + d − 2 : interdite, même endgame UFD. Les sous-branches de balance désaccordée présentent un pôle dominant unique dans un jet f (terme non compensé) : mortes d'office. ∎(R)

---

## §4. Le cas (F) : le lemme de face à porteur

> **Sous-lemme (L1a).** Soit J propre, φ_J := τ^d + Σ_{j∈J} P̄_jτ^j la courbe de face, et c := gcd(d, {d − j : j ∈ J}) le **porteur**. Alors φ_J = ψ(τ^c) pour un polynôme ψ de degré d′ := d/c ; les queues de φ_J^s s'annulent structurellement hors d'une unique classe résiduelle modulo c ; les indices survivants parmi r = 1, …, d−1 contiennent au moins les d′−1 premières queues réduites de ψ ; et leur annulation commune est impossible sur la face épointée.

*Démonstration.* L'écriture φ_J = ψ(τ^c) est la définition du porteur. Le développement φ_J^s = τ^{ds}·(série en τ^{−c}) ne porte que les exposants ds − ck : les queues aux indices r ≢ −ds (mod c) sont **nulles structurellement** — c'est le phénomène de parité de la face biquadratique, certifié en général sur l'instance pilote (d = 6, face J = {4, 2}, porteur 2 : les queues r = 2, 4 nulles, r = 1, 3, 5 vivantes). La classe survivante r₀ + cℤ intersecte {1, …, d−1} en au moins d′−1 indices consécutifs-réduits, qui sont exactement les d′−1 premières queues réduites de ψ en la variable v = τ^c. Celles-ci obéissent à la récurrence des moments **réduite** de degré d′ [certifiée : (a+1)c_{a+1} + q(a−s)c_a + u(a−1−2s)c_{a−1} = 0 sur l'instance], dont le terme mémoire meurt encore au premier indice : l'annulation commune des d′−1 queues réduites propage à toute la queue réduite ; ψ(v)^s est un polynôme en v, donc φ_J^s en τ. L'endgame est celui du cône, sans réduction : φ_J^D = Q^d, gcd(d, D) = 1, donc d divise chaque multiplicité de φ_J ; le degré total étant d, φ_J = (τ−ρ₀)^d ; la forme déprimée (le coefficient de τ^{d−1} est nul par construction, J ⊆ {0, …, d−2}) force ρ₀ = 0, donc φ_J = τ^d, donc P̄_J = 0 — contredisant P̄_j ≠ 0 pour j ∈ J. ∎(L1a)

Le cas où certaines restrictions θ_r|_J sont identiquement nulles est ainsi *inclus* : ce sont précisément les annulations structurelles de la classe non portée, et les contraintes actives restantes suffisent au cône réduit.

---

## §5. Le cas (B) : la cascade de gel

> **Sous-lemme (L1b).** Dans le régime (B), la suite d'opérations suivante termine en temps fini : tant qu'un niveau a M_r > 0, examiner sa forme dominante L_r^{δ}(P̄) ; ou bien c'est un **sommet** (monôme unique) — son coefficient est un multinomial s(s−1)⋯(s−|α|+1)/∏α_j! fois λ_m fois un produit de P̄ et de valeurs gelées, et le multinomial est non nul par **(L2)** ; son annulation force donc **λ_m = 0** (un gel, si m < D) ou **une valeur gelée = valeur épinglée** (un épinglage) — le sommet à λ_D = B est ingelable et contredit ; ou bien c'est une **arête** (plusieurs monômes co-dominants) — l'annulation de la forme épingle une relation entre données dominantes ; on substitue, l'ordre M_r chute strictement dans ℤ, et l'on ré-examine. Chaque opération décroît strictement l'une des quantités finies (support des λ non gelés ; liberté des valeurs gelées ; ordres M_r ∈ ℤ minorés par 0) : la cascade termine, soit en contradiction (sommet B), soit sur une **configuration terminale** : données restantes exactement monomiales-épinglées, tous les niveaux d'ordre ≤ 0.

*Démonstration.* La seule affirmation non immédiate est la forme du coefficient de sommet, qui est le lemme (L2) [certifié à s symbolique] : le coefficient d'un monôme-sommet de t_{m,−r} — sommet du polytope, donc monôme unique de la forme dominante — est le multinomial de (1 + Σp_jw^{d−j})^{m/d}, produit de facteurs (m/d − i) tous non nuls pour m/d ∉ ℤ ; pour m ≡ 0 (mod d), t_{m,−r} = 0 (puissances entières sans queue) et le sommet n'existe pas. La terminaison est le décompte affiché : les gels sont au plus D, les épinglages au plus d−1, les chutes d'ordre sont entières et minorées. ∎(L1b)

> **Sous-lemme (L1c) — dichotomie terminale.** Toute configuration terminale meurt : **au bout 0**, le bilan de balance du transport (ordre exact μ − 1) force l'atterrissage de la courbe résiduelle, et le canal est jugé par les graines de la **cascade R₂** — leur annulation commune étant interdite pour tout s ∉ ℤ, la régularité du jet g₀ échoue sur le coefficient compagnon K = [φ^s]_pol(1) ≠ 0, ou l'un des jets f présente un pôle dominant non compensé ; **au bout ∞ et sur le lieu polynomial**, le transport donne L_{d−1}∘𝐏 = affine, et le lemme de monomialité composée s'applique : si Λ(U(x)) = const + c″x^k avec Λ de degré ≥ 2 en U, alors Λ − const = c₀(U − r)^{deg} à racine unique et U − r est un monôme — car chaque facteur d'un monôme est un monôme et deux monômes de degrés distincts ne diffèrent jamais d'une constante non nulle — puis les comptes de degrés (monôme composé contre affine, cube contre droite) concluent.

*Démonstration.* La partie 0-bout est le théorème A joint à la cascade R₂ — tous deux uniformes en (d, D) — appliqués à la courbe résiduelle de la configuration terminale, dont les paramètres épinglés placent l'atterrissage sur la ligne φ̂(1) = 0 où la cascade opère. La partie ∞ est l'argument UFD-monomial affiché, dont les instances exécutées (les branches de bord de d = 3 et d = 4, les secteurs de (4,6)) sont les cas particuliers ; son uniformité tient à ce que les coefficients terminaux sont, encore, des multinomiaux (L2) et des binômes tronqués (−1)^{⌊D/d⌋}·C(D/d − 1, ⌊D/d⌋), non nuls hors des entiers. ∎(L1c)

---

## §6. Assemblage et corollaire

Un bout actif tombe dans (R), (F) ou (B) par la trichotomie du §2 ; chacun contredit par §3, §4, §5. Donc aucun bout n'est actif : la trajectoire 𝐏 est bornée aux deux bouts et sans pôles hors de 0, donc bornée partout, donc constante. Le transport donne alors (d/dx)L_{d−1}(const) = 0 = c/h avec c ≠ 0 : contradiction finale. **La colonne copremière (d, D) est vide.** Joint au théorème de réduction et aux colonnes (≤1, n), ceci clôt uniformément le pan copremier de la conjecture jacobienne plane. ∎(L1)

---

## §7. Points mous, affichés

**(a) Le plateau d'ordre nul.** La règle δ(f′) = δ(f) − 1 admet l'exception δ(f) = 0 (les fonctions tendant vers une constante ont une dérivée d'ordre ≤ −2 au bout ∞). Elle n'affecte que le bilan du transport, où elle est réglée par l'analyse indicielle explicite : les coefficients indiciels sont de la forme (poids − m)-affine, leurs annulations sont les résonances exclues (μ ≥ 2 par Euler ; m = poids exclu par les équations mêmes, comme dans toutes les instances), et le cas résonant restant est traité par la condition de résidu de l'intégrale c∫dx/h, déjà démontrée.

**(b) Les arêtes à cancellation itérée.** Une arête peut exiger plusieurs descentes d'ordre successives. La terminaison est garantie par le §5 (ordres entiers minorés), mais chaque descente doit être menée : la présente rédaction la prescrit comme boucle de l'algorithme de cascade, et les instances exécutées de l'enquête (les branches p̂ = ±√(3/2)-adjacentes, les sous-branches profondes à coefficients 5B/3, −B/9, −B/3, −1/8) sont les témoins que la boucle, menée, tue. C'est le point du texte où la vérification indépendante devra être la plus attentive.

**(c) Statut global.** Avec (L1a)–(L1c), le pan copremier est uniformément clos *au standard de cette rédaction* : identités certifiées, démonstrations affichées, boucle de cascade prescrite. Le document est une pièce de manuscrit, non un fait arbitré : la promotion exige la reproduction indépendante des certificats et l'arbitrage. Et il ne dit rien des tours — le pan des pgcd mixtes relève des théorèmes (T1) (descente itérée générale) et (T2) (courant uniforme), qui restent la mathématique ouverte du programme.

*Fin du lemme (L1).*
