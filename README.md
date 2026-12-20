# Ideal Magnetohydrodynamics with Lanyon

## Highlights

* End-to-end formally verified solvers (with proofs transpiled into both Lean and Rocq) for the ideal magnetohydrodynamics (MHD) equations, both with and without hyperbolic divergence cleaning (and assuming an ideal gas equation of state), in 1D, 2D, and 3D (for finite volumes), using second-order finite volume algorithms, p=1 (second-order) discontinuous Galerkin algorithms, and p=2 (third-order) discontinuous Galerkin algorithms.
* **Took ~434 seconds for Lanyon to generate everything**.
  * ~40 seconds for ideal magnetohydrodynamics in 1D, ~75 seconds for ideal magnetohydrodynamics in 2D, ~88 seconds for ideal magnetohydrodynamics in 3D, ~48 seconds for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 1D, ~74 seconds for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 2D, ~109 seconds for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 3D.
* Proofs transpile to **62,585 lines of Lean 4 code** to prove end-to-end correctness properties.
  * With second-order finite volume algorithms: 2,356 for ideal magnetohydrodynamics in 1D, 4,104 for ideal magnetohydrodynamics in 2D, 6,069 for ideal magnetohydrodynamics in 3D, 2,627 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 1D, 4,572 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 2D, 6,722 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 2,532 for ideal magnetohydrodynamics in 1D, 4,996 for ideal magnetohydrodynamics in 2D, 2,818 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 1D, 5,560 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 2,671 for ideal magnetohydrodynamics in 1D, 6,956 for ideal magnetohydrodynamics in 2D, 2,973 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 1D, 7,629 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 2D.
* Alternatively, proofs transpile to **67,867 lines of Rocq code** to prove end-to-end correctness properties.
  * With second-order finite volume algorithms: 2,810 for ideal magnetohydrodynamics in 1D, 4,940 for ideal magnetohydrodynamics in 2D, 7,284 for ideal magnetohydrodynamics in 3D, 3,117 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 1D, 5,486 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 2D, 8,061 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 2,591 for ideal magnetohydrodynamics in 1D, 4,974 for ideal magnetohydrodynamics in 2D, 2,854 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 1D, 5,498 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 2,731 for ideal magnetohydrodynamics in 1D, 6,943 for ideal magnetohydrodynamics in 2D, 3,011 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 1D, 7,567 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 2D.
* **1,436 total definitions** (across both Lean and Rocq) and **814 total theorems** (across both Lean and Rocq).
* **37,122 lines of formally verified C code**.
  * With second-order finite volume algorithms: 1,360 for ideal magnetohydrodynamics in 1D, 2,389 for ideal magnetohydrodynamics in 2D, 3,568 for ideal magnetohydrodynamics in 3D, 1,483 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 1D, 2,603 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 2D, 3,874 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 1,492 for ideal magnetohydrodynamics in 1D, 2,946 for ideal magnetohydrodynamics in 2D, 1,622 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 1D, 3,214 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 1,592 for ideal magnetohydrodynamics in 1D, 4,453 for ideal magnetohydrodynamics in 2D, 1,734 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 1D, 4,792 for ideal magnetohydrodynamics (with hyperbolic divergence cleaning) in 2D.

## Further Details

The ideal magnetohydrodynamics (MHD) equations consist of a conservation law for mass:

$$ \frac{\partial \rho}{\partial t} + \nabla \cdot \left( \rho \mathbf{u} \right) = 0 $$

a conservation law for momentum:

$$ \frac{\partial}{\partial t} \left( \rho \mathbf{u} \right) + \nabla \cdot \left[ \rho \mathbf{u} \otimes \mathbf{u} + \left( p + \frac{\mathbf{B} \cdot \mathbf{B}}{2 \mu_0} \right) \mathbf{I} - \frac{\mathbf{B} \otimes \mathbf{B}}{\mu_0} \right] = 0 $$

a conservation law for total energy:

$$ \frac{\partial \varepsilon}{\partial t} + \nabla \cdot \left[ \left( \varepsilon + p + \frac{\mathbf{B} \cdot \mathbf{B}}{2 \mu_0} \right) \mathbf{u} - \frac{\left( \mathbf{u} \cdot \mathbf{B} \right) \mathbf{B}}{\mu_0} \right] = 0 $$

and an induction equation for the magnetic field:

$$ \frac{\partial \mathbf{B}}{\partial t} + \nabla \cdot \left( \mathbf{u} \otimes \mathbf{B} - \mathbf{B} \otimes \mathbf{u} \right) = 0 $$

for plasma mass density ${\rho}$, plasma velocity ${\mathbf{u}}$, plasma pressure $p$, magnetic field ${\mathbf{B}}$, magnetic permeability ${\mu_0}$, rank-2 identity tensor $I$, total plasma energy ${\varepsilon}$, and magnetic field ${\mathbf{B}}$. The total energy ${\varepsilon}$ contains contributions from the plasma's kinetic energy ${\frac{1}{2} rho \mathbf{u} \cdot \mathbf{u}}$, the plasma's specific internal energy, and the magnetic field; for an ideal gas equation of state, this takes the specific form:

$$ \varepsilon = \frac{1}{2} \rho \mathbf{u} \cdot \mathbf{u} + \frac{p}{\gamma - 1} + \frac{\mathbf{B} \cdot \mathbf{B}}{2 \mu_0} $$

for adiabatic index ${\gamma}$.

To ensure satisfaction of the elliptic divergence constraint:

$$ \nabla \cdot \mathbf{B} = 0 $$

we can introduce an auxiliary scalar field ${\psi}$, governed by a hyperbolic wave speed ${c_h}$ and a parabolic damping factor ${c_p}$, obeying the following evolution equation:

$$ \frac{\partial \psi}{\partial t} + c_{h}^{2} \left( \nabla \cdot \mathbf{B} \right) = - \frac{c_{h}^{2}}{c_{p}^{2}} \psi $$

with the induction equation for the magnetic field now modified to be:

$$ \frac{\partial \mathbf{B}}{\partial t} + \nabla \cdot \left( \mathbf{u} \otimes \mathbf{B} - \mathbf{B} \otimes \mathbf{u} \right) + \nabla \psi = 0 $$

For full details of the equations, the numerical used for solving them, and the specific prompts used within Lanyon for running simulations, see [our technical deep dive on the ideal magnetohydrodynamics equations](https://lanyon.ai/research/ideal-mhd/).

![2D Orszag-Tang vortex problem](ot-mhd.png)