# Consignation générale — L'enquête JC₂
### Journal de synthèse : lois, théorèmes, statuts, restes
*Établie en clôture de la campagne des cascades, des tours et du courant. Statuts affichés à chaque article : **[certifié]** = identité vérifiée machine dans la session ; **[démontré]** = démonstration affichée intégralement, vérifiable à l'œil ; **[gabarit]** = mécanisme démontré, exécution en série restante ; **[conjecture]** = pari daté, discriminants indiqués.*

---

## I. L'objet et la réduction

Le contexte est celui d'août 2026 : la conjecture jacobienne est réfutée en dimension ≥ 3 (Alpöge, juillet 2026 ; famille de Gallagher ; mécanisme de balayage tangentiel de Speyer ; théorie des fibres de Gao), par évasion à l'infini — revêtements étales non propres. **JC₂, le cas plan, reste ouverte**, et c'est elle que l'enquête a instruite.

**Théorème de réduction** [démontré ; instances certifiées]. Le coefficient dominant du jacobien vaut D·f_d′g_D − d·f_d·g_D′, d'où f_d^D ∝ g_D^d. Si d | D, la racine existe dans ℂ[x], la lettre non linéaire g ← g − Bf^{D/d} fait chuter le bidegré, et l'induction euclidienne descend jusqu'à la colonne (≤1, n), fermée pour tout n par la récursion R_k′ = (k+1)f₀′R_{k+1}. Donc :

> **JC₂ ⟺ aucun couple de Keller plan n'a de x₂-bidegré non divisible.**

Toute la conjecture plane est un énoncé de vacuité — Jung–van der Kulk retourné en programme d'extinction. Les bidegrés non divisibles se partagent en **colonnes copremières** (gcd(d, D) = 1) et **tours** (1 < gcd < min).

---

## II. Les colonnes copremières — le moulin

**Base des racines approchées** [démontré ; certifié à coefficients-fonctions]. En coordonnées de courbe (F déprimée, coefficient de tête constant), G résout les équations sous-dominantes de Keller si et seulement si G = Σ λ_m·[F^{m/d}]_pol, combinaison à coefficients *constants* des troncations d'Abhyankar–Moh. Les constantes d'intégration de toutes les cascades sont les coordonnées dans cette base. Le défaut {F, T_m} est de degré ≤ d−2, car {F, F^{m/d}} = 0 et la queue de Puiseux est de degré ≤ −1.

**Théorème des courants** [démontré par le calcul des résidus ; certifié]. Chaque composante résiduelle se décompose en partie exacte explicite plus le courant C_i^m = −(i+1)Σ t_{m,i+1−l}P_l′, de support i ≤ d−4, exact si et seulement si la 1-forme de queue est fermée. Corollaires : conservativité totale ⟺ d ≤ 3 ; paire conservative universelle (i = d−2, d−3) pour tout d. *Pari de primalité réfuté et consigné* : d = 5 premier porte des courants ; la frontière est combinatoire (le support), pas arithmétique.

**Théorème des d−1 lignes** [démontré ; certifié sur (4,5) et (5,6)]. Les couplages de courant sont triangulaires : ils portent sur des queues gouvernées par les équations supérieures, qui sont des *constantes*. Sur les niveaux, tout s'intègre : le système de Keller complet d'une colonne copremière équivaut à t̃₋₁ = κ₁, t̃₋₂ = κ₂, puis dA·t̃₋ᵣ + Σ jκ_jP_{d−r+j} = κ_r, la dernière portant le flot c∫dx/h. Pour d = 3, deux lignes : *le premier coefficient de queue de Puiseux du compagnon est constant, le second s'écoule linéairement* — l'hyperbole historique de (3,4) était t₄,₋₁ = 4PU/9A^{2/3}.

**Rigidité d'Euler** [démontré, uniforme]. Les avatars polynomiaux sans division (𝒫₀ = 3Af₁h³ − f₂², 𝒰₀ = 27A²f₀h⁶ − 9Af₁f₂h³ + 2f₂³ pour d = 3) mettent le transport sous la forme h𝒩′ − wh′𝒩 = c·h^w, dont l'analyse locale-globale force : toute racine de multiplicité ≥ 2, valuation (w−1)m+1, au plus une racine — **h et l'avatar sont des monômes**.

