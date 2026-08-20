# JC2 Bidegree-Extinction Project
### A strategy manuscript for the plane Jacobian conjecture, with kernel-checked components and a formalization blueprint

## What this is — and what it is not

This repository contains a **proposed proof strategy** for the plane Jacobian conjecture (JC₂): a complete reduction-and-extinction program organized by x₂-bidegree, in which every impossibility is ultimately paid in a single currency — the non-integrality of s = D/d. **It is not a claimed theorem.** Every algebraic identity in the manuscript has been machine-certified (symbolic computation, with symbolic parameters wherever the structure allows), and a selection of arithmetic and dynamical components has been verified by the Lean 4 kernel (zero `sorry`, zero added axioms). The *assemblies* — the exhaustiveness claims, the local-to-uniform passages — are **not** verified, and the manuscript names its own four highest-risk zones, which map precisely onto the historical failure points of the problem (Moh's degree-by-degree closure, Zhang's reliance on an unverified lemma, the Bass–Connell–Wright off-central dictionary, Segre's implicit classifications, Dean's assembly flaw invisible to 100 hours of expert review). Given the history of this problem since 1939, the default presumption should be that a flaw exists somewhere in the assemblies until independent reproduction, formalization and refereeing say otherwise.

## Repository layout

`lean/verified/` — four files that compile under the bare Lean 4 kernel (no Mathlib, no `sorry`): `JC2Core.lean` (the multinomial vertex lemma in integer form), `JC2Verified.lean` (the divisor arithmetic of the master law, the resonance m = e, the count z + r = 1, the coprime UFD step, the parity kills, absorption residues), `JC2Cascade.lean` (the dead-memory backward/forward cascade mechanism, with the exact blocking indices n = D′+d′−1), `JC2ZoneI.lean` (the termination measure of the freeze cascade: lexicographic well-foundedness and the no-infinite-run theorem). Paste any of them into live.lean-lang.org to re-verify in seconds; `JC2_Tout.lean` is the single-file merge of the first three.

`lean/statements/` — `jc2_statements.lean`: formal statements of the main theorem and Theorems A–D as `sorry`-stubs. **These need human specification review before any proving** (a deviating formal statement would verify the wrong thing).

`blueprint/` — the formalization blueprint: dependency graph, difficulty classes [I]/[II]/[III], specification notes (fractional powers replaced by their defining ODEs; tails via coverings; one order theory for both ends).

`docs/` — the manuscripts (French): the full step-by-step exposition, the arbitration manuscript (Theorems A–D with numbered lemmas), the uniformization pieces (L1: end classification; T1: iterated descent; T2: uniform current), and the investigation ledger.

## What is being asked of readers

Two things, in order. **(1) Specification review**: do the formal statements in `lean/statements/` say what the manuscript means? **(2) Infrastructure interest**: the instantiation of zone (i) needs a small tropical layer over Mathlib (Newton supports as `Finset` of exponent vectors, the dominant-slice argmax, a unified order theory at both ends) and queue coefficients via defining ODEs. Contributors can pick nodes from the blueprint independently; every node closed is definitively closed.

## Provenance and method

The strategy was developed in an extended human–AI collaboration (Anthropic's Claude), under a strict protocol: every identity machine-certified *before* being used; two intermediate conjectures were refuted by the certificates and are recorded as such; refutation traps are kept open by design (an explicit Keller pair at any non-divisible bidegree would falsify the corresponding chain and localize the error). The Lean files above were compiled during the sessions and independently re-verified by the repository owner via the Lean web editor.

## Status line to cite

*"A strategy manuscript with machine-certified components, awaiting reproduction, formalization and refereeing — and whose problem's history commands the presumption that flaws remain to be found."*

