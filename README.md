# A non-virtually-free group with decidable domino problem

**Wentao Li and GPT-6.2 Astra (OpenAI)** · December 2026

[Paper (PDF)](paper/domino.pdf) · [Lean theorem](Solution.lean) · [Decision algorithm](SolvedProblems/BallierSteinDomino.lean#L30-L33) · [Verification notes](paper/verification.md)

[![Palomar registration](https://data.palomar-registry.org/badges/PALOMAR-2026-12-09-000046.svg)](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-09-000046) · [1 named theorem in v1](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-09-000046&version=1) · [Source `5f3ce24`](https://github.com/VictorLiwentao/ballier-stein-domino/tree/5f3ce24677e0e795e9d90960bc385214322f0c6f) · Statement dependencies: Mathlib only

Can an algorithm decide whether local coloring rules admit a tiling of an entire Cayley graph? Ballier and Stein conjectured that, among finitely generated groups, this is possible exactly for groups with a free subgroup of finite index. We construct a group on two generators for which a single algorithm decides every finite domino input. The group contains finite subgroups of arbitrarily large order, which rules out a free subgroup of finite index. [Original conjecture](https://doi.org/10.4171/GGD/439)

The construction gives more information when the algorithm answers yes. Every nonempty subshift of finite type on this group has a legal coloring pulled back from a finite quotient. The proof constructs the group in stages and preserves the chosen quotient each time it finds such a coloring. [Construction and Theorem 1](SolvedProblems/BallierSteinDomino.lean)

The December 10 manuscript proves that every finite quotient of the group factors through a retained quotient $Q_i$, so their inverse limit is its profinite completion. This corollary has a written proof and lies outside the registered Lean statement. [Revised PDF](paper/domino.pdf) · [Lean scope](paper/verification.md#profinite-completion-and-lean-scope)

## Verify the proof

Install [Lean via elan](https://lean-lang.org/install/). From the repository root, run:

```sh
lake exe cache get
lake build
lake env lean verification/BallierSteinExamples.lean
lake comparator
```

The project pins Lean and Mathlib to **4.35.0**. The examples exercise the executable decider and audit the axioms of every declaration in the BallierStein namespace. The allowed axioms are `propext`, `Classical.choice`, and `Quot.sound`. The sandboxed Comparator command requires Linux with working `bubblewrap`. For a fresh Lean kernel replay of the main theorem and its imports, run `lake env leanchecker --fresh Solution`.

## Palomar statement

[PALOMAR-2026-12-09-000046, version 1](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-09-000046&version=1) covers [`BallierStein.counterexample`](https://github.com/VictorLiwentao/ballier-stein-domino/blob/5f3ce24677e0e795e9d90960bc385214322f0c6f/Solution.lean) and the executable decision function.

The [Challenge](Challenge.lean) defines legal tilings directly from words in the signed generators. Its two placeholders ask for an executable decision function and a proof that it works for every input on one group with no finite-index free subgroup. The [Solution](Solution.lean) supplies the group and discharges each clause. Comparator also checks the named [implementation of the decision function](SolvedProblems/BallierSteinDomino.lean#L30-L33). The finite-quotient conclusion ranges over arbitrary finite alphabets and finite patterns on group elements. [Comparator configuration](comparator.json) · [Formalization metadata](formalization.yaml)

## Citation and provenance

Wentao Li and GPT-6.2 Astra (OpenAI), *A non-virtually-free group with decidable domino problem*, 2026. Original draft December 7, revised December 10. [LaTeX source](paper/domino.tex) · [Citation metadata](CITATION.cff)

This standalone release builds on the [December 8 manuscript](https://github.com/VictorLiwentao/math/tree/3b3cca6356f51832264f663ea52b8fe54e1a5f22/docs/research-notes/ballier-stein-domino) and the [original Lean development](https://github.com/VictorLiwentao/math/commit/2d273288f3194fd335d2215849f122bb6d6918c1). [Wentao Li’s research catalogue](https://github.com/VictorLiwentao/math)
