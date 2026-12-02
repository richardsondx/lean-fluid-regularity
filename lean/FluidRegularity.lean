import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-fluid-regularity, Tier 1 pilot

This library states the 3D Navier-Stokes regularity problems in
Lean and proves their first recorded consequences.

The equations are classical. Leray built global weak solutions
in 1934 and proved the energy inequality for them. Whether every
smooth finite-energy initial datum gives a solution that stays
smooth for all time is open. It is one of the Clay Millennium
problems, in Fefferman's 2000 statement. Around it sit the
Serrin regularity criterion (Prodi 1959, Serrin 1962), the
Caffarelli-Kohn-Nirenberg partial regularity result of 1982,
which bounds the Hausdorff dimension of the singular set by 1,
and the Liouville results for ancient solutions (Koch,
Nadirashvili, Seregin, and Sverak, 2009).

The OpenRSI problems this library states:
1. Commons PC-000713, global regularity for 3D Navier-Stokes
   data classes.
2. Commons PC-000717, the Serrin criterion class.
3. Commons PC-000726, Liouville results for ancient solutions.

Physlib states the Navier-Stokes equations. Neither Physlib nor
Mathlib states a regularity result. The audit is in the
expansion run workspace, file evidence/audit-u5.txt.

This file proves the first consequences at the level of
recorded numbers: the energy bounds from the Leray inequality,
the expanded dissipation form, the zero data cases, the 2D
enstrophy bound, a discrete Gronwall growth bound, two concrete
Serrin pairs, and the recorded Liouville argument that a
constant gradient level of an ancient solution is zero. It
states the global regularity problem, the Serrin criterion, the
Caffarelli-Kohn-Nirenberg bound, and the Liouville statement.
It does not prove them. GAP.md names each gap.

## How the recorded data works

A solution in the class has numbers that the first arguments
use: the viscosity, the initial and current kinetic energy, the
dissipation, and the enstrophy data. `NSData` records those
numbers and their signs. The results here run on the recorded
numbers. They are exact. Their scope is the recorded class, and
the README says so. The step from a smooth solution to the
recorded numbers is GAP item G1. The Sobolev suite of the floor
repo lean-geometry-pde is the named function-space background
for a field-level build. This pilot imports none of it. GAP
item G7 names that link.
-/

namespace FluidRegularity

/-- One data set for the regularity problems, at the level of
recorded numbers. The fields record the viscosity, the kinetic
energies, the dissipation over one time interval, the time
integral of the squared gradient, the enstrophy data, one
Serrin pair, the constant gradient level of an ancient
solution, and the Hausdorff dimension bound for the singular
set. -/
structure NSData where
  /-- The viscosity nu. -/
  nu : ℝ
  /-- The initial kinetic energy. -/
  energy0 : ℝ
  /-- The kinetic energy at the recorded time. -/
  energy : ℝ
  /-- The dissipation over the interval: 2 * nu times the time
  integral of the squared gradient. -/
  dissipation : ℝ
  /-- The time integral of the squared gradient. -/
  gradIntegral : ℝ
  /-- The initial enstrophy. -/
  enstrophy0 : ℝ
  /-- The enstrophy at the recorded time. -/
  enstrophy : ℝ
  /-- The vortex stretching contribution over the interval. -/
  stretching : ℝ
  /-- The enstrophy dissipation over the interval: 2 * nu times
  the time integral of the squared Laplacian. -/
  palinstrophy : ℝ
  /-- The first exponent of a Serrin pair. -/
  serrinP : ℝ
  /-- The second exponent of a Serrin pair. -/
  serrinQ : ℝ
  /-- The constant gradient level of an ancient solution. -/
  gradLevel : ℝ
  /-- The Hausdorff dimension bound for the singular set. -/
  singularDim : ℝ
  nu_nonneg : 0 ≤ nu
  energy0_nonneg : 0 ≤ energy0
  energy_nonneg : 0 ≤ energy
  dissipation_nonneg : 0 ≤ dissipation
  gradIntegral_nonneg : 0 ≤ gradIntegral
  enstrophy0_nonneg : 0 ≤ enstrophy0
  enstrophy_nonneg : 0 ≤ enstrophy
  palinstrophy_nonneg : 0 ≤ palinstrophy
  gradLevel_nonneg : 0 ≤ gradLevel

/-- The Leray energy inequality in recorded form: the energy
plus the dissipation is at most the initial energy. -/
def EnergyInequality (d : NSData) : Prop :=
  d.energy + d.dissipation ≤ d.energy0

/-- The dissipation in expanded form: the dissipation equals
2 * nu times the time integral of the squared gradient. -/
def DissipationForm (d : NSData) : Prop :=
  d.dissipation = 2 * d.nu * d.gradIntegral

/-- A Serrin pair: exponents p and q with 0 < p, 0 < q, and
2 / p + 3 / q = 1. The Serrin condition asks for the solution
in the mixed norm class of such a pair. -/
def SerrinPair (p q : ℝ) : Prop :=
  0 < p ∧ 0 < q ∧ 2 / p + 3 / q = 1

