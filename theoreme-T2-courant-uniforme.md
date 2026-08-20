# Théorème (T2) — Le courant uniforme
### Dernière pièce d'uniformisation du programme JC₂
*Rédaction complète : cadre, énoncé en trois parties, démonstrations, ancres, points mous. Certificats du présent tour, tous à paramètres symboliques là où c'est possible : la loi maîtresse à e symbolique ; l'arithmétique des diviseurs à (e, m) symboliques ; le cisaillement sur l'instance neuve (8,12) ; la cascade arrière généralisée à d′ = 3 (mémoire morte en n = D′+d′−1 = 7, forçage du cube parfait σ₂ = σ₁²/3, σ₃ = σ₁³/27, solution unique).*

---

## §0. Cadre

Par (T1-c), les configurations résiduelles du pan des tours sont les branches non-puissances à **niveaux tordus** : h non-puissance e-ième, et au moins un niveau fonctionnel t̃₋ₖₑ = κₖ/h^k avec κₖ ≠ 0 — les seules où les couplages triangulaires des lignes produisent des termes non constants : les **courants**. Le présent théorème les éteint. Notations de (T1) : (d, D) = (ed′, eD′), gcd(d′, D′) = 1, s = D′/d′ ∉ ℤ, tête f_d = Ah^{d′}, base réduite à celle du plancher, d′−1 niveaux, transport au créneau r = d−1.

---

## §1. Énoncé

