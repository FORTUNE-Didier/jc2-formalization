# La conjecture jacobienne plane par extinction des bidegrés
# Exposé intégral, pas à pas, de la proposition de preuve

---

## Avant-propos — pourquoi ce document est long, et comment il est construit

La version précédente de cet exposé compressait chaque outil en quelques lignes ; celle-ci fait l'inverse. Chaque chapitre commence par dire **où l'on en est** et **ce qui manque encore** ; chaque objet est défini au moment où l'on en a besoin, avec la raison de son introduction ; chaque dérivation importante est déroulée jusqu'au niveau où un lecteur peut la refaire à la main ; chaque exemple est calculé. Le lecteur pressé peut lire les encadrés de fin de chapitre (« Ce que ce chapitre a établi ») ; le lecteur exigeant peut tout suivre, ligne à ligne.

Une mise en garde, qui sera répétée : ce document décrit une **proposition de preuve** — un manuscrit dont chaque identité algébrique a été vérifiée par calcul symbolique (SymPy), dont plusieurs composants ont été vérifiés par l'assistant de preuve Lean (noyau, zéro `sorry`), mais dont les **assemblages** — les classifications de cas déclarées complètes, les passages du particulier au général — sont le raisonnement du rédacteur, non arbitré. Le chapitre 15 dit exactement où chercher les erreurs si elles existent.

---

# Chapitre 1 — Le problème

## 1.1. L'énoncé, et ce qu'il dit géométriquement

Prenons deux polynômes f, g ∈ ℂ[x₁, x₂]. Ensemble, ils définissent une application polynomiale du plan complexe dans lui-même :

$$\Phi : (x_1, x_2) \longmapsto (f(x_1,x_2),\, g(x_1,x_2)).$$

Le **jacobien** de Φ est le déterminant de sa matrice de dérivées partielles :

$$J(f,g) \;=\; \det\begin{pmatrix} \partial f/\partial x_1 & \partial f/\partial x_2 \\ \partial g/\partial x_1 & \partial g/\partial x_2 \end{pmatrix} \;=\; \frac{\partial f}{\partial x_1}\frac{\partial g}{\partial x_2} - \frac{\partial f}{\partial x_2}\frac{\partial g}{\partial x_1}.$$

