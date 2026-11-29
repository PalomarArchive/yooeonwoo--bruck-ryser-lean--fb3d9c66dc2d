# The Bruck–Ryser Theorem (1949) for Finite Projective Planes in Lean 4

A complete, sorry-free Lean 4 (`v4.35.0-rc2` / Mathlib `v4.35.0-rc2`) formalization of the classical **Bruck–Ryser Theorem (1949)** for Erdős Problem 723:

> **Theorem (`Erdos723.erdos_723.variants.bruck_ryser`).**
> If a finite projective plane $(P, L)$ has order $n$ with $n \equiv 1 \pmod 4$ or $n \equiv 2 \pmod 4$, then there exist natural numbers $a, b$ such that
> $$n = a^2 + b^2.$$

## Exact Upstream Correspondence

`Challenge.lean` reproduces `Erdos723.erdos_723.variants.bruck_ryser` verbatim in namespace and type from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/f606af160664c5a10952e9a957b100a1cd45bbeb/FormalConjectures/ErdosProblems/723.lean).

## Proof Architecture (`BruckRyser/Proof.lean`, 205 lines)

1. **Incidence Quadratic Identity (`incidence`):** For any rational assignment $x : P \to \mathbb{Q}$, expanding the sum of squares of line sums over $L$ gives $\sum_{\ell \in L} \bigl(\sum_{p \in \ell} x_p\bigr)^2 = n \sum_{p \in P} x_p^2 + \bigl(\sum_{p \in P} x_p\bigr)^2$.
2. **Quaternion Block Orthogonal Transformation (`fourMap`, `fourBlocks`):** Since $n \equiv 1, 2 \pmod 4$ implies $4 \mid (n^2 + n + 2) = |P| + 1$, Lagrange's four-square theorem (`Nat.sum_four_squares`) and Euler's four-square identity (`euler_four_squares`) yield a $\mathbb{Q}$-linear automorphism $B$ on `Option P → ℚ` satisfying $\sum_i (B x)_i^2 = n \sum_i x_i^2$.
3. **Sign-Choosing Variable Elimination (`eliminate`):** Pairing each point with a line via $P \simeq L$ and inductively imposing $Y(B^{-1} z)_i = \pm z_i$ with a non-vanishing pivot leaves $z_{\mathrm{none}} = 1$ and cancels every point/line square, yielding $1 + s^2 = n t^2$ over $\mathbb{Q}$.
4. **Descent to Two Squares (`cancelSquare`, `descend`):** Clearing denominators gives $n w^2 = d^2 + u^2$ in $\mathbb{N}$ with $w \neq 0$, and cancelling the even $p$-adic valuation of $w^2$ at primes $p \equiv 3 \pmod 4$ yields $n = a^2 + b^2$ via `Nat.eq_sq_add_sq_iff`.

## Verification

- **Lean toolchain:** `leanprover/lean4:v4.35.0-rc2` / Mathlib `v4.35.0-rc2`
- **Axioms:** Standard Lean axioms only (`[propext, Classical.choice, Quot.sound]`); zero `sorry`, zero `native_decide`
- **Independent checks:** `lake build`, `leanchecker`, `scripts/check-lean-sources.py`, `scripts/validate-formalization.rb`, and Palomar Comparator (`nanoda` + `con-ron`)

## References

- R. H. Bruck and H. J. Ryser, *The nonexistence of certain finite projective planes*, Canad. J. Math. **1** (1949), 88–93, https://doi.org/10.4153/CJM-1949-009-2.
- Erdős Problems, Problem 723, https://www.erdosproblems.com/723.

## License

Apache-2.0 (see `LICENSE`).
