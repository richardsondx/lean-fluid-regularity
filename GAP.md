# GAP, lean-fluid-regularity

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: A smooth, divergence-free, finite-energy solution of the 3D Navier-Stokes equations gives the recorded data: viscosity, energies, dissipation, and enstrophy numbers that obey the recorded energy inequality. Source: Leray, Sur le mouvement d'un liquide visqueux emplissant l'espace, Acta Math. 63 (1934), the energy inequality for weak solutions. Status: open in Lean. Physlib states the equations. No Lean API builds a solution or its energy numbers today.
- G2: Global regularity at field level: every smooth finite-energy datum gives a solution smooth for all time. This is the statement class of PC-000713. Source: Fefferman, Existence and smoothness of the Navier-Stokes equations, Clay Millennium problem statement (2000). Status: stated in Lean as GlobalRegularityStatement, not proved. The problem is open in mathematics.
- G3: The Serrin criterion at field level, the statement class of PC-000717: a Leray weak solution in a Serrin class is regular. Source: Serrin, On the interior regularity of weak solutions of the Navier-Stokes equations, Arch. Rational Mech. Anal. 9 (1962); Prodi (1959). Status: stated in Lean as SerrinCriterionStatement, not proved at field level. The field-level proof is open in Lean. Two concrete Serrin pairs and the recorded application step are proved.
- G4: Partial regularity at field level: the Hausdorff dimension of the singular set of a suitable weak solution is at most 1. Source: Caffarelli, Kohn, and Nirenberg, Partial regularity of suitable weak solutions of the Navier-Stokes equations, Comm. Pure Appl. Math. 35 (1982), Main Theorem. Status: stated in Lean as CKNStatement, not proved. No Hausdorff dimension API for singular sets is built here.
- G5: Liouville results for ancient solutions at field level, the statement class of PC-000726: an ancient solution with bounded energy in the stated class is constant in space. Source: Koch, Nadirashvili, Seregin, and Sverak, Liouville theorems for the Navier-Stokes equations and applications, Acta Math. 203 (2009). Status: stated in Lean as LiouvilleStatement, not proved at field level. The recorded gradient-level argument is proved.
- G6: The Beale-Kato-Majda blow-up criterion at field level: control of the time integral of the vorticity supremum prevents blow-up. Source: Beale, Kato, and Majda, Remarks on the breakdown of smooth solutions for the 3-D Euler equations, Comm. Math. Phys. 94 (1984), Main Theorem. Status: open in Lean. The discrete Gronwall bound proved here is recorded algebra only.
- G7: The function-space base for a field-level build: the Sobolev suite of the floor repo lean-geometry-pde (embedding, Poincare, trace, the bridge H^1 = W^{1,2}), stated there in closure and bounded-domain forms. Status: named background, open in Lean as an import. This pilot is self-contained on Mathlib and imports none of it.

## Non-claims

- This library states the regularity problems and proves consequences at recorded level.
- It does not solve PC-000713, PC-000717, or PC-000726.
- It does not prove global regularity, the Serrin criterion, partial regularity, or a Liouville result at field level.