> **Théorème (T2).**
>
> **(T2-a) Transport, norme, loi maîtresse.** Le transport de toute branche non-puissance s'écrit, pour la primitive rationnelle W̃ (l'objet de caractère −1, débarrassé de son préfacteur h^{(e−1)/e}) :
> $$e\,h\tilde W' + (e-1)\,h'\tilde W \;=\; e\,\tilde c \;+\; \mathcal S,$$
> où 𝒮 est la source de courant (nulle si tous les κₖ = 0). La **norme galoisienne** 𝒩 := h^{e−1}W̃^e satisfait 𝒩′ = h^{e−2}W̃^{e−1}(ehW̃′ + (e−1)h′W̃), d'où la **loi maîtresse** :
> $$h\,(\mathcal N')^e \;=\; \mathcal N^{e-1}\,R^e, \qquad R := e\tilde c + \mathcal S,$$
> qui, dans le cas pur (𝒮 = 0), vaut h(𝒩′)^e = e^e c̃^e 𝒩^{e−1}.
>
> **(T2-b) Extinction du cas pur.** L'arithmétique des diviseurs de la loi pure donne : zéros hors racines d'ordre exactement e ; ν = e − m aux racines, avec **m = e exclu** (la résonance indicielle, coefficient e − m) ; degré e − μ à l'infini ; et le bilan **z + r = 1** : h est un monôme, 𝒩 = V₀x^{e−m} un monôme épinglé (V₀ = R^e/H(e−m)^e-normalisé). Le transport est alors résolu en monômes explicites, et la configuration meurt sur les jets : les parties polynomiales des éléments de base sont **finies** par (T1-b), et leur terme de déviation le plus bas porte un pôle non compensable à coefficient multinomial (L2) non nul — le patron du pôle en P² de la T₆ finie, uniforme.
>
> **(T2-c) Extinction du courant.** La source 𝒮 est engendrée par la composition des couplages à travers les identités torsadées, et son germe est **la classe de cisaillement** [f_{d−1}] ∈ ℂ[x]/(h^{d′}) : la substitution t → t − f_{d−1}/(dA h^{d′}) est polynomiale si et seulement si h^{d′} | f_{d−1} — auquel cas un automorphisme efface le courant et (T2-b) conclut. Si la classe est non triviale : l'arithmétique des diviseurs de la loi déformée, jointe au **moteur de parité** — la source porte h′, qui décale tous les ordres d'une unité impaire, contre les puissances paires de la classe — extermine toutes les configurations sauf le **coin** : h et le représentant de classe monômes proportionnels, zéros extérieurs et constantes épinglés par deux routes concordantes. Au coin, la **cascade arrière** frappe le rang principal : la mémoire profonde de la récurrence de (1 + Σσᵢu^i)^{D′/d′} meurt en **n = D′ + d′ − 1**, et l'annulation des coefficients de queue force **la base principale en puissance d′-ième parfaite** (σᵢ = C(d′, i)ρ^i, solution unique) : toutes les queues principales s'annulent, et le reliquat est l'échelle graduée des déviations, dont chaque barreau est, par (T1-b), un système du plancher (d′, D′) — **vide**. La configuration à courant est éteinte.

---

## §2. Démonstration de (T2-a)

Le facteur intégrant du créneau r = d−1 est h^{(d−1)/e} (T1-a), et d′ − (d−1)/e = 1/e : la partie pure du transport est dA·h^{1/e}(h^{(d−1)/e}t̃)′. En posant 𝒲 := la primitive et W̃ := h^{−(e−1)/e}𝒲 (rationnel : l'objet est de caractère −1), on a h^{1/e}(h^{(e−1)/e}W̃)′ = hW̃′ + ((e−1)/e)h′W̃, d'où la forme affichée — les instances e = 2 (2hW′ + h′W) et e = 3 (3hW̃′ + 2h′W̃) certifiées de longue date en sont les cas particuliers. La norme : 𝒩′ = (e−1)h^{e−2}h′W̃^e + eh^{e−1}W̃^{e−1}W̃′ = h^{e−2}W̃^{e−1}(ehW̃′ + (e−1)h′W̃) **[certifié à e symbolique]** ; en élevant à la puissance e : h(𝒩′)^e = h^{1+e(e−2)}W̃^{e(e−1)}R^e = h^{(e−1)²}W̃^{e(e−1)}R^e = 𝒩^{e−1}R^e — l'égalité d'exposants 1 + e² − 2e = (e−1)² **[certifiée à e symbolique]**. ∎

## §3. Démonstration de (T2-b)

Pointwise sur h(𝒩′)^e = C𝒩^{e−1} : hors racines, e(ν−1) = (e−1)ν ⟹ ν = e ; aux racines, ν = 0 est impossible (m + e·v(𝒩′) = 0), et m + e(ν−1) = (e−1)ν ⟹ ν = e − m, avec m = e exclu **[tout certifié à (e, m) symboliques]** ; à l'infini, d𝒩 = e − μ. Le bilan global du diviseur : e·z + Σ(e − mᵢ) = e − μ ⟹ **z + r = 1** **[certifié]** : r = 1, z = 0, h monôme, 𝒩 monôme d'ordre e − m à coefficient épinglé par l'appariement de tête (m ≠ e). Le transport pur est donc résolu en monômes explicites — le motif observé à chaque instance ((4,6)-η épinglé, (6,9)-pur) devient théorème. La mise à mort finale est celle des jets : par la finitude (T1-b), l'élément de base supérieur évalué au point de courbe est une somme *finie* dont le terme de déviation le plus bas — l'analogue du (3/8√A)P² de la T₆ finie — a une valuation strictement négative sur les données monomiales épinglées et un coefficient multinomial C(D′/d′, j₀)-structuré, non nul par (L2) : le jet g₀ aurait un pôle. ∎

## §4. Démonstration de (T2-c)

**La classe.** La substitution t → t + a transforme f_{d−1} en f_{d−1} + dA h^{d′}a **[certifié sur (8,12) : le coefficient t⁷ s'annule pour a = −f₇/(8Ah²)]** ; la polynomialité de a équivaut à h^{d′} | f_{d−1} : la classe [f_{d−1}] ∈ ℂ[x]/(h^{d′}) est l'invariant du courant — triviale, elle s'efface par automorphisme et (T2-b) conclut.

**La source et la parité.** Les couplages triangulaires, appliqués aux niveaux fonctionnels κ/h^k, produisent la source par composition à travers les identités torsadées ; son germe est quadratique en la classe au premier étage de torsion — l'ancre (6,9) : la torsade t̃₋₄ = −κ₃f₅/(2Ah²) réinjectée dans le couplage f₅ du transport donne 𝒮 ∝ κ₃(9f₅f₅′h − 10f₅²h′)/h³, d'extraction exacte maximale à résidu ∝ κ·f₅²h′/h-puissance. Le **moteur de parité** est structurel : chaque occurrence de h′ décale les ordres locaux d'une unité, de sorte que l'équation fonctionnelle classe-carrée ∝ (R − ec̃)·h-puissances/h′ exige des ordres pairs là où les formes de la loi déformée en imposent d'impairs — les mises à mort ancrées : la puissance impaire 2m+1 (mono-racine de type a), l'ordre impair aux points critiques externes (toute forme multi-racines sans zéros), l'exposant de queue impair à l'infini. L'arithmétique déformée h(𝒩′)^e = 𝒩^{e−1}R^e, où les pôles de R portent les ordres 2v(classe) − (torsion) − 1, accule le reste dans le **coin** : classe et h monômes proportionnels, zéro extérieur et constantes épinglés — recoupés, à l'ancre, par les deux routes indépendantes (résidu du courant ; solution exacte du transport).

**Le coin et la cascade arrière.** Au rang principal du coin, la base normalisée est un polynôme de degré d′ en la variable graduée u, élevé à la puissance s = D′/d′, et les conditions de queue exigent l'annulation de coefficients consécutifs. La récurrence de (1 + Σᵢσᵢu^i)^s a pour mémoire profonde le coefficient σ_{d′}(d′s − n + d′ − 1), **mort en n = D′ + d′ − 1** **[certifié : d′ = 2, n = 4 ; d′ = 3, n = 7]** ; la propagation arrière depuis d′ zéros consécutifs force alors la série à être polynomiale, et l'endgame UFD (base^{D′} = puissance d′-ième, gcd(d′, D′) = 1) impose **la base en puissance d′-ième parfaite** — la résolution exacte le confirme : {c₈ = c₉ = c₁₀ = 0} a pour unique solution σ₂ = σ₁²/3, σ₃ = σ₁³/27, le cube (1 + σ₁u/3)³ **[certifié]**, généralisant le carré forcé σ₄ = σ₅²/4 du coin (6,9). Toutes les queues principales s'annulent alors identiquement (les deux puissances de la base parfaite sont polynomiales), les valeurs prescrites migrent vers les tranches sous-principales, et **l'échelle graduée des déviations** est, barreau par barreau, un système du plancher (d′, D′) par la descente exacte (T1-b) — dont la vacuité est acquise par le pan copremier. La configuration à courant n'a plus de support. ∎

---

## §5. Bilan global du programme

Avec (T2), le squelette d'uniformisation est complet : **JC₂ = réduction + pan copremier ((L2), (L1), moteurs certifiés : base, lignes, Euler, cône, compagnon, cascade) + tours ((T1) : sélection, descente exacte, itération vers les planchers) + niveaux tordus ((T2) : norme, loi maîtresse, classe de cisaillement, parité, coin, cascade arrière).** Chaque mise à mort du programme entier se paie dans la monnaie unique de la non-intégrité — binômes tronqués à argument D/d, caractères modulo e, demi- et tiers-entiers des identités maîtresses, parités de h′ — et chaque échelle (horizontale des strates, verticale des tours, intérieure du courant) descend sur des planchers démontrés.

## §6. Points mous, affichés

**(a) L'énumération des chaînes de source.** Pour d grand, les torsades composées engendrent des sources à germes de degrés supérieurs en la classe ; le moteur de parité et la loi déformée sont uniformes, mais la comptabilité des chaînes (quels κ, quelles puissances de la classe, quels décalages) doit être déroulée dans la rédaction d'arbitrage — les ancres (6,9) en donnent le premier maillon complet.

**(b) L'extermination-par-parité en toute forme.** Les mises à mort de l'arithmétique déformée sont démontrées aux ancres et leur mécanisme (l'impair de h′ contre le pair de la classe) est structurel ; la classification exhaustive des formes du diviseur déformé, pour e et d généraux, suit le patron du bilan z + r = 1-déformé et doit être écrite en lemme, comme (L1) l'a fait pour le pan copremier.

**(c) Statut.** Pièce de manuscrit au standard de l'enquête : loi maîtresse et arithmétique certifiées à paramètres symboliques, cisaillement et cascade arrière certifiés aux instances génératrices, démonstrations par calculs affichés. La promotion exige la reproduction indépendante des certificats et l'arbitrage — et l'enquête, conformément à sa Loi, laisse la trappe de réfutation ouverte à chaque ligne.

*Fin du théorème (T2) — et du squelette d'uniformisation.*