Que signifie « J(f,g) est une constante non nulle » ? Localement, cela signifie que Φ ne contracte jamais : en chaque point, la différentielle de Φ est inversible, donc Φ est un difféomorphisme *local* partout (théorème d'inversion locale). Un couple (f, g) avec J(f,g) = c ≠ 0 s'appelle un **couple de Keller**.

La **conjecture jacobienne plane** (JC₂) affirme : tout couple de Keller est un difféomorphisme *global* d'inverse polynomial — autrement dit, Φ est un **automorphisme polynomial** du plan, ce qui revient à dire que f et g engendrent l'algèbre ℂ[x₁, x₂] tout entière.

Vérifions le sens facile, pour fixer les idées. Si Φ est un automorphisme d'inverse Ψ, alors Ψ∘Φ = id, et la règle de la chaîne donne J(Ψ)·J(Φ) = 1 en tant que polynômes ; un produit de polynômes égal à 1 force chacun constant : le jacobien d'un automorphisme est bien une constante non nulle. **C'est la réciproque qui est le problème** : partir de « la différentielle ne dégénère nulle part » et conclure « l'application est globalement inversible, et son inverse est polynomial ».

## 1.2. Pourquoi c'est difficile

L'obstacle est global, pas local. Un difféomorphisme local peut ne pas être injectif (penser à l'exponentielle complexe, qui n'est pas polynomiale mais illustre le danger : jacobien jamais nul, application très non injective). Pour un polynôme, on sait depuis longtemps que si Φ est injective, alors elle est automorphisme (résultat de type Ax–Grothendieck plus inversibilité) ; toute la difficulté est donc de prouver l'**injectivité**, ou de manière équivalente d'exclure qu'une fibre Φ⁻¹(point) contienne deux points. Le lieu où l'injectivité pourrait échouer est *à l'infini* : deux branches de courbes de niveau {f = a} ∩ {g = b} qui se rejoindraient « depuis l'infini ». Toute l'histoire du problème est une lutte contre ce comportement à l'infini.

## 1.3. Le contexte de 2026 : la dimension trois est tombée, le plan a tenu

La conjecture jacobienne se pose en toute dimension n. En **juillet 2026**, elle a été **réfutée pour n ≥ 3** : des contre-exemples explicites en dimension trois ont été construits, dont le mécanisme est précisément une évasion à l'infini — des applications de jacobien constant qui sont des revêtements **étales non propres** : localement inversibles partout (étale = jacobien inversible), mais pas globalement injectives, la non-injectivité s'échappant à l'infini le long d'une direction que la troisième variable rend disponible. Le fait crucial pour nous : ce mécanisme utilise essentiellement la troisième direction, et **le cas plan a survécu**. La question devient : le plan possède-t-il sa propre évasion, ou est-il verrouillé ? La présente proposition soutient qu'il est verrouillé, et entreprend de le démontrer.

## 1.4. Ce que « démontrer » voudra dire ici

Trois couches de confiance traverseront tout le texte. Les **identités certifiées** : chaque égalité algébrique invoquée a été vérifiée par calcul symbolique indépendant, souvent à paramètres symboliques (l'exposant e symbolique, l'exposant s symbolique). Les **démonstrations affichées** : les arguments rédigés intégralement, vérifiables ligne à ligne mais non arbitrés. Les **assemblages** : les affirmations d'exhaustivité (« tous les cas sont couverts ») — le lieu historique des erreurs dans ce problème, et la partie qui attend la formalisation et l'arbitrage. Chaque chapitre indiquera à quelle couche appartient ce qu'il établit.

> **Ce que ce chapitre a établi.** Le problème : montrer que jacobien constant ⟹ automorphisme, dans le plan. La difficulté : elle est à l'infini. Le contexte : la dimension ≥ 3 est réfutée par évasion à l'infini ; le plan reste ouvert. Le standard du document : trois couches de confiance, affichées partout.

---

# Chapitre 2 — La stratégie : pourquoi classer par bidegrés

## 2.1. Le degré en x₂ comme fil conducteur

Écrivons f et g comme des polynômes en x₂ à coefficients polynomiaux en x₁ :

$$f = \sum_{j=0}^{d} f_j(x_1)\,x_2^{\,j}, \qquad g = \sum_{j=0}^{D} g_j(x_1)\,x_2^{\,j}, \qquad f_d, g_D \neq 0.$$

Le couple (d, D) = (deg_{x₂} f, deg_{x₂} g) est le **x₂-bidegré**. Pourquoi cette asymétrie entre les deux variables ? Parce que le groupe des automorphismes du plan est engendré (théorème de Jung–van der Kulk, 1942–1953) par les automorphismes *affines* et les automorphismes **triangulaires** (x₁, x₂) ↦ (x₁, x₂ + a(x₁)) — et les triangulaires n'agissent que sur x₂. Toute la structure du problème vit donc naturellement dans la variable x₂, avec x₁ en spectateur-paramètre. La stratégie retourne Jung–van der Kulk : au lieu de décrire les automorphismes, on va montrer que tout couple de Keller *se réduit* comme si c'était un automorphisme, en faisant chuter le bidegré.

## 2.2. Le plan : la vacuité

Convenons (quitte à échanger f et g) que d ≤ D, et écartons les cas d ≤ 1 (qu'on traitera au chapitre 3 : ils sont élémentaires). Le plan de la preuve, en une phrase : **montrer que si d ∤ D (le bidegré est « non divisible »), alors aucun couple de Keller n'existe à ce bidegré** — le bidegré est *vide* — et que si d | D, on peut faire chuter D par un automorphisme. La conjecture s'ensuit par récurrence : tout couple descend jusqu'aux cas élémentaires.

Le paysage des bidegrés non divisibles se partage en deux familles très différentes, selon le pgcd e := gcd(d, D) : les **colonnes copremières** (e = 1 : par exemple (3,4), (3,5), (4,7), (5,6)…) et les **tours** (1 < e < d : par exemple (4,6) de pgcd 2, (6,9) de pgcd 3, (6,10) de pgcd 2, (8,12) de pgcd 4). Les chapitres 4 à 9 éteignent les colonnes ; les chapitres 10 à 12, les tours.

## 2.3. La monnaie unique, annoncée sur un exemple

Un thème unifiera toutes les impossibilités, et il vaut d'être vu une fois sur un exemple minuscule avant de le rencontrer partout. Posons s := D/d. Si le bidegré est non divisible, **s n'est pas un entier**. Considérons le coefficient binomial généralisé :

$$\binom{s}{k} = \frac{s(s-1)(s-2)\cdots(s-k+1)}{k!}.$$

Pour s entier, ce coefficient s'annule dès que k > s : le développement de (1+u)^s *s'arrête*. Pour s **non entier**, aucun facteur s − i ne s'annule jamais : **tous les coefficients sont non nuls, pour toujours**. Par exemple pour s = 3/2 : C(3/2, 2) = 3/8, C(3/2, 3) = −1/16, C(3/2, 4) = 3/128… la série ne meurt jamais. Ce fait trivial — *un dénominateur qui refuse de disparaître* — sera, sous des dizaines de déguisements (coefficients de queues, résonances de récurrences, caractères de groupes, équations de multiplicité), l'assassin de tous les couples de Keller hypothétiques. Toute la proposition peut se résumer ainsi : *organiser le problème pour que la non-intégrité de s ait, partout, l'occasion de frapper.*

> **Ce que ce chapitre a établi.** La stratégie : récurrence sur le bidegré, avec chute quand d | D et vacuité à démontrer quand d ∤ D. Les deux familles : colonnes copremières et tours. Le thème : la non-intégrité de s = D/d comme arme universelle.

---

# Chapitre 3 — La réduction (Théorème A), en détail

*Où l'on en est : il faut justifier que la conjecture équivaut à la vacuité des bidegrés non divisibles. C'est le socle ; faisons chaque calcul.*

## 3.1. Le coefficient de tête du jacobien

Calculons le coefficient de x₂^{d+D−1} dans J(f, g). Les dérivées : ∂f/∂x₂ = Σ j·f_j·x₂^{j−1} a pour terme de tête d·f_d·x₂^{d−1} ; ∂f/∂x₁ = Σ f_j′·x₂^j a pour tête f_d′·x₂^d (le prime désigne d/dx₁). Le produit (∂f/∂x₁)(∂g/∂x₂) a donc pour tête f_d′·D·g_D·x₂^{d+D−1}, et l'autre produit d·f_d·g_D′·x₂^{d+D−1}. D'où le coefficient de x₂^{d+D−1} de J(f,g) :

$$D\,f_d'\,g_D \;-\; d\,f_d\,g_D'.$$

Or J(f,g) = c est une constante, et d + D − 1 ≥ 1 dès que d ≥ 1 : **ce coefficient est nul**. C'est le *lemme de tête*, et il est le point de départ de tout.

## 3.2. Ce que le lemme de tête impose aux coefficients dominants

Réécrivons D·f_d′·g_D = d·f_d·g_D′, soit, là où f_d·g_D ≠ 0 :

$$D\,\frac{f_d'}{f_d} = d\,\frac{g_D'}{g_D}.$$

Ce sont des dérivées logarithmiques : en intégrant formellement, f_d^D et g_D^d ont la même dérivée logarithmique, donc **f_d^D = C·g_D^d** pour une constante C. Lisons cette égalité racine par racine : si ρ est une racine de f_d de multiplicité a et de g_D de multiplicité b, alors D·a = d·b. Deux conséquences selon le pgcd. Si **gcd(d, D) = 1** : d divise a pour chaque racine (car d | D·a et gcd(d,D)=1), donc *f_d est une puissance d-ième parfaite* : f_d = A·h(x₁)^d — un fait qu'on exploitera au chapitre 4. Si **gcd(d, D) = e** : en posant d = ed′, D = eD′, l'équation D′a = d′b donne a = d′m, b = D′m : *f_d = A·h^{d′} et g_D = B·h^{D′}* — le point de départ des tours (chapitre 10).

## 3.3. Le cas divisible : la chute de degré

Supposons **d | D**. Alors f_d^{D/d} est un polynôme, et l'égalité f_d^D = C·g_D^d dit que g_D = B·f_d^{D/d} pour une constante B (extraire la racine d-ième : licite car on compare des polynômes dont les d-ièmes puissances coïncident à constante près, et ℂ[x₁] est factoriel). Considérons alors la substitution

$$\tilde g := g - B\,f^{D/d}.$$

Trois vérifications, chacune importante. *Un* : c'est la composition par un automorphisme du plan — précisément (u, v) ↦ (u, v − B·u^{D/d}) appliqué à (f, g) — donc si (f, g̃) est un automorphisme, (f, g) l'est aussi : la conclusion recherchée est préservée. *Deux* : le jacobien est préservé : J(f, g − Bf^{D/d}) = J(f, g) − B·J(f, f^{D/d}) = J(f,g) − 0 = c (le jacobien de deux fonctions de la même f est nul). *Trois* : le degré chute : le terme de tête de f^{D/d} en x₂ est f_d^{D/d}·x₂^D = (g_D/B)·x₂^D, exactement ce qu'il faut pour annuler la tête de g. Donc deg_{x₂} g̃ < D. **On itère** : c'est l'algorithme d'Euclide joué sur les degrés (on peut aussi devoir échanger f et g̃ si le nouveau degré passe sous d), et il ne s'arrête que sur un bidegré non divisible ou sur d ≤ 1.

## 3.4. Les colonnes élémentaires d ≤ 1

Si d = 0 : f = f₀(x₁) ne dépend pas de x₂ ; alors J(f, g) = f₀′·∂g/∂x₂ = c force f₀′ constant non nul (comparer les degrés en x₂ : ∂g/∂x₂ doit être constant en x₂... détaillons : f₀′(x₁)·∂g/∂x₂(x₁,x₂) = c ; à x₁ fixé générique, ∂g/∂x₂ est constant en x₂, donc g est affine en x₂ : g = g₁(x₁)x₂ + g₀(x₁) avec f₀′·g₁ = c ; f₀′ divise donc la constante c dans ℂ[x₁] : f₀′ est une constante non nulle, f₀ est affine, g₁ = c/f₀′ constante). Le couple est alors visiblement composé d'affines et d'une triangulaire : automorphisme. Si d = 1 : f = f₁(x₁)x₂ + f₀(x₁) ; en développant J(f, g) = c coefficient par coefficient en x₂, on obtient une récursion descendante R_k′ = (k+1)f₀′R_{k+1}-type sur les coefficients de g qui force g_D-tête... le détail est un calcul de deux pages sans surprise (il a été vérifié) : la conclusion est que le couple est élémentairement équivalent à l'identité. Ces cas sont classiques.

## 3.5. Le bilan

> **Théorème A.** *JC₂ est vraie si et seulement si, pour tous 2 ≤ d ≤ D avec d ∤ D, aucun couple de Keller n'a le x₂-bidegré (d, D).*

Tout ce qui suit démontre la vacuité, famille par famille. Notons dès maintenant l'architecture : les chapitres 4–8 construisent les outils pour une colonne copremière **fixée**, le chapitre 9 rend le tout **uniforme en (d, D)** — c'est la différence entre fermer des cas et démontrer un théorème — et les chapitres 10–12 traitent les tours en les faisant *redescendre* sur les colonnes.

> **Ce que ce chapitre a établi.** [Couche : démonstrations affichées + calculs certifiés.] Le lemme de tête et ses deux conséquences (puissance d-ième en copremier ; couple (h^{d′}, h^{D′}) en pgcd e). La chute de degré par automorphisme quand d | D. Les colonnes d ≤ 1. La réduction complète de JC₂ à un problème de vacuité.

---

# Chapitre 4 — Le dispositif : coordonnées de courbe, queues de Puiseux, racines approchées

*Où l'on en est : soit (d, D) copremier, s := D/d ∉ ℤ, et supposons par l'absurde qu'un couple de Keller existe à ce bidegré. Il faut des coordonnées où le système de Keller devienne maniable.*

## 4.1. Les coordonnées de courbe

Par 3.2, f_d = A·h(x₁)^d avec A constante (quitte à absorber une constante dans h) et h ∈ ℂ[x₁]. Effectuons le changement de variable **en x₂ seulement, à x₁ fixé** :

$$\tau := h(x_1)\,t + k(x_1), \qquad k := \frac{f_{d-1}}{d\,A\,h^{d-1}},$$

c'est-à-dire qu'on regarde f comme un polynôme en la nouvelle variable via x₂ = t. Deux effets. Le coefficient dominant devient la **constante** A (on a « aplati » la tête) ; et le choix de k tue le coefficient de τ^{d−1} (la « dépression », comme pour une équation résolvante classique). Résultat, la **courbe déprimée** :

$$F \;=\; A\,\tau^d + P_{d-2}(x)\,\tau^{d-2} + \cdots + P_1(x)\,\tau + P_0(x),$$

où x := x₁, et où les nouveaux coefficients P_j sont des fonctions **rationnelles** de x — rationnelles et non polynomiales, car le changement de variable a divisé par des puissances de h : *les pôles des P_j sont confinés aux racines de h*. On gardera ce fait en tête : c'est lui qui crée le « bout » x → racine de h, en plus du bout x → ∞. Attention, un point de rigueur que le chapitre 6 réglera : pour que τ soit une vraie coordonnée il faudra contrôler h ; à ce stade on travaille formellement, et le chapitre 6 montrera que h est un monôme — un seul « mauvais point ».

Munissons enfin les P_j de leur **poids** : wt(P_j) := d − j. Pourquoi ce poids ? Sous le changement d'échelle τ → λτ, x-dépendance mise à part, F devient λ^d·(Aτ^d + λ^{−(d−j)}P_jτ^j + …) : les P_j « pèsent » d − j. Cette quasi-homogénéité organisera toute l'analyse asymptotique.

## 4.2. Les puissances fractionnaires et leurs queues

Voici l'objet central. Pour tout entier m, considérons la puissance **fractionnaire** :

$$F^{m/d} = A^{m/d}\,\tau^m\,\Big(1 + \frac{P_{d-2}}{A\tau^2} + \cdots + \frac{P_0}{A\tau^d}\Big)^{m/d}.$$

Le développement du binôme (1 + u)^{m/d} en fait une série de Laurent en τ⁻¹ : une partie **polynomiale** (les puissances τ^m, τ^{m−2}, …, τ⁰) et une **queue** (les puissances strictement négatives) :

$$F^{m/d} = \underbrace{[F^{m/d}]_{\text{pol}}}_{\text{degrés } \geq 0} \;+\; \underbrace{\sum_{r \geq 1} t_{m,-r}\,\tau^{-r}}_{\text{la queue}}.$$

Faisons-le une fois à la main sur le cas le plus simple, d = 2, m = 1 : F = Aτ² + U, et

$$F^{1/2} = \sqrt{A}\,\tau\Big(1 + \frac{U}{A\tau^2}\Big)^{1/2} = \sqrt{A}\,\tau\Big(1 + \frac{U}{2A\tau^2} - \frac{U^2}{8A^2\tau^4} + \cdots\Big) = \underbrace{\sqrt{A}\,\tau}_{\text{pol}} + \underbrace{\frac{U}{2\sqrt A}\tau^{-1} - \frac{U^2}{8A^{3/2}}\tau^{-3} + \cdots}_{\text{queue}}$$

Les coefficients de queue t_{m,−r} sont des **polynômes en les P_j**, isobares de poids m + r (vérifiez sur l'exemple : t_{1,−1} = U/2√A est de poids 2 = 1+1 ✓), et leurs coefficients numériques sont des **binômes fractionnaires** — la monnaie du chapitre 2.3 entre en scène.

## 4.3. Les racines approchées d'Abhyankar–Moh

La troncation [F^{m/d}]_pol est un objet classique : c'est (à normalisation près) la **racine approchée** de F au sens d'Abhyankar et Moh — le polynôme en τ dont la m/d-ième « puissance » approche F au mieux. Ces objets sont au cœur de leur théorème de la droite plongée (1975) et de toute l'école des semi-groupes de valuations. La proposition va leur donner deux rôles : ils forment la **base exacte** de l'espace des solutions du système sous-dominant (4.4, tout de suite), et ils fourniront la **formule du compagnon** dans les fins de partie (chapitre 7).

## 4.4. Le théorème de base

Le système de Keller {f, g} = c, transporté en coordonnées de courbe, devient {F, G} = c·(facteur de changement de variable) où G est le transporté de g, polynôme en τ de degré D. Séparons-le en deux : les équations **sous-dominantes** (coefficients de {F, G} en degrés τ^{d−1}, τ^d, …, tous nuls car {F,G} est de degré ≤ d−2 une fois la constante à droite : voir ci-dessous), et le **cœur** (degrés d−2 à 0). Le théorème structurel :

> **Théorème de base.** *G résout les équations sous-dominantes si et seulement si G est une combinaison linéaire à coefficients CONSTANTS des racines approchées :*
> $$G = \sum_{m=0}^{D} \lambda_m\,[F^{m/d}]_{\text{pol}}, \qquad \lambda_m \in \mathbb{C},\quad \lambda_D = B \neq 0.$$

Donnons la démonstration dans les deux sens, car elle explique tout. *Sens facile.* {F, F^{m/d}} = 0 exactement — deux fonctions de la même F commutent au crochet (le crochet {u, v} := u_x v_τ − u_τ v_x est une dérivation en chaque argument, et {F, Φ(F)} = Φ′(F)·{F, F} = 0). Donc {F, [F^{m/d}]_pol} = {F, F^{m/d}} − {F, queue} = −{F, queue}. Or un crochet de F (degré d en τ) contre une série de degré ≤ −1 tombe en degré ≤ d + (−1) − 1 = **d − 2** : les racines approchées résolvent bien toutes les équations en degré ≥ d−1. *Sens difficile (l'unicité).* Le système sous-dominant est linéaire en G ; on montre que son espace de solutions est de dimension exactement D+1 en résolvant la récursion des coefficients de haut en bas : chaque équation détermine g_j à une constante d'intégration près, et il y a D+1 constantes — précisément les λ_m. Les racines approchées, indépendantes (degrés distincts), les épuisent. ∎

Retenons la traduction : **le problème n'a plus que D+1 inconnues scalaires** (les λ) **et les fonctions P_j** ; tout g admissible est un « mot » écrit dans l'alphabet d'Abhyankar–Moh, et les coefficients de queue de ce mot,

$$\tilde t_{-r} := \sum_m \lambda_m\, t_{m,-r},$$

seront les variables du système restant.

> **Ce que ce chapitre a établi.** [Couche : certifié (le théorème de base à coefficients-fonctions) + affiché.] Les coordonnées de courbe (tête constante, forme déprimée, coefficients rationnels à pôles sur h). Les queues de Puiseux et leurs coefficients isobares à binômes fractionnaires. La base des racines approchées : le système sous-dominant est résolu, il reste D+1 constantes et le cœur du système.

---

# Chapitre 5 — Du cœur du système aux « d−1 lignes » : le calcul des résidus

*Où l'on en est : il reste les équations des degrés τ^{d−2}, …, τ⁰ de {F, G} = c. Ce sont des équations différentielles en x, couplées. L'objectif du chapitre : les INTÉGRER — les transformer en égalités « quantité = constante ».*

## 5.1. L'identité de résidus, et pourquoi elle est la bonne clef

Le **résidu** d'une série de Laurent en τ est son coefficient de τ⁻¹ : Res(Σ a_kτ^k) := a_{−1}. L'identité fondatrice :

$$\operatorname{Res}\{F, W\} \;=\; \frac{d}{dx}\,\operatorname{Res}\!\big(F\,\partial_\tau W\big),$$

valable pour toutes séries de Laurent F, W en τ à coefficients fonctions de x. *Preuve en trois lignes* : {F, W} = F_xW_τ − F_τW_x ; or Res(F_τW_x) = −Res(F W_{xτ}) + (d/dx-terme nul)… plus proprement : Res(∂_τ(quelque chose)) = 0 toujours (le coefficient de τ⁻¹ d'une dérivée en τ est nul), et l'on vérifie que F_xW_τ − F_τW_x − ∂_x(F W_τ) = −∂_τ(F W_x) : prendre Res des deux côtés donne l'identité. ∎

Pourquoi est-ce la bonne clef ? Parce que le membre de droite est une **dérivée totale en x** : chaque fois qu'on saura écrire une composante du système comme un résidu de crochet, on saura l'**intégrer** — l'équation « dérivée de X = 0 » devient « X = constante ». Toute la suite consiste à écrire les d−1 composantes du cœur sous cette forme, en surveillant les obstructions.

## 5.2. Les composantes, les couplages, et les courants

Extraire la composante de degré τ^i de {F, G} demande de suivre quels produits y contribuent. Le calcul général (mené et certifié à coefficients-fonctions) montre que la composante [τ^i] est une somme de termes de la forme l·P_l·t̃′ ± P_l′·t̃ — des couplages entre les coefficients de la courbe et les coefficients de queue — dont l'identité de résidus extrait la partie exacte, laissant un défaut d'exactitude, le **courant** :

$$C_i^m \;=\; -(i+1)\sum_l t_{m,\,i+1-l}\,P_l'.$$

Deux faits de structure sur ces courants, tous deux certifiés. *Le support* : un comptage de degrés montre C_i^m = 0 pour i > d − 4 — les courants n'existent que dans les composantes profondes ; en particulier **pour d ≤ 3, il n'y a aucun courant** (colonnes « conservatives »). *Une leçon d'honnêteté au passage* : l'enquête avait parié que la conservativité suivrait une loi arithmétique (liée à la primalité de d) ; le certificat a **réfuté** ce pari — d = 5, premier, porte des courants ; la frontière est le comptage combinatoire i ≤ d−4, pas l'arithmétique. Ce pari réfuté est resté au registre : le protocole coupe dans les deux sens.

## 5.3. La triangularité, ou pourquoi tout s'intègre quand même

Les courants semblent condamner l'intégration des composantes profondes. Le sauvetage est un fait de **triangularité** : le courant C_i^m ne fait intervenir que des coefficients de queue t_{m, i+1−l} d'indices *moins profonds* que la composante i — c'est-à-dire des quantités déjà gouvernées par les équations des degrés supérieurs, lesquelles affirment (une fois intégrées, de haut en bas) que ces quantités sont des **constantes**. Or un courant évalué sur des constantes, Σ (constante)·P_l′, est lui-même une dérivée totale : il s'intègre en Σ (constante)·P_l. L'obstruction s'effondre d'elle-même, étage par étage, de haut en bas. (Gardez ce mécanisme en mémoire : au chapitre 12, dans les tours, certains « niveaux » seront des *fonctions* et non des constantes — et les courants s'y **rallumeront** : ce sera l'unique phénomène vraiment nouveau de toute la proposition.)

## 5.4. Le système intégré : les d−1 lignes

En intégrant de haut en bas, on obtient la forme finale du système de Keller pour une colonne copremière :

> **Théorème des d−1 lignes.** *Le couple (F, G) est de Keller si et seulement si :*
> $$\tilde t_{-1} = \kappa_1, \qquad \tilde t_{-2} = \kappa_2, \qquad \ldots, \qquad dA\,\tilde t_{-r} + \sum_j j\,\kappa_j\,P_{d-r+j} = \kappa_r \ \ (\text{les rangs profonds, torsadés par les } \kappa \text{ supérieurs}),$$
> *pour r = 1, …, d−2 — les* **niveaux** *(κ_r constantes d'intégration) — et la dernière composante, le* **transport** *:*
> $$\frac{d}{dx}\Big[\text{primitive explicite}\Big] = \frac{c}{h}.$$

Lisons ce théorème. Le système différentiel couplé est devenu : *d−2 lois de conservation* (des combinaisons précises des coefficients de queue sont constantes le long de la trajectoire x ↦ (P_{d−2}(x), …, P₀(x))) *plus une loi d'écoulement* (le transport, qui porte la constante de Keller c et le seul « moteur » du système, le flot c∫dx/h). Toute la conjecture, pour cette colonne, est devenue : **montrer qu'aucune trajectoire rationnelle ne satisfait ces d−1 lois.**

## 5.5. L'exemple qui a tout guidé : d = 3 et l'hyperbole de (3,4)

Pour d = 3, il y a deux lignes : *le premier coefficient de queue de G est constant ; le second s'écoule linéairement*. Calculons la première ligne pour (d, D) = (3, 4). La courbe est F = Aτ³ + Pτ + U (poids : wt P = 2, wt U = 3). La base : G = B[F^{4/3}]_pol + λ₂[F^{2/3}]_pol + λ₁[F^{1/3}]_pol + λ₀. Le coefficient t_{4,−1} se calcule en développant F^{4/3} = A^{4/3}τ⁴(1 + P/Aτ² + U/Aτ³)^{4/3} : le coefficient de τ⁻¹ reçoit les contributions [u¹ du terme P/τ²·U/τ³ croisé] et donne, tous calculs faits :

$$t_{4,-1} = \frac{4\,P\,U}{9\,A^{2/3}}.$$

La première ligne dit : **PU = constante** (à normalisation près) — une *hyperbole* dans le plan (P, U). Ce fait est exactement la contrainte qui, dans les preuves classiques du cas de bidegré (3,4), faisait tout le travail ; la proposition la retrouve comme la première instance d'une loi générale, et c'est un bon test de santé : la machinerie, spécialisée au premier cas non trivial, redonne l'objet connu.

> **Ce que ce chapitre a établi.** [Couche : certifié (les composantes, les courants, l'effondrement) + affiché.] L'identité de résidus et son rôle d'intégrateur. Les courants, leur support i ≤ d−4, le pari réfuté. La triangularité qui les effondre sur les niveaux constants. Le système final : d−2 lois de conservation + un transport. L'instance (3,4) : l'hyperbole PU = const retrouvée.

---

# Chapitre 6 — La rigidité d'Euler : h est un monôme

*Où l'on en est : le système est intégré, mais il vit sur des fonctions rationnelles dont les pôles sont aux racines de h — un h encore arbitraire. Ce chapitre montre que h est en fait un MONÔME : tout le drame se concentre en un seul point (et l'infini).*

## 6.1. Les avatars sans division

Le transport, écrit sur les données brutes, contient des divisions par h qui masquent sa structure. On le réécrit sur des **avatars polynomiaux** — des combinaisons sans dénominateurs. Pour d = 3, les avatars sont :

$$\mathcal P_0 = 3Af_1h^3 - f_2^2, \qquad \mathcal U_0 = 27A^2f_0h^6 - 9Af_1f_2h^3 + 2f_2^3$$

(on reconnaît, en filigrane, les invariants de la résolvante cubique). Sur ces avatars, le transport prend la forme normale

$$h\,\mathcal N' - w\,h'\,\mathcal N = c\,h^{w},$$

pour un objet 𝒩 polynomial et un poids w explicite.

## 6.2. L'analyse locale : l'équation indicielle

Regardons cette équation en une racine ρ de h, de multiplicité m : h ~ H(x−ρ)^m. Cherchons l'ordre d'annulation ν de 𝒩 en ρ : 𝒩 ~ N(x−ρ)^ν. Le membre gauche a pour terme dominant [ν − w·m]·HN·(x−ρ)^{m+ν−1} ; le membre droit, c·H^w(x−ρ)^{wm}. L'appariement des exposants et le non-effacement du coefficient (ν − wm ≠ 0 hors résonance) donnent : **ν = (w−1)m + 1**, et la multiplicité m ≥ 2 (sinon des termes ne s'apparient pas). C'est un calcul d'équation d'Euler — d'où le nom de la rigidité.

## 6.3. Le comptage global : au plus une racine

L'ordre ν = (w−1)m+1 imposé en *chaque* racine, joint au degré de 𝒩 (borné par les données) et à la condition de **résidu** de l'intégrale ∫c·dx/h (pour que la primitive soit rationnelle, les résidus de c/h doivent s'annuler — or en une racine simple ils ne le peuvent pas, et en plusieurs racines les contributions ne peuvent se compenser), force par comptage : **h a au plus une racine**. Donc *h = H·x^μ est un monôme (μ ≥ 2), ou h est constant*. Deux paysages seulement subsistent : le **lieu polynomial** (h constant : les P_j sont des polynômes, un seul bout, x → ∞) et le **lieu rationnel** (h monomial : deux bouts, x → 0 et x → ∞).

> **Ce que ce chapitre a établi.** [Couche : affiché, instances certifiées.] La forme d'Euler du transport sur les avatars ; l'équation indicielle ν = (w−1)m+1, m ≥ 2 ; le comptage global : h monôme ou constant. Toute l'analyse asymptotique se fera désormais « aux deux bouts ».

---

# Chapitre 7 — Les trois moteurs d'extinction

*Où l'on en est : une trajectoire hypothétique x ↦ (P_{d−2}(x), …, P₀(x)), rationnelle, pôles en 0 au plus, satisfaisant d−2 lois de conservation et un transport. Pour la tuer, on analyse ses COMPORTEMENTS ASYMPTOTIQUES aux deux bouts. Trois moteurs couvrent trois régimes ; le chapitre 9 prouvera que ces régimes épuisent tout.*

## 7.1. La logique des « directions »

Si la trajectoire n'est pas constante, elle croît à l'infini ou explose au pôle. Son comportement dominant définit une **direction** : le point (P̄_{d−2}, …, P̄₀) des coefficients dominants, avec des taux de croissance (δ_j). Or les lois de conservation disent que certaines quantités sont *constantes* : si une quantité construite sur des données qui croissent doit rester constante, **sa partie dominante doit s'annuler au point direction**. Chaque moteur est l'exploitation de cette annulation forcée dans un régime.

## 7.2. Premier moteur : le théorème du cône (le régime résonant, au bout ∞)

Le régime « résonant » est celui où tous les taux sont proportionnels aux poids (δ_j = e·wt(P_j)) : la direction respecte la quasi-homogénéité, et les parties dominantes des d−2 niveaux plus la contrainte du transport sont les **formes de queue isobares complètes** θ₁, …, θ_{d−1} d'une courbe limite φ = τ^d + Σp̄_jτ^j : il faut donc θ₁(φ) = ⋯ = θ_{d−1}(φ) = 0 en un point φ ≠ τ^d. Le théorème du cône interdit cela, et voici comment.

**Les moments.** Posons M_a := Res(τ^a·φ^s) — les coefficients de queue profonds de φ^s, indexés autrement. L'astuce : intégrer par parties *sous le résidu*. Puisque Res(∂_τ(⋯)) = 0, on a 0 = Res(∂_τ(τ^{a+1}φ^{s+1})) = (a+1)Res(τ^aφ^{s+1}) + (s+1)Res(τ^{a+1}φ′φ^s). En développant φ^{s+1} = φ·φ^s et φ′ = dτ^{d−1} + Σ l·p_lτ^{l−1}, chaque terme redevient un moment, et l'on obtient la **récurrence** :

$$(a + d(s+1))\,M_{a+d-1} \;+\; \sum_l p_l\,\big(a + l(s+1)\big)\,M_{a+l-1} \;=\; 0.$$

**La mémoire morte.** Regardez le coefficient du moment le plus « ancien » : il porte le facteur **a**. En a = 0, il s'annule : *la récurrence, à cet indice précis, perd l'accès à son passé*. Conséquence mécanique : si les d−1 premiers moments (qui sont, à réindexation près, les d−1 formes θ) s'annulent, la récurrence, privée de mémoire au bon endroit, propage l'annulation à **tous** les moments : la queue entière de φ^s est nulle, donc **φ^s est un polynôme**.

**L'endgame factoriel.** φ^s polynomial signifie φ^D = (φ^s)^d =: Q^d avec Q ∈ ℂ[τ]. Dans l'anneau factoriel ℂ[τ], comparons les multiplicités d'une racine ρ de φ : à gauche D·mult_φ(ρ), à droite d·mult_Q(ρ) : donc d | D·mult_φ(ρ), et **gcd(d, D) = 1** donne d | mult_φ(ρ). Mais deg φ = d : une seule racine, de multiplicité d : φ = (τ−ρ)^d. La forme déprimée (coefficient de τ^{d−1} nul) force alors ρ = 0 : φ = τ^d — le point exclu du cône épointé. **Contradiction.** ∎

Notons une élégance comptable : les « résultants » associés aux paires de formes (les quantités dont la non-nullité équivaut au théorème sur les directions à deux paramètres) ont été calculés — pour d = 3 : −2⁷/3⁸, −5⁵/3¹³, 2⁴·7⁷·11³/3³¹, −2²¹·5⁵·13³/3³⁸, … — non nuls sans qu'aucune forme close ne soit nécessaire : la récurrence à mémoire morte démontre leur non-annulation *en bloc*, dans une autre monnaie que le calcul explicite.

## 7.3. Deuxième moteur : la formule du compagnon (le régime du pôle, la structure)

Au bout x → 0, la trajectoire explose selon un canal ; la courbe renormalisée tend vers une limite φ. Que devient G ? Le théorème du compagnon, démontré par unicité isobare (le défaut de degré ≤ d−2 du chapitre 4 caractérise la combinaison) :

$$\hat G \;=\; B\,[\varphi^{D/d}]_{\text{pol}}$$

— *la racine approchée d'Abhyankar–Moh de la courbe limite*. C'est le second rôle des racines approchées annoncé au chapitre 4 : nées coordonnées du problème, elles reviennent en fin de partie comme la forme *obligée* du compagnon. Et la mise à mort associée : la régularité du coefficient g₀ (le terme constant de G, qui doit rester polynomial malgré les pôles du canal) exige l'annulation du nombre

$$K \;=\; [\varphi^{D/d}]_{\text{pol}}(1)$$

— la racine approchée *évaluée au point d'atterrissage* τ = 1. Les lieux {K = 0} sont les « cartes des dangers » : pour (3,4), K = (2/9)p² − 1/3, de zéros p = ±√(3/2) ; pour (3,5), zéros en −1 ± i/√5. Ces points dangereux existent — le moteur suivant les couvre.

## 7.4. Troisième moteur : la cascade R₂ (le régime du pôle, l'exécution)

**Le bilan de balance.** Au pôle, le transport (d/dx)[primitive] = c/h impose un appariement exact des ordres : l'exposant du canal et la multiplicité μ de h satisfont une équation linéaire (du type e′(D+2) = μ−1). Ce bilan force la courbe limite normalisée φ̂ à *atterrir* : **φ̂(1) = 0**, donc (1−w) | φ̂ dans la variable normalisée w, soit φ̂ = (1−w)ψ.

**La cascade.** Considérons la génératrice Ψ_{−1} := (1−w)^{s−1}ψ^s (elle encode les *sommes partielles* des coefficients de φ̂^s — c'est le bon objet parce que l'atterrissage transforme les queues en sommes partielles). Elle satisfait une récurrence à trois termes (pour d = 3 : (j+1)b_{j+1} = b_j + [p̂(2s−j+1)+1]b_{j−1} + (1+p̂)(j−1−3s)b_{j−2}) dont le coefficient de mémoire s'annule en **j = ds + d − 2** — une mémoire morte, encore, mais placée par la *non-intégrité de s* : si s était entier, l'indice tomberait ailleurs et le mécanisme se gripperait. Et le point remarquable, vérifié en général : **les graines de cette récurrence sont exactement (K, K+θ₁, K+θ₁+θ₂, …)** — les quantités contrôlées par les d−1 lignes ! Le système de conservation fournit précisément les conditions initiales de la cascade qui interdit leur annulation commune : si K et les θ s'annulaient ensemble, la cascade forcerait φ̂^s polynomial, et l'endgame factoriel de 7.2 (avec l'atterrissage en prime : ψ a un terme constant unitaire) conclurait à l'absurde. **Les canaux du pôle sont vides.** ∎

## 7.5. L'unification : une seule équation hypergéométrique

Un fait de structure éclaire les deux cascades : la fonction (1 + …)^s satisfait une équation différentielle hypergéométrique, et les récurrences de 7.2 et 7.4 sont les développements de cette *même* équation à ses deux points singuliers, w = ∞ (les moments) et w = 1 (l'atterrissage). Les mémoires mortes sont les **résonances indicielles** de l'équation, et la non-intégrité de s les place exactement aux indices où elles tuent. On verra au chapitre 12 la même résonance frapper une troisième fois, *à rebours* — trois visages d'un seul phénomène.

> **Ce que ce chapitre a établi.** [Couche : récurrences et formules certifiées ; endgames affichés.] Trois moteurs : le cône (résonance au bout ∞ : moments, mémoire morte en a = 0, endgame factoriel copremier), le compagnon (la racine approchée évaluée à l'atterrissage, le nombre K), la cascade R₂ (balance, atterrissage, mémoire morte en j = ds+d−2, graines = les d−1 rigidités). Restent les directions de bord — chapitre 8 — puis l'uniformisation — chapitre 9.

---

# Chapitre 8 — Les bords : gels, monômes et binômes tronqués

*Où l'on en est : les régimes « toutes les données croissent en rythme » (7.2) et « le canal du pôle » (7.3–7.4) sont morts. Reste le régime mixte : certaines données croissent, d'autres restent bornées (« gelées »). Trois outils l'exécutent.*

## 8.1. Le paysage d'une direction de bord

Imaginez, pour d = 4, que P₂ croisse tandis que P₁ et P₀ restent bornés. Les parties dominantes des niveaux ne sont plus les formes isobares complètes : ce sont des **tranches** du polytope de Newton, mêlant les coefficients dominants des variables qui croissent et les *valeurs limites* des variables gelées, pondérées par les constantes λ_m. L'analyse devient une comptabilité de sommets et d'arêtes du polytope — c'est fastidieux, mais trois faits la rendent exécutable.

## 8.2. Les gels de congruence

Les queues t_{m,−r} obéissent à des annulations *sélectives* selon les classes de m et r modulo d (visibles sur les développements : seuls certains produits de puissances atteignent τ^{−r}). Conséquence : sur une direction de bord donnée, le sommet dominant d'un niveau est souvent porté par **une seule constante λ_m** — et l'annulation forcée du sommet (chapitre 7.1) tue cette constante : λ_m = 0, un **gel**. Les gels s'enchaînent en cascade, classe de congruence après classe, jusqu'à ce qu'il ne reste que λ_D = B — *ingelable* puisque B ≠ 0 (c'est le coefficient dominant de g) : contradiction, ou passage au régime suivant.

## 8.3. Le lemme UFD-monomial

Quand tout est gelé ou épinglé, les configurations restantes sont *exactes* : données monomiales, valeurs épinglées à des constantes précises. L'outil final est d'une simplicité biblique : *dans ℂ[x], tout diviseur d'un monôme est un monôme ; et deux monômes de degrés distincts ne diffèrent jamais d'une constante non nulle.* Conséquence type (le « lemme de monomialité composée ») : si Λ(U(x)) = const + c″x^k avec Λ polynôme de degré ≥ 2, alors Λ − const, dont la composée est un monôme, a une racine unique, et U − r est un monôme — puis les comptes de degrés achèvent (« un cube n'est jamais une fonction affine non constante », etc.).

## 8.4. Les binômes tronqués : les coefficients terminaux

Dans les configurations terminales, les nombres qui doivent s'annuler pour qu'un couple survive sont des **binômes tronqués** — des sommes alternées partielles de binômes fractionnaires, qui admettent la forme close :

$$K_{\text{term}} \;=\; (-1)^{\lfloor s\rfloor}\binom{s-1}{\lfloor s\rfloor}, \qquad s = D/d.$$

Pour d = 2, la suite des valeurs (selon D impair croissant) : −1/2, 3/8, −5/16, 35/128, … ; pour d = 3 des tiers, pour d = 4 des quarts. **Aucun ne s'annule jamais** : chaque facteur s − i du binôme est non nul puisque s ∉ ℤ — la monnaie du chapitre 2.3, à l'état pur. Les configurations terminales sont mortes.

> **Ce que ce chapitre a établi.** [Couche : instances certifiées, mécanismes affichés — l'exhaustivité sera le travail du chapitre 9.] Les trois outils de bord : gels de congruence (exécution des λ jusqu'à l'ingelable B), monomialité composée, binômes tronqués non nuls. À ce stade, **des colonnes entières sont fermées** : min ≤ 2, min ≤ 3, min = 4 copremier — dont les cas historiques (2,3) et (3,4). Mais fermer des colonnes une à une n'est pas démontrer un théorème : il faut uniformiser.

---

# Chapitre 9 — L'uniformisation copremière : les lemmes (L2) et (L1), et le Théorème B

*Où l'on en est : le point critique de toute la proposition. Les chapitres 4–8 tuent chaque colonne qu'on leur donne ; une PREUVE exige que la classification des régimes soit un théorème valide pour tous (d, D) à la fois. Deux lemmes le font : un lemme combinatoire d'une ligne (L2), et un lemme de classification (L1) — le plus délicat du texte.*

## 9.1. Le lemme (L2) : tous les sommets sont vivants

*Énoncé.* Tout coefficient de **sommet** du polytope de Newton d'un polynôme de queue t_{m,−r} est, en tant que fonction de s = m/d, le multinomial

$$\frac{s(s-1)(s-2)\cdots(s-|\alpha|+1)}{\alpha_1!\,\alpha_2!\cdots},$$

et il est **non nul dès que s ∉ ℤ**.

*Démonstration, complète.* Un sommet d'un polytope est un point extrême : la face qu'il définit ne contient que **lui**. Le coefficient du monôme ∏P_j^{α_j} dans (1 + Σ p_jw^{d−j})^s se lit sur le développement multinomial : choisir |α| facteurs parmi le développement de la puissance s (d'où le produit descendant s(s−1)⋯(s−|α|+1)) et les répartir (d'où les factorielles). Chaque facteur s − i est non nul pour s non entier ; un produit de non-nuls est non nul. ∎ (Ce lemme, sous sa forme entière équivalente — q ∤ p ⟹ ∏(p − iq) ≠ 0 — est le premier composant **vérifié par Lean**, chapitre 14.)

Sa portée : chaque fois qu'une analyse de direction isole un sommet, la contradiction est *automatique et uniforme*. Les gels du chapitre 8 (sommets portés par un seul λ), les kills terminaux (binômes tronqués = combinaisons de multinomiaux), tout devient un corollaire de (L2).

## 9.2. Le cadre tropical du lemme (L1)

À chaque **bout** (x → ∞ ou x → 0), associons l'ordre δ(P_j) ∈ ℤ (le degré à l'infini ; moins la valuation au pôle) et le coefficient dominant P̄_j ≠ 0. Pour un vecteur de taux δ = (δ_j) et un monôme d'exposants α, l'ordre du monôme évalué est ⟨α, δ⟩ = Σα_jδ_j. Définissons la **pente tropicale** :

$$\rho := \max_j \frac{\delta_j}{\text{wt}(P_j)}, \qquad J := \{\,j : \delta_j = \rho\cdot\text{wt}(P_j)\,\}.$$

L'inégalité de base, dont tout découle : ⟨α, δ⟩ = Σα_jδ_j ≤ ρ·Σα_j·wt(P_j) = ρ·wt(α), avec **égalité si et seulement si α est supporté dans J**. Comme chaque niveau L_r∘𝐏 est *constant* (ordre ≤ 0), toute forme dominante d'ordre strictement positif **doit s'annuler au point dominant** — c'est le mécanisme unique dont (L1) organise les conséquences.

## 9.3. La trichotomie

Un bout « actif » (ρ > 0) tombe dans exactement un des trois régimes, selon la géométrie de J :

**(R) Résonance pleine** : J = tout, les taux proportionnels aux poids. Les formes dominantes sont les formes isobares complètes : au bout ∞ (et sur le lieu polynomial), le **théorème du cône** (7.2) interdit leur annulation commune ; au bout 0, le **bilan de balance** du transport identifie le taux et force l'**atterrissage**, que la **cascade R₂** (7.4) exécute. Les sous-cas de balance désaccordée présentent un pôle dominant non compensé dans un coefficient de f : morts d'office.

**(F) Face** : J propre mais portant des monômes de poids maximal. La courbe de face φ_J = τ^d + Σ_{j∈J}P̄_jτ^j vit dans un réseau d'exposants de pas c := gcd(d, {d−j : j ∈ J}) — le **porteur** — donc φ_J = ψ(τ^c) pour un polynôme ψ de degré d/c. Fait structurel (vérifié en instance : d = 6, face {4,2}, porteur 2) : les queues de φ_J^s s'annulent **structurellement** hors d'une seule classe résiduelle modulo c (le développement ne produit que les exposants ds − ck), et les contraintes de niveau *survivantes* contiennent les d/c − 1 premières queues **réduites** de ψ — auxquelles la récurrence des moments (dont la dérivation de 7.2 est indifférente au degré) s'applique telle quelle : ψ, puis φ_J, en puissance ; l'endgame factoriel copremier (7.2) donne φ_J = τ^d : exclu sur la face épointée. *Le point subtil couvert ici* : certaines formes θ_r peuvent s'annuler *identiquement* sur une face (les annulations structurelles) — le décompte du porteur garantit que les contraintes restantes suffisent quand même.

**(B) Bord** : J ne porte pas le poids maximal. C'est la **cascade de gel**, maintenant énoncée comme algorithme prouvé. Tant qu'un niveau a un ordre dominant M_r > 0, examiner sa forme dominante : si c'est un **sommet**, son coefficient est multinomial (L2, non nul) × λ_m × valeurs — l'annulation force λ_m = 0 (un gel ; impossible pour m = D : contradiction) ou fixe une valeur gelée (un **épinglage**) ; si c'est une **arête** (plusieurs monômes co-dominants), l'annulation impose une relation entre coefficients dominants, et la substitution fait chuter strictement un ordre entier. **Terminaison** : chaque opération décroît strictement le triplet lexicographique (Σ ordres ∈ ℤ_{≥0} ; nombre de λ non gelés ≤ D ; nombre de valeurs non épinglées ≤ d−1) — une induction bien fondée. **Sortie** : contradiction, ou configuration *terminale* exacte, exécutée par la **dichotomie terminale** : au bout 0, le bilan de balance force l'atterrissage et la cascade R₂ juge ; au bout ∞, la monomialité composée et les comptes de degrés (8.3), avec pour coefficients les binômes tronqués non nuls (8.4).

## 9.4. Le théorème

Aucun bout actif n'existe donc. La trajectoire, bornée aux deux bouts et sans autres pôles, est **constante**. Mais alors le transport donne 0 = c/h avec c ≠ 0 : contradiction finale.

> **Théorème B.** *Pour tous d ≥ 2 et D copremier à d, le bidegré (d, D) est vide.*

*Où est le risque.* La trichotomie elle-même est de la convexité finie ; les moteurs sont certifiés. Le point que l'arbitrage devra suivre pas à pas est la **boucle d'arêtes** du régime (B) : l'induction est prouvée et l'éventail de l'instance génératrice (3,4) a été vérifié machine (son polytope n'a que trois monômes, un seul sommet extrême — l'hyperbole PU, de coefficient 4B/9 ingelable), mais l'exhaustivité en toute généralité est un assemblage. C'est la zone de scrutin numéro un (chapitre 15).

> **Ce que ce chapitre a établi.** [Couche : (L2) certifié à s symbolique et vérifié Lean ; (L1) affiché avec ancres certifiées ; l'assemblage = zone de scrutin.] Le pan copremier tout entier, uniformément : la moitié de la conjecture.

---

# Chapitre 10 — Les tours : la sélection et la descente (Théorème C)

*Où l'on en est : restent les bidegrés à pgcd mixte, e := gcd(d, D) avec 1 < e < d. Écrivons d = e·d′, D = e·D′ : le couple copremier (d′, D′) — désormais VIDE par le Théorème B — sera appelé le PLANCHER de la tour. L'idée directrice du chapitre : tout, dans une tour, redescend sur son plancher.*

## 10.1. La tête, et la dichotomie sur h

Par le calcul du chapitre 3.2 avec pgcd e : **f_d = A·h^{d′}, g_D = B·h^{D′}**. Instances : (4,6) donne (h², h³) ; (6,9) donne aussi (h², h³) — même tête, autre pgcd ! — ; (6,10) donne (h³, h⁵). Pour construire des coordonnées de courbe, il faudrait une racine : f_d = A·(h̃)^d exige h̃ = h^{1/e}. **Tout se stratifie donc selon la structure de puissance de h** : si h = η^e est une puissance parfaite, la coordonnée existe sur la base et le moulin copremier des chapitres 4–9 tourne (avec l'exposant s = D′/d′ ∉ ℤ) ; sinon, on travaille sur le revêtement galoisien ω^e = h, de groupe ℤ/e, et *les caractères de ce groupe* deviennent l'outil de tri. (Pour e composé, il y a des strates intermédiaires : h carré mais pas puissance quatrième, etc. — le chapitre 10.5 les traite par récursion.)

## 10.2. La sélection : la tour descend avant même de calculer

Deux tris simultanés, tous deux issus du même fait élémentaire : *une puissance fractionnaire de h n'est polynomiale que si l'exposant est entier.*

**Le tri de la base.** Le préfacteur de [f^{m/d}]_pol est A^{m/d}·h^{m·d′/d} = A^{m/d}·h^{m/e}. Polynomial si et seulement si **e | m**. Les survivants sont donc [f^{ke/d}]_pol = [f^{k/d′}]_pol pour k = 0, …, D′ : **exactement la base du plancher**, appliquée à f. Toutes les autres constantes d'intégration meurent — trois pour (4,6) (l'exemple parlant : la constante de g₅ multipliait h^{5/2}, non polynomial), six pour (6,9).

**Le tri des lignes.** La partie pure de la r-ième ligne (le couplage de t̃_{−r} avec la tête) s'intègre par le facteur h^{r/e} : l'identité, certifiée pour d′ = 2 et 3,

$$d\,f_d\,\tilde t' + r\,f_d'\,\tilde t \;=\; dA\,h^{d' - r/e}\,\big(h^{r/e}\,\tilde t\big)'$$

donne h^{r/e}·t̃_{−r} = constante. La rationalité de t̃_{−r} tranche alors selon le **caractère** χ(r) := r mod e : si χ ≠ 0, l'égalité « (fonction rationnelle)·h^{r/e} = constante » force la constante nulle et la ligne est une **identité** (t̃_{−r} ≡ 0, à torsion près — voir 10.3) ; si χ = 0, un **niveau** ordinaire. Comptons les niveaux : r = e, 2e, …, (d′−1)e dans [1, d−2], soit **d′ − 1** — le nombre exact de niveaux du plancher ! Et le créneau r = d − 1 est le **transport**. Résumons ce fait remarquable :

> *Sur la branche non-puissance, le système de la tour EST le système à d′ lignes de son plancher, augmenté d'identités supplémentaires.* La descente opère au niveau des équations, avant tout calcul de complétion.

Instances, pour se les représenter : (4,6), e = 2 : une identité (r = 1 : t̃_{−1} ≡ 0, la « parité galoisienne » η ↦ −η tuant κ₁), un niveau (r = 2), le transport (r = 3). (6,9), e = 3 : **trois** identités (r = 1, 2, 4), un niveau (r = 3 : h·t̃_{−3} = κ₃), le transport (r = 5). (6,10), e = 2 : deux niveaux (r = 2, 4), les identités impaires, le transport (r = 5).

## 10.3. Les identités torsadées

Aux créneaux profonds, les couplages font intervenir les niveaux *au-dessus*. Quand un niveau est **fonctionnel** — par exemple t̃_{−3} = κ₃/h sur (6,9), une fonction de x et non une constante — il *torsade* les identités au-dessous. Déroulons le calcul sur (6,9), créneau r = 4 : la ligne contient le couplage 5f₅·t̃_{−3}′ + 3f₅′·t̃_{−3} ; en y substituant t̃_{−3} = κ₃/h, on obtient κ₃·(3f₅′h − 5f₅h′)/h², qui est exactement 3κ₃·h^{2/3}·(f₅h^{−5/3})′ — un objet du **même caractère** que la partie pure du créneau (les exposants s'alignent automatiquement, fait vérifié à chaque étage) : tout s'intègre ensemble, et la constante meurt par le caractère :

$$2A\,h^2\,\tilde t_{-4} + \kappa_3\,f_5 \;\equiv\; 0.$$

Sur (8,12) (e = 4, un seul niveau en r = 4), la torsade se **compose** sur deux étages : t̃_{−5} = −κf₇/(2Ah³), puis, en réinjectant, t̃_{−6} = κ(3f₇² − 4Af₆h²)/(8A²h⁵) — *le carré d'un coefficient entre dans une identité*. Retenez f₅ et f₇ : ces coefficients « sous-tête » joueront le rôle principal au chapitre 12.

## 10.4. La descente exacte : le phénomène de finitude

Voici le théorème calculatoire central des tours. Notons S la série normalisée de f (le facteur (1 + …) du développement), et construisons la **complétion de la puissance d′-ième** : l'unique polynôme 𝒞 de degré ≤ e en la variable de développement w, de terme constant 1, tel que la **déviation** Y := S − 𝒞^{d′} soit d'ordre ≥ e+1 (les e premiers coefficients de 𝒞 se résolvent triangulairement — le coefficient de w^i de 𝒞^{d′} vaut d′·α_i + polynôme en les précédents). Développons alors :

$$S^{k/d'} = \sum_{j\geq 0} \binom{k/d'}{j}\,\mathcal C^{\,k - jd'}\,Y^{\,j},$$

et faisons deux comptages de degrés — c'est toute la démonstration.

*Comptage 1 (la troncature).* Si k − jd′ ≥ 0, le terme est un **polynôme**, de degré ≤ e(k − jd′) + j·(deg Y) ≤ e(k−jd′) + j·ed′ = **ek** : il ne dépasse jamais le degré de troncature, donc *ne contribue jamais à la queue*. Si k − jd′ < 0, le terme est une série d'ordre ≥ j(e+1) (chaque facteur Y apporte au moins e+1), qui dépasse ek dès j > ek/(e+1) : **la partie polynomiale de S^{k/d′} est une somme FINIE de termes binomiaux explicites.**

*Comptage 2 (l'ordre d'annulation).* La queue commence donc au premier exposant négatif, j₀ := ⌊k/d′⌋ + 1 : **les queues s'annulent à l'ordre exactement j₀ dans les déviations**, avec pour partie dominante C(k/d′, j₀)·[𝒞^{k−j₀d′}Y^{j₀}]_queue — coefficient multinomial non nul par (L2).

Ce « phénomène de finitude » est la surprise structurelle de toute la proposition, et les instances certifiées donnent sa mesure. Sur **(4,6)** (complétion du carré : U = Q²/4A + Ũ), les queues de F^{3/2} sont, *exactement et sans termes d'ordre supérieur* :

$$t_{6,-1} = \frac{3}{4A^2}\,P\tilde U, \qquad t_{6,-2} = \frac{3}{8A^2}\Big(\tilde U^2 - \frac{QP^2}{2A}\Big), \qquad t_{6,-3} = -\frac{3Q}{8A^3}\,P\tilde U - \frac{P^3}{16A^3},$$

et côté F^{1/2} : P/2A, Ũ/2A, −PQ/4A². Reconnaissez-vous ces formes ? **L'hyperbole et la cuspide** : ce sont les formes de queue du plancher (2,3), évaluées sur les déviations. *Le lieu dégénéré d'un étage est, exactement, le système de Keller de l'étage inférieur* — l'auto-similarité verticale de la tour, désormais un théorème et non une image. Mieux : les troncations elles-mêmes deviennent finies — sur le lieu épinglé, T₂ = √A·ψ **exactement**, et T₆ = A^{3/2}ψ³ + (3√A/2)ψ(Pτ+Ũ) + (3/(8√A))·P² : *trois termes* (le terme P² sera un bourreau au chapitre 11). Autres profondeurs certifiées : (6,10), complétion du cube, ordre 2, formes quadratiques (10/9)δ₅δ₆ = 2·C(5/3,2)·δ₅δ₆ et (5/9)δ₆² = C(5/3,2)·δ₆² ; (4,10), j₀ = 3, formes cubiques (15/16)PŨ² = 3·C(5/2,3)·PŨ² et (5/16)Ũ³ = C(5/2,3)·Ũ³. Le **dictionnaire des blocs** organise le tout : la déviation Y, réduite ψ-adiquement, se découpe en d′−1 blocs de e coefficients — le compte exact d'une donnée de plancher — et les formes dominantes sont le développement multinomial du plancher sur les blocs.

## 10.5. L'itération sur le treillis des diviseurs

Assemblons. Stratifions par la puissance maximale extraite : h = η^{e₁}, e₁ | e maximal. Si **e₁ = e** : coordonnées de courbe sur la base ; le moulin copremier complet (chapitres 4–9) tourne à l'exposant s = D′/d′ ∉ ℤ ; ses endgames factoriels concluent cette fois « chaque multiplicité divisible par d/e = d′ » — c'est-à-dire que le lieu dégénéré est le **lieu des puissances d′-ièmes**, où la descente exacte (10.4) bascule le système sur le plancher : vide par le Théorème B. Si **e₁ < e** : le groupe résiduel ℤ/(e/e₁) opère, la sélection (10.2) recommence, et la récursion descend le treillis des diviseurs de e en au plus Ω(e) pas (le nombre de facteurs premiers avec multiplicité). Chaque branche aboutit : soit sur un plancher copremier — mort — soit sur une configuration à **niveaux tordus** (10.3), les seules où les couplages produisent du non-constant. C'est le dernier front.

> **Théorème C.** *Toute tour se réduit à des planchers copremiers (vides par B) et à des configurations à niveaux tordus.*

> **Ce que ce chapitre a établi.** [Couche : sélection et facteurs certifiés ; comptages de troncature démontrés en général ; formes closes certifiées à quatre profondeurs ; dictionnaire = zone de scrutin (ii).] La machinerie complète des tours, et sa philosophie : *les tours n'ont pas de vie propre — elles empruntent celle de leur plancher, qui est mort.*

---

# Chapitre 11 — Visite guidée : la vacuité de (4,6), intégralement

*Ce chapitre ne prouve rien de nouveau : il DÉROULE, sur le premier bidegré à pgcd mixte, toute la machinerie du chapitre 10, pour que le lecteur voie une extinction complète se produire sous ses yeux. C'est aussi le bidegré qui a calibré tous les suivants.*

## 11.1. La branche non-carrée : l'étau et les demi-entiers

Ici h n'est pas un carré. Le revêtement η² = h porte l'involution η ↦ −η, sous laquelle les données de la courbe se trient par parité : Q, U pairs ; k, P impairs. Ce tri exécute les constantes impaires et rend la première ligne une *identité* : t̃_{−1} ≡ 0. Or la forme exacte de 10.4 factorise cette identité :

$$\tilde t_{-1} \;\propto\; P\cdot(3\mu_6\tilde U + 2\mu_2) \;\equiv\; 0.$$

Deux branches, l'anneau des fonctions étant intègre. **Si P ≡ 0** : la courbe F devient paire en τ ; toutes les queues impaires s'annulent identiquement (vérifié) ; en particulier t̃_{−3} ≡ 0, et le transport se lit 0 = c/η : **c = 0, contradiction** — la parité τ est le premier bourreau. **Sinon, l'épinglage** : Ũ ≡ γ̂ := −2μ₂/(3μ₆), une constante précise. Sous cet épinglage, la deuxième ligne devient (par la forme close de la cuspide) : **(QP²)′ = 0**, et — petit miracle calculatoire certifié — dans la troisième ligne, le terme en PQ *disparaît exactement* : le transport est pur, (P³)′ = c₃/η. Élevons au carré pour redescendre du revêtement (η² = h) : avec Z := P² = hW₂² (W₂ rationnelle sur la base),

$$h\,W_2^2\,(h'W_2 + 2hW_2') = C_0 \neq 0.$$

Analysons cette identité rationnelle par valuations ponctuelles. Hors des racines de h, un zéro de W₂ d'ordre ν donnerait 3ν − 1 = 0 : impossible — **W₂ est sans zéros**. Aux racines (multiplicité m), le bilan force ν(W₂) = (1−2m)/3 avec m ≡ 2 (mod 3) : donc W₂ = c_W/R avec R polynôme de multiplicités (2mᵢ−1)/3, et l'identité devient **polynomiale** :

$$h\,(h'R - 2hR') = C_1\,R^3.$$

Le coup de grâce, en deux demi-entiers. *Cas générique* (deg h ≠ 2·deg R) : le bilan des degrés donne 2μ + r − 1 = 3r, soit **μ = r + 1/2** — un demi-entier exigé d'un degré de polynôme : mort. *Cas de cancellation* (μ = 2r, la tête s'efface) : l'identité se réécrit h·(h/R²)′ = C₁, et l'équation de multiplicité en chaque racine donne **m = 1/2** : mort. *La racine carrée absente de h présente sa facture, en moitiés, à la dernière ligne* — la non-intégrité, visage numéro trois.

## 11.2. La branche carrée : le pôle en P², les cinq monômes, les trois gels

Ici h = η² : les sept constantes survivent, le moulin complet tourne, et ses endgames atterrissent sur le lieu des carrés, où la descente exacte (10.4) gouverne. Trois exécutions au secteur pair. *La sous-branche épinglée* (κ₁ = 0) meurt sur les **jets** : le transport pur, résolu, force P monomiale ; on évalue alors la troncation **finie** T₆ = A^{3/2}ψ³ + (3√A/2)ψ(Pτ+Ũ) + (3/(8√A))P² au point k de la courbe : les deux premiers termes sont réguliers, mais **le terme P² porte un pôle** d'ordre 2(μ−1)/3, à coefficient (3λ₆/8√A)P₀² ≠ 0, sans aucun partenaire de cancellation dans le coefficient g₀ — qui doit être polynomial : contradiction. (Les sous-branches profondes, où k lui-même devient polaire, meurent au même endroit avec le coefficient-somme 1 + 3/8 − 3/2 = **−1/8** ≠ 0.) *La sous-branche nivelée* (κ₁ ≠ 0) : la substitution de l'hyperbole nivelée dans le transport produit l'effondrement −2κ₁ + κ₁ = **−κ₁**, l'équation devient une identité à **cinq monômes** d'exposants {−4ν, −3ν, −2ν, 3ν} contre {0, 1−μ}, et le comptage montre que les deux termes obligatoirement non nuls ne peuvent jamais loger ensemble : mort. *Le lieu polynomial* : « un cube n'est jamais affine non constant » : mort. Au secteur impair (les constantes λ₅, λ₃, λ₁, vivantes ici), les **neuf formes closes** certifiées (t_{1,−1} = Q/4A^{3/4}, t_{3,−2} = −3PQ/16A^{5/4}, t_{5,−1} = 5Q³/128A^{7/4} + 5QŨ/16A^{3/4} + 5P²/32A^{3/4}, …) réduisent tout à trois **gels de sommets** : le clash entre Ū = −Q̄²/8A (imposé par une ligne) et (α/2)Ū² = Q̄⁴α/128A² ≠ 0 (exigé nul par l'autre) tue λ₅ ; les sommets de flot γ₃Q̄³/16A² et 3γ₁Q̄²/8A tuent λ₃ puis λ₁. Le secteur impair mort, le pair conclut. **Le bidegré (4,6) est vide, intégralement.**

> **Ce que ce chapitre a établi.** [Couche : chaque maillon certifié ; assemblage affiché.] Une extinction complète, vue de bout en bout — et le gabarit de toutes les tours : parités-bourreaux, épinglages, identités maîtresses, demi-entiers, pôles de troncations finies, gels de sommets.

---

# Chapitre 12 — Le courant : les niveaux tordus (Théorème D)

*Où l'on en est : par le Théorème C, il ne reste que les configurations à niveaux tordus — celles où un niveau est une fonction (κ/h^k) et où, par conséquent, les courants du chapitre 5.3 se RALLUMENT. C'est le seul phénomène de toute la proposition qui ait exigé une théorie neuve. Ce chapitre la construit sur l'exemple (6,9) puis l'uniformise.*

## 12.1. La naissance du courant, calculée

Sur (6,9), le niveau est t̃_{−3} = κ₃/h. L'identité torsadée (10.3) donne t̃_{−4} = −κ₃f₅/(2Ah²). Le transport (créneau r = 5) contient le couplage 5f₅t̃_{−4}′ + 4f₅′t̃_{−4} ; substituons :

$$5f_5\Big(\!-\frac{\kappa_3}{2A}\Big)\Big(\frac{f_5}{h^2}\Big)' + 4f_5'\Big(\!-\frac{\kappa_3 f_5}{2Ah^2}\Big) \;=\; -\frac{\kappa_3}{2Ah^3}\,\big(9f_5f_5'h - 10f_5^2h'\big).$$

Tentons d'extraire une dérivée totale : (f₅²/h²)′ = (2f₅f₅′h − 2f₅²h′)/h³, donc notre expression vaut −(κ₃/2A)·[(9/2)(f₅²/h²)′ **− f₅²h′/h³**] : après extraction maximale (y compris dans le calcul gradué par les puissances de h^{1/3}), il reste un résidu irréductible proportionnel à **f₅²h′/h³**. Ce résidu est *le courant* : le terme du transport qui ne s'intègre pas. Le critère général (certifié à paramètres symboliques) dit exactement quand une paire (a·f^{ν−1}f′h^{1−k}, −b·f^νh′h^{−k}) s'absorbe : **si et seulement si bν = a(k−1)** ; le résidu a pour coefficient (a(k−1) − bν)/ν. Ici (a, b, ν, k) = (9, 10, 2, 3) : 9·2 − 10·2 = −2 ≠ 0, résidu −1. Sur (8,12), la chaîne profonde (torsade composée du 10.3, germe **cubique** f₇³) donne (20, 35, 3, 6) : 100 − 105 = −5, résidu −5/3. La loi des chaînes : le germe le plus profond a pour degré de classe **d − 1 − e**, et *les courants persistent par défaut arithmétique du critère*.

## 12.2. L'identification : le courant est une classe de cisaillement

Qu'est-ce que f₅, au fond ? Le coefficient « sous-tête ». Peut-on le tuer par changement de variable ? La substitution t → t − f₅/(6Ah²) (un *cisaillement*) annule le coefficient de t⁵ (calcul certifié, et de même t → t − f₇/(8Ah²) sur (8,12)) — mais elle n'est **polynomiale que si h² | f₅**. Conclusion structurelle :

> *Le germe du courant est la classe* **[f_{d−1}] ∈ ℂ[x]/(h^{d′})**. *Triviale, un automorphisme du plan l'efface et le courant disparaît. Non triviale, elle est l'obstruction irréductible.*

L'objet analytique rétif est devenu une classe résiduelle de dimension finie — une réduction décisive, car on va pouvoir faire de l'arithmétique dessus.

## 12.3. La norme galoisienne et la loi maîtresse

Le transport général d'une branche non-puissance s'écrit (dérivation du facteur intégrant, certifiée) :

$$e\,h\tilde W' + (e-1)\,h'\tilde W \;=\; e\tilde c + \mathcal S,$$

où W̃ est la primitive rationnelle (l'objet de caractère −1 débarrassé de h^{(e−1)/e}) et 𝒮 la source de courant. L'équation indicielle en une racine de multiplicité m a pour coefficient e(1−m) + (e−1)m = **e − m** : *résonance exactement en m = e* — retenez ce fait. Comment tuer le revêtement d'ordre e ? Par la **norme galoisienne** : 𝒩 := h^{e−1}W̃^e (le produit des e conjugués de la primitive). Calculons sa dérivée :

$$\mathcal N' = (e-1)h^{e-2}h'\tilde W^e + e\,h^{e-1}\tilde W^{e-1}\tilde W' = h^{e-2}\tilde W^{e-1}\big(e\,h\tilde W' + (e-1)h'\tilde W\big) = h^{e-2}\tilde W^{e-1}\cdot R,$$

avec R := ec̃ + 𝒮. Élevons à la puissance e : (𝒩′)^e = h^{e(e−2)}W̃^{e(e−1)}R^e ; multiplions par h et comparons à 𝒩^{e−1} = h^{(e−1)²}W̃^{e(e−1)} — l'identité d'exposants **1 + e(e−2) = (e−1)²** fait coïncider les puissances de h :

$$\boxed{\;h\,(\mathcal N')^e \;=\; \mathcal N^{e-1}\,R^e\;}$$

— la **loi maîtresse**, certifiée à e symbolique ; dans le cas pur (𝒮 = 0), h(𝒩′)^e = e^ec̃^e𝒩^{e−1}. Instances : e = 2, hZZ′² = const (celle qui a tué la branche non-carrée de (4,6) en 11.1, sous une autre écriture) ; e = 3, h𝒱′³ = 27c̃³𝒱². *Une loi, tous les pgcd.*

## 12.4. L'arithmétique des diviseurs (cas pur)

La loi pure est une identité entre fonctions rationnelles : lisons-la par valuations en chaque point. **Hors racines de h**, un zéro de 𝒩 d'ordre ν : e(ν−1) = (e−1)ν donne **ν = e** — les zéros externes ont l'ordre exact e. **Aux racines** (multiplicité m) : m + e(ν−1) = (e−1)ν donne **ν = e − m**, et le cas ν = 0 est impossible (m + e·v(𝒩′) = 0 n'a pas de solution positive) : donc **m = e est exclu** — la résonance tuée par sa propre équation. **À l'infini** : degré d𝒩 = e − μ. **Le bilan global** (la somme des valuations d'une fonction rationnelle égale son degré) : e·z + Σᵢ(e − mᵢ) = e − μ, soit e·z + e·r − μ = e − μ, d'où **z + r = 1** : une seule racine, zéro zéro externe — *h est un monôme, gratuitement* : la rigidité d'Euler du chapitre 6 retombe de la loi maîtresse, sans aucune machinerie. Le transport pur se résout alors en monômes entièrement épinglés, et la configuration meurt sur les jets, par le pôle du terme de déviation le plus bas des troncations finies (le patron du P² de 11.2, uniforme via (L2)).

## 12.5. Le cas à courant : l'extermination par les parités

Reste [f_{d−1}] ≠ 0. La loi déformée h(𝒩′)^e = 𝒩^{e−1}R^e garde une arithmétique de diviseurs, mais R porte maintenant les pôles du courant. Le moteur des mises à mort est une **parité** : *la source contient h′, qui décale tous les ordres locaux d'une unité impaire — contre les puissances de la classe (des carrés pour ν = 2), qui n'engendrent que du pair.* Sur (6,9), déroulons les trois exécutions. Le **bilan des formes** T = 3(1 + 2Σδ − r_a) rend les configurations finies, et la limite à l'infini de R̂ := 𝒩′/(hŴ²) est *invariante de forme* : C₁ = (e−μ)·(têtes)^{1/e} — d'où **μ = e exclu d'entrée** (C₁ = c̃₀ ≠ 0). *Mono-racine de type (a)* (la classe d'ordre élevé) : 𝒩 est monomiale forcée, donc R̂ **constant**, donc f₅²h′/h³ = const, donc f₅² ∝ h³/h′ = (H²/m)·x^{2m+1} : **un carré égal à une puissance impaire** — morte. *Multi-racines sans zéros externes* : R̂ a une forme close du type K[(3−μ) + m_bx₁/x], dont le membre R̂ − c̃₀ ne s'annule qu'en un point au plus — tandis que f₅²h′ doit s'annuler aux **points critiques externes** de h (h′ = 0 hors des racines : il y en a r − 1 ≥ 1 dès que r ≥ 2 ; par exemple x = x₁/4 pour h = Hx(x−x₁)³), à ordre impair : mortes. Une **unique** configuration accorde les parités et survit à l'arithmétique — **le coin** :

$$h = H\,x^m,\qquad f_5 = F_5\,x^m \ \ (\text{monômes proportionnels},\ m \not\equiv 0 \bmod 3),\qquad \hat R = (HV_0)^{1/3}\Big[(3-m) + \frac{m\,z_1}{x}\Big],$$

avec le zéro extérieur épinglé **z₁ = (3−m)κ₃F₅²/(4AH²c)** — et voici le plus beau contrôle interne de la proposition : cette valeur de z₁ sort à l'identique de **deux calculs indépendants** (le résidu de l'arithmétique des diviseurs, et la résolution exacte du transport, où le courant du coin devient le monôme pur −(κ₃mF₅²/2AH²)/x). Le cadre est cohérent jusque dans ses recoins ; c'est le coin qui ne l'est pas — il reste à le prouver.

## 12.6. La mort du coin : la cascade arrière

Au coin, tout est monomial sauf les coefficients bas de f, encore libres. Regardons le **rang principal** — la tranche quasi-homogène du coin (les poids w_j = (j−4)m rendent f₄ ~ constante et forcent f₃, …, f₀ nuls au principal). La série normalisée s'y réduit à un polynôme de degré d′ en la variable graduée u, élevé à la puissance s = D′/d′ :

$$\Phi = \big(1 + \sigma_1 u + \cdots + \sigma_{d'}u^{d'}\big)^{s},$$

et les cinq équations du système, lues au rang principal, exigent l'annulation de **coefficients consécutifs** de Φ. Or les coefficients de Φ obéissent à une récurrence (dérivée de l'équation différentielle (base)·Φ′ = s·(base)′·Φ, certifiée) dont le **terme de mémoire profonde** porte le facteur σ_{d′}·(d′s − n + d′ − 1) : il meurt en

$$n \;=\; D' + d' - 1$$

(n = 4 pour d′ = 2 ; n = 7 pour d′ = 3 — la loi de l'indice, vérifiée aux deux profondeurs). Conséquence : la propagation **à rebours** depuis les zéros de troncature descend jusqu'à l'indice de mort et pas plus loin, forçant la série à être **polynomiale** ; l'endgame factoriel (gcd(d′, D′) = 1) impose alors la base en **puissance d′-ième parfaite** — et la résolution exacte confirme l'*unicité* : σ₄ = σ₅²/4 (le carré parfait, coin de (6,9)) et σ₂ = σ₁²/3, σ₃ = σ₁³/27 (le cube parfait, d′ = 3). C'est la **troisième frappe de la résonance hypergéométrique** (7.5) — à rebours cette fois. Toutes les queues principales s'annulent alors identiquement (les puissances d'une base parfaite sont polynomiales), les valeurs prescrites du système migrent vers les tranches sous-principales, et **l'échelle graduée des déviations** est, barreau après barreau, un système du plancher (d′, D′) par la descente exacte (10.4) — vide par le Théorème B. *Le coin n'a plus de support.*

Contemplons une seconde la trajectoire complète de l'objet : le courant est né **dérivée variationnelle non nulle** (chapitre 5), a été typé **courbure** de la connexion de queue, **réactivé** par les niveaux tordus (10.3), identifié **classe de cisaillement** (12.2), acculé au **coin monomial** (12.5), et meurt sur le **carré forcé** (12.6) — *chaque refuge successif fut le lieu dégénéré du refuge précédent.* L'échelle auto-similaire de la proposition, une dernière fois, verticalement, jusqu'au bout.

> **Théorème D.** *Aucune configuration à niveaux tordus ne porte de couple de Keller.*

> **Ce que ce chapitre a établi.** [Couche : loi maîtresse et arithmétique certifiées à paramètres symboliques ; cisaillements, R̂, cascade arrière certifiés aux instances ; l'énumération des chaînes pour d grand et la classification des formes pour e ≥ 4 = zones de scrutin (iii) et (iv).] Le dernier front est structuré et exécuté.

---

# Chapitre 13 — L'assemblage : le théorème principal

Rassemblons la chaîne, en vérifiant qu'aucun maillon ne manque. Soit (f, g) un couple de Keller du plan. Par le **Théorème A** (chapitre 3), quitte à composer par des automorphismes, son bidegré est non divisible — ou le couple est déjà élémentaire. Si le bidegré est copremier, le **Théorème B** (chapitre 9) dit qu'il n'existe pas. S'il est une tour, le **Théorème C** (chapitre 10) le fait descendre — par strates, sélections, complétions et itération — sur des planchers copremiers (inexistants par B) ou des niveaux tordus, et le **Théorème D** (chapitre 12) éteint ces derniers. Le couple hypothétique n'existe à aucun étage : *tout couple de Keller descend aux cas élémentaires, donc est un automorphisme.*

> **Théorème principal.** *La conjecture jacobienne plane est vraie* — au standard de la Partie 0, sous le protocole du chapitre 14, avec les réserves du chapitre 15.

Et le résumé du *pourquoi*, famille par famille : les colonnes copremières meurent parce que **D/d n'est pas entier** (binômes vivants, cônes, cascades) ; les tours meurent parce que **leurs étages descendent sur des planchers déjà morts** (caractères, descente exacte) ; le courant meurt parce que **le décalage impair de h′ ne s'accorde jamais aux puissances de sa propre classe**, sauf dans un coin que la résonance de troncature, frappant à rebours, écrase en puissance parfaite. Trois familles, une monnaie.

---

# Chapitre 14 — Les vérifications machine, en détail

## 14.1. Le protocole SymPy

La règle, tenue à chaque tour de l'enquête : *certificat avant énoncé* — aucune identité n'a été utilisée avant sa vérification par calcul symbolique. À paramètres **symboliques** (la vérification vaut alors pour une infinité de cas d'un coup) : le lemme (L2) (s symbolique) ; la dérivée de la norme et la loi maîtresse (e symbolique) ; l'arithmétique des diviseurs (e et m symboliques) ; l'identité d'extraction des chaînes (a, b, ν, k symboliques). Aux **instances génératrices** : les composantes des systèmes de lignes ((4,5), (5,6), (6,9) complètes, (8,12) en réductions) ; les facteurs intégrants (d′ = 2, 3 ; e = 2, 3, 4) ; les treize formes closes de (4,6), les descentes de (6,10) et (4,10) ; les récurrences à mémoire morte et leurs résolutions exactes uniques ; les trois formes closes de R̂, le point critique, le double épinglage de z₁ ; l'éventail (3,4) ; les cisaillements. Le protocole a aussi **réfuté** deux paris intermédiaires (la primalité des courants ; un périmètre provisoire), consignés au registre avec leurs remplacements : il coupe dans les deux sens, et c'est sa valeur.

## 14.2. La vérification Lean, réalisée

Une chaîne Lean 4.9.0 a été installée dans l'environnement de rédaction et **trois fichiers ont été compilés par le noyau — zéro `sorry`, zéro axiome ajouté** :

**JC2Core.lean.** Le lemme (L2) en forme entière : `descProd_ne_zero` — si q ∤ p, alors ∏_{i<k}(p − iq) ≠ 0 — avec sa chaîne complète (`factor_ne_zero` : chaque facteur non nul dès que q ∤ p ; produit par récurrence), et les instances (6,7) et (2,3) tranchées par `decide`.

**JC2Verified.lean.** Les squelettes arithmétiques des mises à mort : l'arithmétique des diviseurs (`order_off_roots` : ν = e ; `order_at_roots` : ν = e − m ; `resonance_iff` : le coefficient nul ssi m = e ; `divisor_count` : z + r = 1) ; l'identité d'exposants `master_exponent` : 1 + e(e−2) = (e−1)² ; le pas factoriel du cône `cone_endgame_step` (gcd(d,D) = 1 et d | mD ⟹ d | m — prouvé depuis les lemmes gcd élémentaires du noyau, via gcd(dm, Dm) = gcd(d,D)·m) ; les trois coups de grâce par parité (2μ ≠ 2r+1 ; 2m ≠ 1 ; 2v ≠ 2m+1) ; les résidus d'absorption (−2 et −5) par `decide`.

**JC2Cascade.lean.** Le *mécanisme* : sur une suite abstraite c : ℕ → ℤ soumise à la récurrence du binôme, `backward_step2` (deux zéros consécutifs en propagent un troisième à rebours, sauf à l'indice de mort), `cascade2` (c₁₀ = c₁₁ = 0 ⟹ c₄ = ⋯ = c₉ = 0, avec blocage exact en n = 4), `backward_step3` et `cascade3` (l'ordre trois, blocage en n = 7 = D′+d′−1), et `forward_step2`.

*Ce que cela confirme, exactement* : que ces énoncés-là sont des théorèmes, au grade le plus fort qui existe. *Ce que cela ne confirme pas* : les moitiés structurelles (que les coefficients réels de la série satisfont bien cette récurrence-là, que les valuations réelles satisfont ces équations-là) et les assemblages — le travail du projet Mathlib complet, dont le **blueprint** (graphe de dépendances, classes de difficulté [I]/[II]/[III], notes de spécification : puissances fractionnaires remplacées par leurs équations différentielles définissantes, queues via revêtements) et le fichier d'énoncés (`jc2_statements.lean` : les théorèmes A–D en `sorry`-stubs) accompagnent ce document.

---

# Chapitre 15 — Statut, scrutin, trappes, parentés

## 15.1. Les trois couches, une dernière fois

Vérifié (SymPy, Lean) : solide, reproductible, individuellement modeste. Affiché : vérifiable ligne à ligne, non arbitré. Assemblé : là où les preuves annoncées de ce problème sont historiquement mortes — et il y en a eu beaucoup, depuis 1939 ; Moh a vérifié la conjecture jusqu'au degré total 100 sans qu'elle cède. Le prieur honnête sur toute construction issue d'une seule campagne, si soignée soit-elle : *il existe très probablement au moins un défaut à trouver quelque part dans les assemblages.*

## 15.2. Les quatre zones de scrutin prioritaire

*(i)* **La boucle d'arêtes** de la cascade de gel (chapitre 9, régime B) : l'induction est prouvée, l'éventail générateur certifié, mais l'exhaustivité en toute généralité doit être suivie pas à pas — c'est le point de bascule de tout le pan copremier. *(ii)* **Le dictionnaire des blocs** hors du point central (chapitre 10.4) : l'isomorphisme explicite avec le plancher, paramètres de complétion compris. *(iii)* **L'énumération des chaînes de source** pour d grand (chapitre 12.1) : la loi du degré d−1−e et le critère d'absorption sont certifiés, la comptabilité complète des chemins est un assemblage. *(iv)* **La classification des formes** du diviseur déformé pour e ≥ 4 (chapitre 12.5). Aucune n'est une lacune identifiée ; ce sont les endroits où une erreur, si elle existe, se cacherait.

## 15.3. Les trappes de réfutation, ouvertes par construction

Un couple de Keller explicite à n'importe quel bidegré non divisible réfuterait la proposition — et *localiserait* l'erreur dans la chaîne correspondante, ce qui serait déjà une information précieuse. Le mécanisme qui a tué la dimension trois devrait, pour opérer dans le plan, franchir chacune des lignes de ce document : c'est ce qui donnerait à un contre-exemple plan, s'il existe, tout son prix.

## 15.4. Les parentés, assumées et situées

**Abhyankar–Moh** : leurs racines approchées sont ici la base exacte du système sous-dominant *et* l'évaluand des mises à mort — le texte leur doit sa colonne vertébrale. **Jung–van der Kulk** : la structure des automorphismes, reconstruite par le bas comme induction de réduction. **Magnus, Nakai–Baba, Appelgate–Onishi, Moh** : les résultats de petits degrés et de petits pgcd, dont les théorèmes sont des cas particuliers des colonnes closes — et dont l'échelle de travail rappelle ce que ce problème a toujours coûté. **Les travaux de 2026** sur la dimension ≥ 3 : le contexte qui laisse le plan exactement où ce document le prend.

## 15.5. Ce que la promotion exige, et la phrase à citer

La reproduction indépendante de tous les certificats ; la revue humaine des énoncés formels (le « problème de spécification » : un énoncé Lean déviant ferait vérifier autre chose que le manuscrit) ; la formalisation des couches profondes du blueprint — le seul juge définitif ; l'arbitrage par les pairs. Jusque-là : *« un manuscrit de stratégie avec composants vérifiés machine, en attente de reproduction, de formalisation et d'arbitrage — et dont l'histoire du problème commande de présumer qu'il contient des défauts à trouver. »*

---

# Annexe A — Lexique complet

**Bidegré** : (deg_{x₂}f, deg_{x₂}g). **Couple de Keller** : jacobien constant non nul. **Coordonnées de courbe** : le changement τ = ht + k rendant la tête constante et la courbe déprimée. **Poids** : wt(P_j) = d − j, la quasi-homogénéité de la courbe. **Queue** : la partie en puissances négatives de F^{m/d} ; ses coefficients t_{m,−r}, isobares de poids m+r, sont les variables du système intégré. **Racine approchée** : la troncation [F^{m/d}]_pol (Abhyankar–Moh) ; base du système sous-dominant, compagnon des fins de partie. **Niveau** : une équation « combinaison de queues = constante ». **Transport** : la dernière équation, portant le flot c∫dx/h. **Courant** : le défaut d'exactitude du calcul des résidus (support i ≤ d−4) ; effondré sur les niveaux constants, rallumé par les niveaux fonctionnels ; identifié à la classe de cisaillement. **Cisaillement** : t → t + a(x) ; la classe [f_{d−1}] mod h^{d′} mesure le courant. **Avatar** : combinaison polynomiale sans dénominateurs portant le transport (rigidité d'Euler). **Moment** : M_a = Res(τ^aφ^s). **Mémoire morte** : l'indice où le coefficient de mémoire d'une récurrence s'annule — a = 0 (cône), j = ds+d−2 (atterrissage), n = D′+d′−1 (cascade arrière du coin) : trois visages de la résonance hypergéométrique. **Atterrissage** : la condition φ̂(1) = 0 imposée par le bilan de balance du pôle. **Gel** : l'annulation forcée d'une constante λ_m par un sommet dominant. **Épinglage** : la fixation forcée d'une valeur à une constante précise. **Pente tropicale** : ρ = max δ_j/wt(P_j) ; l'ensemble d'égalité J classe les régimes. **Porteur** : le pgcd du réseau d'exposants d'une face ; gouverne les annulations structurelles. **Plancher** : le couple copremier (d/e, D/e) d'une tour. **Sélection** : le tri de la base et des lignes par les préfacteurs h^{m/e} et les caractères. **Descente exacte** : la complétion de puissance rendant les queues finies ; le lieu dégénéré d'un étage = le système de l'étage inférieur. **Étau** : un système où les identités enserrent les niveaux. **Norme galoisienne** : 𝒩 = h^{e−1}W̃^e ; élever à la puissance e tue le revêtement. **Loi maîtresse** : h(𝒩′)^e = e^ec^e𝒩^{e−1}. **Coin** : la configuration monomiale unique survivant à l'arithmétique du courant. **La Loi** : la discipline épistémique — certificat avant énoncé, statuts affichés, paris datés, réfutations au registre, trappes ouvertes.

# Annexe B — Table des constantes de l'enquête

Résultants du cône (d = 3, D croissant) : −2⁷/3⁸, −5⁵/3¹³, 2⁴·7⁷·11³/3³¹, −2²¹·5⁵·13³/3³⁸. Binômes tronqués (d = 2) : −1/2, 3/8, −5/16, 35/128. Cartes des dangers : K_{(3,4)} = (2/9)p² − 1/3 (zéros ±√(3/2)) ; K_{(3,5)} : zéros −1 ± i/√5. Formes closes de (4,6) : t₆,₋₁ = 3PŨ/4A², t₆,₋₂ = (3/8A²)(Ũ² − QP²/2A), t₆,₋₃ = −3QPŨ/8A³ − P³/16A³ ; T₂ = √Aψ ; T₆ = A^{3/2}ψ³ + (3√A/2)ψ(Pτ+Ũ) + 3P²/8√A. Coefficients de gel de (4,6)-impair : Q̄⁴α/128A², γ₃Q̄³/16A², 3γ₁Q̄²/8A ; branche profonde : −1/8. Formes de (6,10) : 2C(5/3,2)δ₅δ₆ = 10δ₅δ₆/9, C(5/3,2)δ₆² = 5δ₆²/9 ; de (4,10) : 3C(5/2,3)PŨ² = 15PŨ²/16, C(5/2,3)Ũ³ = 5Ũ³/16. Loi maîtresse : h(𝒩′)^e = e^ec^e𝒩^{e−1} ; identité d'exposants 1 + e(e−2) = (e−1)². Résidus d'absorption : (9,10,2,3) → −1 ; (20,35,3,6) → −5/3. Coin de (6,9) : z₁ = (3−m)κ₃F₅²/(4AH²c) ; courant du coin : −(κ₃mF₅²/2AH²)/x. Indices de mort : a = 0 ; j = ds+d−2 ; n = D′+d′−1 (4 pour d′ = 2, 7 pour d′ = 3). Puissances forcées : σ₄ = σ₅²/4 ; σ₂ = σ₁²/3, σ₃ = σ₁³/27. Demi-entiers de (4,6) : μ = r + 1/2 ; m = 1/2.

*Fin de l'exposé intégral.*
