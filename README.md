# lean-fluid-regularity

[![Lean](https://github.com/richardsondx/lean-fluid-regularity/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-fluid-regularity/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


The 3D Navier-Stokes regularity problems in Lean. The library states the global regularity problem, the Serrin criterion, the Caffarelli-Kohn-Nirenberg partial regularity bound, and the Liouville statement for ancient solutions. It proves the first consequences at the level of recorded numbers: the energy bounds from the Leray inequality, the expanded dissipation form, the zero data cases, the 2D enstrophy bound, a discrete Gronwall bound, two concrete Serrin pairs, and the recorded Liouville argument. Leray built the weak solutions and proved the energy inequality in 1934. Fefferman wrote the Clay Millennium problem statement in 2000. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of recorded numbers: energies, dissipation, and enstrophy of a solution. The Sobolev suite of the floor repo lean-geometry-pde is the named function-space background for a field-level build. This pilot imports none of it. GAP item G7 names the link. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib states the Navier-Stokes equations. It holds no regularity result. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: Physlib states the Navier-Stokes equations in 5 files. Regularity for Navier-Stokes 0 files in Physlib, 0 in Mathlib at topic level. Caffarelli 0 and 0. Serrin 0 and 0. Enstrophy 0 and 0. Leray 0 and 0. The Mathlib Liouville files are the complex and harmonic Liouville theorems, not ancient Navier-Stokes solutions.

## What Lean has checked

Twelve named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `energy_le_energy0` in [lean/FluidRegularity.lean](lean/FluidRegularity.lean): the energy at the recorded time is at most the initial energy.
- `dissipation_le_energy0` in [lean/FluidRegularity.lean](lean/FluidRegularity.lean): the dissipation over the interval is at most the initial energy.
- `energy_inequality_expanded` in [lean/FluidRegularity.lean](lean/FluidRegularity.lean): the energy inequality in expanded form, energy plus 2 * nu * gradient integral at most the initial energy.
- `zero_data_energy_zero` in [lean/FluidRegularity.lean](lean/FluidRegularity.lean): zero initial energy forces zero energy.
- `zero_data_dissipation_zero` in [lean/FluidRegularity.lean](lean/FluidRegularity.lean): zero initial energy forces zero dissipation.
- `enstrophy_le_of_no_stretching` in [lean/FluidRegularity.lean](lean/FluidRegularity.lean): with no positive vortex stretching, the enstrophy stays at most its initial value. This is the recorded 2D bound.
- `enstrophy_growth_bound` in [lean/FluidRegularity.lean](lean/FluidRegularity.lean): a discrete Gronwall bound, growth by a factor (1 + c) per step stays under (1 + c) ^ n times the first value.
- `serrin_pair_4_6` in [lean/FluidRegularity.lean](lean/FluidRegularity.lean): the pair (4, 6) is a Serrin pair.
- `serrin_pair_6_9_2` in [lean/FluidRegularity.lean](lean/FluidRegularity.lean): the pair (6, 9 / 2) is a Serrin pair.
- `liouville_gradient_zero` in [lean/FluidRegularity.lean](lean/FluidRegularity.lean): the recorded Liouville argument. A constant gradient level that obeys the energy inequality on every interval is zero.
- `ckn_singularDim_le` in [lean/FluidRegularity.lean](lean/FluidRegularity.lean): under the Caffarelli-Kohn-Nirenberg statement, the singular set dimension bound is at most 1.
- `serrin_criterion_applies` in [lean/FluidRegularity.lean](lean/FluidRegularity.lean): under the Serrin criterion statement, an admissible solution with a Serrin pair is regular.

Four statements sit in the same file, stated and not proved:

- `GlobalRegularityStatement`: the recorded energy form of the global regularity problem for 3D Navier-Stokes data classes, the statement class of PC-000713. It asserts the Leray energy inequality for admissible data. The Clay statement (Fefferman 2000) asks for smooth solutions for all time; this file does not state smoothness, and the energy inequality itself is Leray 1934, proved mathematics, not the open problem.
- `SerrinCriterionStatement`: the Serrin criterion in recorded form, the statement class of PC-000717. Membership of a solution in the mixed norm class is not recorded in NSData and is a GAP step.
- `CKNStatement`: the Caffarelli-Kohn-Nirenberg bound in a recorded consequence form, singular set dimension bound at most 1. This file does not name it the CKN Main Theorem itself.
- `LiouvilleStatement`: the Liouville statement for ancient solutions in recorded form over the stated bounded-energy class, the statement class of PC-000726. The KNSS source covers bounded ancient solutions under its own hypotheses (2D, or 3D axisymmetric or scale-invariant classes), the match of classes is a GAP step, and this file does not claim to state the KNSS theorem.

Lean exits 0, no sorry, no admit.

## What this project covers

- The Leray energy inequality at the level of recorded numbers, with its first consequences.
- The dissipation in expanded form, as the PDE arguments use it.
- The enstrophy balance and the recorded 2D bound.
- A discrete Gronwall growth bound.
- Serrin pairs, with two concrete pairs checked.
- The recorded Liouville argument for ancient solutions.
- Lean statements of the global regularity problem, the Serrin criterion, the partial regularity bound, and the Liouville statement.

## What this project does not claim

- It does not solve PC-000713, PC-000717, or PC-000726.
- It does not prove global regularity. The problem is open in mathematics. It states the problem and proves consequences of the energy inequality at recorded level.
- It does not prove the Serrin criterion, partial regularity, or a Liouville result at field level. GAP.md names those steps.
- It does not build a Navier-Stokes solution, a weak solution space, or a singular set in Lean. GAP.md names those steps.
- It does not claim any open problem as proved.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build FluidRegularity
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/FluidRegularity.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib states the Navier-Stokes equations in its FluidDynamics folder. It holds no regularity result, no Serrin file, no enstrophy file, and no Leray file. Mathlib holds none of these either. Its Liouville files are the complex and harmonic Liouville theorems. This project is the first Lean statement of the regularity problems in either library. The audit is in the expansion run workspace, file evidence/audit-u5.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-fluid-regularity,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-fluid-regularity: The 3D Navier-Stokes regularity problems in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-fluid-regularity}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