**Théorème du cône** [démontré]. La récurrence des moments (a + ds + d)M_{a+d−1} + Σp_l(a + l(s+1))M_{a+l−1} = 0, obtenue par intégration par parties, a sa mémoire morte en a = 0 : l'annulation commune des d−1 premières queues sur le cône épointé propage à toute la queue, force φ^s polynomial, puis par factorialité φ = puissance d-ième — impossible en copremier (forme déprimée, terme constant). Conséquence : **vacuité du lieu polynomial de toutes les colonnes** (sommets de Newton non résonants à binômes non nuls hors résonance ; le cône en résonance). La famille de résultants R₁(s) = Res(θ₁, θ₂), calculée (−2⁷/3⁸, −5⁵/3¹³, 2⁴7⁷11³/3³¹, …), est non nulle *sans* forme close : la récurrence a payé dans une autre monnaie.

**Le lieu rationnel** [démontré]. Théorème A : pas de croissance à l'infini (les deux queues bornées forceraient un zéro commun sur le cône) ; la trajectoire est polynomiale en 1/x ; la balance exacte du pôle e′(D+2) = μ−1 avec atterrissage sur {θ₁ = 0} hors {θ₂ = 0}.

**Formule du compagnon universel** [démontré]. Dans tout canal de pôle, la courbe compagne limite est Ĝ = B·[φ^{D/d}]_pol — *la racine approchée d'Abhyankar–Moh de la courbe de tête, à laquelle le moulin assigne un poste neuf : être évaluée au point d'atterrissage.* Le coefficient de mise à mort est K = [φ^{D/d}]_pol(1) ; ses zéros (les cartes des dangers, K₍₃,₄₎ = (2/9)p² − 1/3, zéros ±√(3/2)) sont couverts par les niveaux.

**La cascade R₂** [démontré, tout s ∉ ℤ]. Sur la ligne d'atterrissage, φ̂ = (1−w)ψ, et la génératrice des sommes partielles Ψ₋₁ = (1−w)^{s−1}ψ^s obéit à une récurrence dont la mémoire meurt en j = m + d − 2. Ses graines sont exactement (K, K+θ₁, …, K+θ₁+⋯+θ_{d−2}) : **les quantités contrôlées par les d−1 lignes sont les graines de la cascade qui interdit leur annulation commune.** L'annulation commune rend φ̂^s polynomial ; l'UFD et le terme constant unitaire concluent. Corollaire : les canaux dominants du lieu rationnel sont vides, toutes colonnes.

