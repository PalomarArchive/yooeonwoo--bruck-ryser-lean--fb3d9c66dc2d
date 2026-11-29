/-
Copyright 2025 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Combinatorics.Configuration
public import Mathlib.Data.Nat.ModEq

@[expose] public section

/-!
# Erdős Problem 723: The Bruck–Ryser Theorem (1949)

If a finite projective plane has order $n$ with $n \equiv 1 \pmod 4$ or $n \equiv 2 \pmod 4$,
then $n$ can be written as a sum of two integer squares $n = a^2 + b^2$.

This file reproduces `Erdos723.erdos_723.variants.bruck_ryser` verbatim in namespace and type
from `google-deepmind/formal-conjectures` (`FormalConjectures/ErdosProblems/723.lean` at commit
`f606af160664c5a10952e9a957b100a1cd45bbeb`).

*References:*
- R. H. Bruck and H. J. Ryser, *The nonexistence of certain finite projective planes*,
  Canad. J. Math. **1** (1949), 88–93, https://doi.org/10.4153/CJM-1949-009-2.
- Erdős Problems, Problem 723, https://www.erdosproblems.com/723.
-/

open Configuration

namespace Erdos723

/--
Bruck and Ryser have proved that if $n \equiv 1 (\mod 4)$ or $n \equiv 2 (\mod 4)$ then $n$ must be
the sum of two squares.
-/
theorem erdos_723.variants.bruck_ryser {P L : Type} [Membership P L] [Fintype P] [Fintype L]
    (n : ℕ) (pp : ProjectivePlane P L) (hpp : pp.order = n) :
    (n ≡ 1 [MOD 4] ∨ n ≡ 2 [MOD 4]) → ∃ a b, n = a ^ 2 + b ^ 2 := by
  sorry

end Erdos723
