# A non-virtually-free group with decidable domino problem

**Wentao Li and GPT-6.2 Astra (OpenAI)** · December 2026

[Paper (PDF)](paper/domino.pdf) · [LaTeX](paper/domino.tex) · [Version history](#version-history) · [Lean theorem](Solution.lean) · [Decision algorithm](SolvedProblems/BallierSteinDomino.lean#L30-L33) · [Verification notes](paper/verification.md)

[![Palomar registration](https://data.palomar-registry.org/badges/PALOMAR-2026-12-09-000046.svg)](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-09-000046) · [1 named theorem in v1](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-09-000046&version=1) · [Source `5f3ce24`](https://github.com/VictorLiwentao/ballier-stein-domino/tree/5f3ce24677e0e795e9d90960bc385214322f0c6f) · Statement dependencies: Mathlib only

Can an algorithm decide whether local coloring rules admit a tiling of an entire Cayley graph? Ballier and Stein conjectured that, among finitely generated groups, this is possible exactly for groups with a free subgroup of finite index. We construct a group on two generators for which a single algorithm decides every finite domino input. The group contains finite subgroups of arbitrarily large order, which rules out a free subgroup of finite index. [Original conjecture](https://doi.org/10.4171/GGD/439)

The construction gives more information when the algorithm answers yes. Every nonempty subshift of finite type on this group has a legal coloring pulled back from a finite quotient. The proof constructs the group in stages and preserves the chosen quotient each time it finds such a coloring. [Construction and Theorem 1](SolvedProblems/BallierSteinDomino.lean)

The retained quotients $Q_i$ recover the full profinite completion of the group. Section 5 gives the written proof and derives consequences for aperiodicity and periodic rigidity. The Palomar registration covers Theorem 1. Section 5 is outside its scope. [Lean scope](paper/verification.md#profinite-completion-and-lean-scope)

## Version history

| Manuscript date | Revision | Files |
| --- | --- | --- |
| **Dec 25, 2026** | **Current.** Detailed proof of the finite tiling test, aperiodicity results and links to Lean. | [PDF](paper/domino.pdf) · [LaTeX](paper/domino.tex) |
| Dec 10, 2026 | Added the [profinite completion proof](https://github.com/VictorLiwentao/ballier-stein-domino/blob/b24ffd8fa35b480144e6f1a5dde0412c99b423d5/paper/domino.pdf) and reorganized the construction. | [PDF](https://github.com/VictorLiwentao/ballier-stein-domino/blob/272a2f9acaa641b9e822541d70d20014c942b7ee/paper/domino.pdf) · [LaTeX](https://github.com/VictorLiwentao/ballier-stein-domino/blob/272a2f9acaa641b9e822541d70d20014c942b7ee/paper/domino.tex) |
| Dec 8, 2026 | Manuscript released with the Lean proof after [citation](https://github.com/VictorLiwentao/math/blob/4317fade6f5bc03959f7526704eaece842c8fb3e/docs/research-notes/ballier-stein-domino/domino.pdf) and [title](https://github.com/VictorLiwentao/math/blob/ae66d36d3a00a9f0ed9b131e0467b1be1f72293b/docs/research-notes/ballier-stein-domino/domino.pdf) edits. | [PDF](https://github.com/VictorLiwentao/ballier-stein-domino/blob/5f3ce24677e0e795e9d90960bc385214322f0c6f/paper/domino.pdf) · [LaTeX](https://github.com/VictorLiwentao/ballier-stein-domino/blob/5f3ce24677e0e795e9d90960bc385214322f0c6f/paper/domino.tex) |
| Dec 7, 2026 | Original draft, first posted on GitHub on December 8. | [PDF](https://github.com/VictorLiwentao/math/blob/d6021c33da9c190211dc3afbb15075be7fbc1011/docs/research-notes/ballier-stein-domino/domino.pdf) · [LaTeX](https://github.com/VictorLiwentao/math/blob/d6021c33da9c190211dc3afbb15075be7fbc1011/docs/research-notes/ballier-stein-domino/domino.tex) |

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

Wentao Li, *A non-virtually-free group with decidable domino problem*, revised December 25, 2026. Section 6 describes the contribution of GPT-6.2 Astra (OpenAI). [Original release citation](CITATION.cff)

This standalone release builds on the [December 8 manuscript](https://github.com/VictorLiwentao/math/tree/3b3cca6356f51832264f663ea52b8fe54e1a5f22/docs/research-notes/ballier-stein-domino) and the [original Lean development](https://github.com/VictorLiwentao/math/commit/2d273288f3194fd335d2215849f122bb6d6918c1). [Wentao Li’s research catalogue](https://github.com/VictorLiwentao/math)