**Les bords** [démontré pour d ≤ 4 ; gabarit au-delà]. Directions de bord : gels de congruence modulo d (annulations sélectives des queues par classes), factorisation UFD-monomiale (les diviseurs d'un monôme sont des monômes ; deux monômes ne diffèrent jamais d'une constante non nulle), et mises à mort par les binômes tronqués à argument D/d — demi-entiers pour d = 2 (−1/2, 3/8, −5/16, 35/128, …), tiers pour d = 3, quarts pour d = 4 — jamais nuls puisque chaque facteur D/d − i est non nul. Les faces du polytope de poids se réduisent aux cônes de degré inférieur (la face biquadratique de d = 4 est le cône d = 2 à l'exposant D/2).

**Unification** [démontré]. Les deux cascades — moments (cône) et sommes partielles (atterrissage) — sont les dégénérescences indicielles de la *même* EDO hypergéométrique à ses deux points singuliers, w = ∞ et w = 1. **La non-intégrité de s place la résonance exactement là où elle tue.** La frappe arrière du coin (ci-dessous, mémoire morte en n = 4) a montré que la résonance opère dans les deux sens.

**Acquis fermés** : min ≤ 2 intégralement ; min ≤ 3 intégralement ; min = 4 copremier intégralement (D impair, double non-intégrité D/4 ∉ ℤ et D/2 ∉ ℤ). d ≥ 5 copremier : [gabarit] — moteurs démontrés (base, lignes, cône, cascade, faces, gels), exécution en série.

---

## III. Les tours — pgcd mixtes

**La tête et la dichotomie** [démontré]. Pour gcd(d, D) = e, la tête est f_d = Ah^{d/e}, g_D = Bh^{D/e} ; la coordonnée de courbe exige h^{1/?}, d'où la dichotomie : *h puissance parfaite* (le moulin tourne sur la base, ses endgames UFD atterrissent sur le lieu dégénéré) contre *h non-puissance* (le revêtement galoisien et ses caractères).

**La loi des caractères** [démontré ; certifié sur (4,6) et (6,9)]. Sur la branche non-puissance, les préfacteurs h^{m/e} sélectionnent la base m ≡ 0 (mod e) et exécutent les constantes des étages non alignés. Parmi les d−1 lignes, **seuls les créneaux r ≡ 0 (mod e) survivent comme niveaux ; les autres sont des identités**, éventuellement torsadées par les niveaux ; et **le transport est une EDO rationnelle à résonance indicielle exactement en m = e** — (4,6) : m = 2 ; (6,9) : m = 3.

**La descente exacte** [certifié — le fait structurel central]. Compléter la puissance (U = Q²/4A + Ũ, et ses analogues) rend les queues **finies en formes closes** : pour (4,6), t₆,₋₁ = (3/4A²)PŨ (l'hyperbole), t₆,₋₂ = (3/8A²)(Ũ² − QP²/2A) (la cuspide), t₆,₋₃ à deux termes ; T₂ = √A·ψ *exactement*. **Le lieu dégénéré d'un étage est, à l'ordre deux exactement, le système de Keller de l'étage inférieur** — l'échelle auto-similaire, verticale. Deux parités montent la garde : la galoisienne (η ↦ −η : P divise les queues impaires ; les κ non invariants meurent) et la parité τ (P ≡ 0 rend F paire, annule les queues impaires, et le transport donne 0 = c).

**(4,6) — le premier bidegré mixte, intégral** [démontré ; chaque maillon certifié]. Branche non-carrée : l'étau (t̃₋₁ ≡ 0 identité, niveau, transport résonant), l'épinglage Ũ = γ̂, (QP²)′ = 0, le transport pur en (P³)′, puis l'identité maîtresse h(h′R − 2hR′) = C₁R³, tuée par **μ = r + ½** ou **m = ½** — des demi-entiers exigés de polynômes : la racine absente présente sa facture en moitiés. Branche carrée : secteur pair clos (le pôle P² de la T₆ finie, coefficient 3/8√A ; les branches profondes par −1/8 ; le nivelé par l'identité à cinq monômes après l'effondrement −2κ₁ + κ₁ = −κ₁) ; secteur impair clos par les neuf formes closes et les trois gels de sommets (clash Ū = −Q̄²/8A contre Ū² = 0 ; flots γ₃Q̄³/16A², 3γ₁Q̄²/8A).

**(6,9) et la loi maîtresse** [démontré ; certifié]. Base ℤ/3 à quatre survivants et six constantes exécutées ; trois identités, un niveau, un transport à courant. La norme galoisienne (cuber tue le revêtement cubique) donne la **loi maîtresse des tours** :

> **h · (𝒩′)^e = e^e c^e · 𝒩^{e−1}**, 𝒩 la e-ième norme de la primitive du transport

— dont l'arithmétique des diviseurs livre gratuitement la monomialité de h (z + r = 1), l'exclusion de m = e, et les ordres épinglés.

**Le courant — trajectoire complète et mise à mort** [démontré au rang principal ; certifié]. Né dérivée variationnelle non nulle, typé courbure de la connexion de queue, réactivé par les niveaux tordus (le niveau non constant t̃₋₃ = κ₃/h rallume le couplage que les constantes éteignaient), identifié **classe de cisaillement [f₅] ∈ ℂ[x]/(h²)** (la substitution t → t − f₅/6Ah² est polynomiale ssi h² | f₅), acculé par l'arithmétique du triplet (toutes les configurations multi-racines et de type (a) mortes par parité — la puissance impaire 2m+1, l'ordre impair du critique — le −1 inextirpable de h′ contre le pair de f₅²) dans le **coin monomial** h = Hx^m, f₅ = F₅x^m, zéro extérieur z₁ = (3−m)κ₃F₅²/4AH²c — recoupé à l'identique par deux routes indépendantes — puis frappé au rang principal : la **cascade arrière** (mémoire morte en n = 4, résolution exacte {c₁₀ = c₁₁ = 0} ⟹ σ₄ = σ₅²/4 unique) force la tranche principale sur le lieu des carrés, annule toutes les queues principales, et remet le reliquat à l'échelle graduée des déviations — chaque barreau étant la machinerie certifiée de la descente. *Chaque refuge successif du courant fut le lieu dégénéré du refuge précédent.*

**Restes des tours** : l'échelle du coin [gabarit] ; les manivelles des branches pures de (6,9) [gabarit] ; les tours itérées (pgcd à plusieurs facteurs premiers) = le patron composé avec lui-même [gabarit calibré sur (4,6) et (6,9)].

---

## IV. Le portrait du résidu

Toutes les mises à mort de l'enquête se paient dans une seule monnaie : **la non-intégrité**. D/d ∉ ℤ pour les colonnes (binômes tronqués demi-, tiers-, quart-entiers ; résultants ; résonances de troncature) ; les caractères mod e pour les tours (identités contre niveaux) ; les demi-entiers μ = r+½, m = ½ des identités maîtresses ; les parités du courant. Le résidu de la conjecture jacobienne plane, poursuivi à travers hessiens, cartes d'écart, cascades, racines approchées, queues de Puiseux, résultants, courants et coins, n'a jamais été qu'une seule chose : **un dénominateur qui refuse de disparaître** — et chaque théorème du programme est une manière de le lui faire payer.

L'échelle auto-similaire est le motif architectural : horizontale (le mur de la strate (n, n+1) est la courbe plane (n−1, n) — Θ parabole pour (2,3), Ξ cubique cuspidale pour (3,4)), verticale (chaque étage de tour meurt sur le plancher inférieur via la descente exacte), et intérieure (le courant descendant ses propres refuges). Les parentés classiques sont consignées et assumées : Magnus, Nakai–Baba, Appelgate–Onishi pour les petits pgcd en degré total ; **Abhyankar–Moh**, dont les racines approchées se sont révélées la base exacte du système sous-dominant et l'évaluand des mises à mort ; Jung–van der Kulk, reconstruit par le bas comme induction que la cascade consomme.

**Conjectures ornementales, en attente** : formes closes de R₁(s) et R₂(s) (quotients de Γ, route nommée : Picard–Fuchs des moments au discriminant 4p³ + 27, Mellin–Barnes) ; leur non-annulation, seule nécessaire, est démontrée sans elles. **Trappes de réfutation** : chaque vacuité affichée serait réfutée par un couple explicite du bidegré correspondant ; les gabarits en série seraient invalidés par un défaut de leurs moteurs sur une instance — les moteurs étant certifiés, la trappe est sur les exécutions, et elle reste ouverte comme la Loi l'exige.

---

## V. État des lieux et file d'exécution

**Clos, de bout en bout** : la réduction ; min ≤ 2 ; min ≤ 3 ; min = 4 copremier ; (4,6) intégral. **Structuré à moteurs démontrés, exécution en série** : d ≥ 5 copremiers (le moulin) ; (6,9) branches pures et échelle du coin ; tours itérées (la descente composée). **La file** : (i) l'échelle du coin de (6,9) ; (ii) les manivelles pures de (6,9) ; (iii) d = 5, 7, … copremiers au gabarit ; (iv) les tours composées ; (v) l'uniformisation d'arbitrage — la mise en lemmes numérotés des arbres max-plus affichés, travail de prose et non de mathématique. Tous les certificats machine de la session sont reproductibles ; aucune promotion de statut n'a eu lieu hors certificat, et les deux corrections de parcours (le pari de primalité, le périmètre min ≤ 4) sont au registre avec leurs remplacements.

*Fin de consignation. Le résidu a des adresses, toutes écrites ; la preuve au port a son plan de chargement, chaque caisse étiquetée d'un certificat ; et la trappe, ouverte, n'attend qu'un contre-exemple qui devra désormais franchir chacune de ces lignes pour exister.*