/-- The recorded energy form of the global regularity
problem, as a statement. This is the statement class of
Commons PC-000713, with the wording in this paragraph
attached. `Admissible d` records that the data comes from a
smooth, divergence-free, finite energy initial datum in
three dimensions. The statement says each admissible datum
obeys the Leray energy inequality. The Clay statement
(Fefferman 2000) asks for smooth solutions for all time.
This file does not state smoothness. The energy inequality
itself is Leray 1934, proved mathematics, not the open
problem. This file does not prove this statement. Source:
Fefferman, Existence and smoothness of the Navier-Stokes
equations, Clay Millennium problem statement, 2000; Leray,
Acta Math. 63 (1934). -/
def GlobalRegularityStatement (Admissible : NSData → Prop) :
    Prop :=
  ∀ d : NSData, Admissible d → EnergyInequality d

/-- The Serrin criterion, in recorded form, as a statement.
This is the statement class of Commons PC-000717.
`Admissible d` records a Leray weak solution, and `Regular d`
records that the solution is smooth on the interval. The
statement says a solution whose recorded exponents form a
Serrin pair is regular. Membership of a solution in the
mixed norm class is not recorded in `NSData`, and that step
is a GAP step (GAP item G3). This file does not prove this
statement. Source: Serrin, On the interior regularity of
weak solutions of the Navier-Stokes equations, Arch.
Rational Mech. Anal. 9 (1962); Prodi (1959). -/
def SerrinCriterionStatement (Admissible Regular : NSData →
    Prop) : Prop :=
  ∀ d : NSData, Admissible d → SerrinPair d.serrinP d.serrinQ →
    Regular d

/-- A recorded consequence form of the
Caffarelli-Kohn-Nirenberg partial regularity result, as a
statement. `Admissible d` records a suitable weak solution.
The statement says the dimension bound recorded for its
singular set, `singularDim`, is at most 1. This file labels
that bound a recorded consequence form. It does not name it
the CKN Main Theorem itself. This file does not prove this
statement. Source: Caffarelli, Kohn, and Nirenberg, Partial
regularity of suitable weak solutions of the Navier-Stokes
equations, Comm. Pure Appl. Math. 35 (1982). -/
def CKNStatement (Admissible : NSData → Prop) : Prop :=
  ∀ d : NSData, Admissible d → d.singularDim ≤ 1

/-- The Liouville statement for ancient solutions, in
recorded form, as a statement. This is the statement class
of Commons PC-000726. `Admissible d` records an ancient
solution, one that exists for all negative time, with
bounded energy in the stated class. The statement says its
constant gradient level is zero, so the solution is constant
in space. This file states the recorded form over the stated
bounded-energy class. It does not claim to state the KNSS
theorem. The KNSS source covers bounded ancient solutions
under its own hypotheses: 2D, or 3D axisymmetric or
scale-invariant classes. The match of classes is a GAP step
(GAP item G5). This file does not prove this statement.
Source: Koch, Nadirashvili, Seregin, and Sverak, Liouville
theorems for the Navier-Stokes equations and applications,
Acta Math. 203 (2009). -/
def LiouvilleStatement (Admissible : NSData → Prop) : Prop :=
  ∀ d : NSData, Admissible d → d.gradLevel = 0

/-- First consequence of the energy inequality: the energy at
the recorded time is at most the initial energy. -/
theorem energy_le_energy0 (d : NSData)
    (h : EnergyInequality d) : d.energy ≤ d.energy0 := by
  unfold EnergyInequality at h
  linarith [d.dissipation_nonneg]

/-- Second consequence: the dissipation over the interval is
at most the initial energy. -/
theorem dissipation_le_energy0 (d : NSData)
    (h : EnergyInequality d) : d.dissipation ≤ d.energy0 := by
  unfold EnergyInequality at h
  linarith [d.energy_nonneg]

/-- Third consequence: the energy inequality in expanded form,
with the dissipation written as 2 * nu times the gradient
integral. This is the form the PDE arguments use. -/
theorem energy_inequality_expanded (d : NSData)
    (h : EnergyInequality d) (hf : DissipationForm d) :
    d.energy + 2 * d.nu * d.gradIntegral ≤ d.energy0 := by
  unfold EnergyInequality at h
  unfold DissipationForm at hf
  linarith

/-- Fourth consequence: zero initial energy forces zero energy
at the recorded time, under the inequality. -/
theorem zero_data_energy_zero (d : NSData)
    (h : EnergyInequality d) (h0 : d.energy0 = 0) :
    d.energy = 0 :=
  le_antisymm (by rw [← h0]; exact energy_le_energy0 d h)
    d.energy_nonneg

/-- Fifth consequence: zero initial energy forces zero
dissipation over the interval. -/
theorem zero_data_dissipation_zero (d : NSData)
    (h : EnergyInequality d) (h0 : d.energy0 = 0) :
    d.dissipation = 0 :=
  le_antisymm (by rw [← h0]; exact dissipation_le_energy0 d h)
    d.dissipation_nonneg

/-- The enstrophy balance in recorded form: the enstrophy plus
its dissipation is at most the initial enstrophy plus the
vortex stretching contribution. -/
def EnstrophyBalance (d : NSData) : Prop :=
  d.enstrophy + d.palinstrophy ≤ d.enstrophy0 + d.stretching

/-- Sixth consequence: with no positive vortex stretching, the
enstrophy stays at most its initial value. This is the
recorded form of the 2D bound, where the stretching term is
zero. The 3D stretching term is the heart of the open problem.
-/
theorem enstrophy_le_of_no_stretching (d : NSData)
    (h : EnstrophyBalance d) (hs : d.stretching ≤ 0) :
    d.enstrophy ≤ d.enstrophy0 := by
  unfold EnstrophyBalance at h
  linarith [d.palinstrophy_nonneg]

/-- Seventh consequence: a discrete Gronwall bound. A quantity
that grows by a factor of at most (1 + c) per step stays under
(1 + c) ^ n times its first value. Blow-up criteria of
Beale-Kato-Majda type rest on bounds of this shape at field
level. GAP item G6 names the field-level step. -/
theorem enstrophy_growth_bound (e : ℕ → ℝ) (c : ℝ)
    (hc : 0 ≤ c) (he0 : 0 ≤ e 0)
    (hstep : ∀ n, e (n + 1) ≤ (1 + c) * e n) :
    ∀ n, e n ≤ (1 + c) ^ n * e 0 := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    calc e (n + 1) ≤ (1 + c) * e n := hstep n
      _ ≤ (1 + c) * ((1 + c) ^ n * e 0) :=
        mul_le_mul_of_nonneg_left ih (by linarith)
      _ = (1 + c) ^ (n + 1) * e 0 := by ring

/-- The pair (4, 6) is a Serrin pair: 2 / 4 + 3 / 6 = 1. -/
theorem serrin_pair_4_6 : SerrinPair 4 6 := by
  unfold SerrinPair
  norm_num

/-- The pair (6, 9 / 2) is a Serrin pair:
2 / 6 + 3 / (9 / 2) = 1. -/
theorem serrin_pair_6_9_2 : SerrinPair 6 (9 / 2) := by
  unfold SerrinPair
  norm_num

/-- The recorded Liouville argument. An
ancient solution with a constant gradient level g obeys the
energy inequality on every interval, with dissipation T * g on
an interval of length T. Then g is zero: a positive level
would spend more than the initial energy on a long interval.
This is the algebra under the Liouville results of Commons
PC-000726. The field-level step is GAP item G5. -/
theorem liouville_gradient_zero (d : NSData)
    (h : ∀ T : ℝ, 0 < T →
      d.energy + T * d.gradLevel ≤ d.energy0) :
    d.gradLevel = 0 := by
  rcases eq_or_lt_of_le d.gradLevel_nonneg with h0 | h0
  · exact h0.symm
  · exfalso
    have hT : (0 : ℝ) < (d.energy0 + 1) / d.gradLevel :=
      div_pos (by linarith [d.energy0_nonneg]) h0
    have h2 := h _ hT
    have h3 : (d.energy0 + 1) / d.gradLevel * d.gradLevel
        = d.energy0 + 1 :=
      div_mul_cancel₀ _ (ne_of_gt h0)
    rw [h3] at h2
    linarith [d.energy_nonneg]

/-- Under the Caffarelli-Kohn-Nirenberg
statement, the singular set of an admissible solution has
dimension bound at most 1. -/
theorem ckn_singularDim_le (Admissible : NSData → Prop)
    (h : CKNStatement Admissible) (d : NSData)
    (hd : Admissible d) : d.singularDim ≤ 1 :=
  h d hd

/-- Under the Serrin criterion statement, an
admissible solution whose recorded exponents form a Serrin
pair is regular. -/
theorem serrin_criterion_applies
    (Admissible Regular : NSData → Prop)
    (h : SerrinCriterionStatement Admissible Regular)
    (d : NSData) (hd : Admissible d)
    (hp : SerrinPair d.serrinP d.serrinQ) : Regular d :=
  h d hd hp

end FluidRegularity

#print axioms FluidRegularity.energy_le_energy0
#print axioms FluidRegularity.dissipation_le_energy0
#print axioms FluidRegularity.energy_inequality_expanded
#print axioms FluidRegularity.zero_data_energy_zero
#print axioms FluidRegularity.zero_data_dissipation_zero
#print axioms FluidRegularity.enstrophy_le_of_no_stretching
#print axioms FluidRegularity.enstrophy_growth_bound
#print axioms FluidRegularity.serrin_pair_4_6
#print axioms FluidRegularity.serrin_pair_6_9_2
#print axioms FluidRegularity.liouville_gradient_zero
#print axioms FluidRegularity.ckn_singularDim_le
#print axioms FluidRegularity.serrin_criterion_applies
