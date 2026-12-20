/- This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. -/

import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Group.Unbundled.Abs
import Mathlib.Algebra.Order.Monoid.Unbundled.MinMax
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.SpecialFunctions.Pow.Real

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 1000000

namespace ideal_mhd_2d

structure Coordinates where
  x : Real
  y : Real

structure State where
  rho : Real
  momx : Real
  momy : Real
  momz : Real
  Bx : Real
  By : Real
  Bz : Real
  energy : Real

structure Parameters where
  gas_gamma : Real

structure Flux where
  flux_rho : Real
  flux_momx : Real
  flux_momy : Real
  flux_momz : Real
  flux_Bx : Real
  flux_By : Real
  flux_Bz : Real
  flux_energy : Real

structure Fluxes2D where
  xFlux : Flux
  yFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let expr1 := ((momx * momx) / rho)
  let expr2 := ((momy * momy) / rho)
  let expr3 := (Bx * Bx)
  let expr4 := (By * By)
  let expr5 := ((1 / 2 : Real) * (expr3 + expr4 + (Bz * Bz)))
  let expr6 := (((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (expr1 + expr2 + ((momz * momz) / rho))) + expr5))) +
    expr5)
  let expr7 := (momx / rho)
  let expr8 := (By * expr7)
  let expr9 := (momy / rho)
  let expr10 := (Bx * expr9)
  let expr11 := (momz / rho)
  let expr12 := (energy + expr6)
  let expr13 := ((Bx * expr7) + (By * expr9) + (Bz * expr11))
  {
    flux_rho := momx
    flux_momx := ((expr1 + expr6) - expr3)
    flux_momy := (((momx * momy) / rho) - (Bx * By))
    flux_momz := (((momx * momz) / rho) - (Bx * Bz))
    flux_Bx := 0
    flux_By := (expr8 - expr10)
    flux_Bz := ((Bz * expr7) - (Bx * expr11))
    flux_energy := ((expr12 * expr7) - (Bx * expr13))
  }

noncomputable def yFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let expr1 := ((momx * momx) / rho)
  let expr2 := ((momy * momy) / rho)
  let expr3 := (Bx * Bx)
  let expr4 := (By * By)
  let expr5 := ((1 / 2 : Real) * (expr3 + expr4 + (Bz * Bz)))
  let expr6 := (((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (expr1 + expr2 + ((momz * momz) / rho))) + expr5))) +
    expr5)
  let expr7 := (momx / rho)
  let expr8 := (By * expr7)
  let expr9 := (momy / rho)
  let expr10 := (Bx * expr9)
  let expr11 := (momz / rho)
  let expr12 := (energy + expr6)
  let expr13 := ((Bx * expr7) + (By * expr9) + (Bz * expr11))
  {
    flux_rho := momy
    flux_momx := (((momy * momx) / rho) - (By * Bx))
    flux_momy := ((expr2 + expr6) - expr4)
    flux_momz := (((momy * momz) / rho) - (By * Bz))
    flux_Bx := (expr10 - expr8)
    flux_By := 0
    flux_Bz := ((Bz * expr9) - (By * expr11))
    flux_energy := ((expr12 * expr9) - (By * expr13))
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes2D :=
  {
    xFlux := xFluxExprs C P U
    yFlux := yFluxExprs C P U
  }

structure WaveSpeed where
  mu1 : Real
  mu2 : Real
  mu3 : Real
  mu4 : Real
  mu5 : Real
  mu6 : Real
  mu7 : Real
  mu8 : Real

structure WaveSpeedEstimate2D where
  xWaveSpeed : WaveSpeed
  yWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let expr1 := (momx / rho)
  let expr2 := (Bx * Bx)
  let expr3 := (By * By)
  let expr4 := (expr2 + expr3 + (Bz * Bz))
  let expr5 := ((Real.sqrt expr4) / (Real.sqrt rho))
  let expr6 := (expr5 * expr5)
  let expr7 := (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * expr4))))) / rho))
  let expr8 := (expr7 * expr7)
  let expr9 := (expr6 + expr8)
  let expr10 := (expr9 * expr9)
  let expr11 := (Real.sqrt (expr2 / rho))
  let expr12 := (Real.sqrt (expr10 - (4 * expr11 * expr11 * expr7 * expr7)))
  let expr13 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr8 + expr12)))
  let expr14 := (Real.sqrt ((1 / 2 : Real) * (expr9 - expr12)))
  let expr15 := (momy / rho)
  let expr16 := (Real.sqrt (expr3 / rho))
  let expr17 := (Real.sqrt (expr10 - (4 * expr16 * expr16 * expr7 * expr7)))
  let expr18 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr8 + expr17)))
  let expr19 := (Real.sqrt ((1 / 2 : Real) * (expr9 - expr17)))
  {
    mu1 := (expr1 - expr13)
    mu2 := (expr1 - expr14)
    mu3 := (expr1 - expr11)
    mu4 := expr1
    mu5 := expr1
    mu6 := (expr1 + expr11)
    mu7 := (expr1 + expr14)
    mu8 := (expr1 + expr13)
  }

noncomputable def yWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let expr1 := (momx / rho)
  let expr2 := (Bx * Bx)
  let expr3 := (By * By)
  let expr4 := (expr2 + expr3 + (Bz * Bz))
  let expr5 := ((Real.sqrt expr4) / (Real.sqrt rho))
  let expr6 := (expr5 * expr5)
  let expr7 := (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * expr4))))) / rho))
  let expr8 := (expr7 * expr7)
  let expr9 := (expr6 + expr8)
  let expr10 := (expr9 * expr9)
  let expr11 := (Real.sqrt (expr2 / rho))
  let expr12 := (Real.sqrt (expr10 - (4 * expr11 * expr11 * expr7 * expr7)))
  let expr13 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr8 + expr12)))
  let expr14 := (Real.sqrt ((1 / 2 : Real) * (expr9 - expr12)))
  let expr15 := (momy / rho)
  let expr16 := (Real.sqrt (expr3 / rho))
  let expr17 := (Real.sqrt (expr10 - (4 * expr16 * expr16 * expr7 * expr7)))
  let expr18 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr8 + expr17)))
  let expr19 := (Real.sqrt ((1 / 2 : Real) * (expr9 - expr17)))
  {
    mu1 := (expr15 - expr18)
    mu2 := (expr15 - expr19)
    mu3 := (expr15 - expr16)
    mu4 := expr15
    mu5 := expr15
    mu6 := (expr15 + expr16)
    mu7 := (expr15 + expr19)
    mu8 := (expr15 + expr18)
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate2D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
    yWaveSpeed := yWaveSpeedExprs C P U
  }

structure StateGradient where
  d_rho : Real
  d_momx : Real
  d_momy : Real
  d_momz : Real
  d_Bx : Real
  d_By : Real
  d_Bz : Real
  d_energy : Real

structure FluxJacobian where
  flux_rho : StateGradient
  flux_momx : StateGradient
  flux_momy : StateGradient
  flux_momz : StateGradient
  flux_Bx : StateGradient
  flux_By : StateGradient
  flux_Bz : StateGradient
  flux_energy : StateGradient

structure FluxJacobians2D where
  xFluxJacobian : FluxJacobian
  yFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let expr1 := (momx * momx)
  let expr2 := (rho * rho)
  let expr3 := ((-1 * expr1) / expr2)
  let expr4 := (gas_gamma - 1)
  let expr5 := (momy * momy)
  let expr6 := (momz * momz)
  let expr7 := (0 + 0 + 0)
  let expr8 := ((1 / 2 : Real) * expr7)
  let expr9 := ((expr4 * (-1 * (((1 / 2 : Real) * (expr3 + ((-1 * expr5) / expr2) + ((-1 * expr6) / expr2))) + expr8)))
    + expr8)
  let expr10 := ((rho * (momx + momx)) / expr2)
  let expr11 := ((expr4 * (-1 * (((1 / 2 : Real) * (expr10 + 0 + 0)) + expr8))) + expr8)
  let expr12 := ((expr4 * (-1 * (((1 / 2 : Real) * (0 + ((rho * (momy + momy)) / expr2) + 0)) + expr8))) + expr8)
  let expr13 := ((expr4 * (-1 * (((1 / 2 : Real) * (0 + 0 + ((rho * (momz + momz)) / expr2))) + expr8))) + expr8)
  let expr14 := (Bx + Bx)
  let expr15 := ((1 / 2 : Real) * (expr14 + 0 + 0))
  let expr16 := ((expr4 * (-1 * (expr8 + expr15))) + expr15)
  let expr17 := ((1 / 2 : Real) * (0 + (By + By) + 0))
  let expr18 := ((expr4 * (-1 * (expr8 + expr17))) + expr17)
  let expr19 := ((1 / 2 : Real) * (0 + 0 + (Bz + Bz)))
  let expr20 := ((expr4 * (-1 * (expr8 + expr19))) + expr19)
  let expr21 := ((expr4 * (1 - (expr8 + expr8))) + expr8)
  let expr22 := ((rho * momx) / expr2)
  let expr23 := (-1 * Bx)
  let expr24 := ((-1 * momx) / expr2)
  let expr25 := ((-1 * momy) / expr2)
  let expr26 := (rho / expr2)
  let expr27 := (By * expr26)
  let expr28 := (Bx * expr26)
  let expr29 := (-1 * expr28)
  let expr30 := (momy / rho)
  let expr31 := (momx / rho)
  let expr32 := ((-1 * momz) / expr2)
  let expr33 := (Bz * expr26)
  let expr34 := (momz / rho)
  let expr35 := ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz)))
  let expr36 := (energy + ((expr4 * (energy - (((1 / 2 : Real) * ((expr1 / rho) + (expr5 / rho) + (expr6 / rho))) +
    expr35))) + expr35))
  {
    flux_rho :=
      {
        d_rho := 0
        d_momx := 1
        d_momy := 0
        d_momz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_energy := 0
      }
    flux_momx :=
      {
        d_rho := (expr3 + expr9)
        d_momx := (expr10 + expr11)
        d_momy := expr12
        d_momz := expr13
        d_Bx := (expr16 - expr14)
        d_By := expr18
        d_Bz := expr20
        d_energy := expr21
      }
    flux_momy :=
      {
        d_rho := ((-1 * (momx * momy)) / expr2)
        d_momx := ((rho * momy) / expr2)
        d_momy := expr22
        d_momz := 0
        d_Bx := (-1 * By)
        d_By := expr23
        d_Bz := 0
        d_energy := 0
      }
    flux_momz :=
      {
        d_rho := ((-1 * (momx * momz)) / expr2)
        d_momx := ((rho * momz) / expr2)
        d_momy := 0
        d_momz := expr22
        d_Bx := (-1 * Bz)
        d_By := 0
        d_Bz := expr23
        d_energy := 0
      }
    flux_Bx :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 0
        d_momz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_energy := 0
      }
    flux_By :=
      {
        d_rho := ((By * expr24) - (Bx * expr25))
        d_momx := expr27
        d_momy := expr29
        d_momz := 0
        d_Bx := (-1 * expr30)
        d_By := expr31
        d_Bz := 0
        d_energy := 0
      }
    flux_Bz :=
      {
        d_rho := ((Bz * expr24) - (Bx * expr32))
        d_momx := expr33
        d_momy := 0
        d_momz := expr29
        d_Bx := (-1 * expr34)
        d_By := 0
        d_Bz := expr31
        d_energy := 0
      }
    flux_energy :=
      {
        d_rho := (((expr9 * expr31) + (expr36 * expr24)) - (Bx * ((Bx * expr24) + (By * expr25) + (Bz * expr32))))
        d_momx := (((expr11 * expr31) + (expr36 * expr26)) - (Bx * (expr28 + 0 + 0)))
        d_momy := ((expr12 * expr31) - (Bx * (0 + expr27 + 0)))
        d_momz := ((expr13 * expr31) - (Bx * (0 + 0 + expr33)))
        d_Bx := ((expr16 * expr31) - (((Bx * expr31) + (By * expr30) + (Bz * expr34)) + (Bx * (expr31 + 0 + 0))))
        d_By := ((expr18 * expr31) - (Bx * (0 + expr30 + 0)))
        d_Bz := ((expr20 * expr31) - (Bx * (0 + 0 + expr34)))
        d_energy := (((1 + expr21) * expr31) - (Bx * expr7))
      }
  }

noncomputable def yFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let expr1 := (rho * rho)
  let expr2 := ((rho * momy) / expr1)
  let expr3 := (-1 * By)
  let expr4 := (momy * momy)
  let expr5 := ((-1 * expr4) / expr1)
  let expr6 := (gas_gamma - 1)
  let expr7 := (momx * momx)
  let expr8 := (momz * momz)
  let expr9 := (0 + 0 + 0)
  let expr10 := ((1 / 2 : Real) * expr9)
  let expr11 := ((expr6 * (-1 * (((1 / 2 : Real) * (((-1 * expr7) / expr1) + expr5 + ((-1 * expr8) / expr1))) +
    expr10))) + expr10)
  let expr12 := ((expr6 * (-1 * (((1 / 2 : Real) * (((rho * (momx + momx)) / expr1) + 0 + 0)) + expr10))) + expr10)
  let expr13 := ((rho * (momy + momy)) / expr1)
  let expr14 := ((expr6 * (-1 * (((1 / 2 : Real) * (0 + expr13 + 0)) + expr10))) + expr10)
  let expr15 := ((expr6 * (-1 * (((1 / 2 : Real) * (0 + 0 + ((rho * (momz + momz)) / expr1))) + expr10))) + expr10)
  let expr16 := ((1 / 2 : Real) * ((Bx + Bx) + 0 + 0))
  let expr17 := ((expr6 * (-1 * (expr10 + expr16))) + expr16)
  let expr18 := (By + By)
  let expr19 := ((1 / 2 : Real) * (0 + expr18 + 0))
  let expr20 := ((expr6 * (-1 * (expr10 + expr19))) + expr19)
  let expr21 := ((1 / 2 : Real) * (0 + 0 + (Bz + Bz)))
  let expr22 := ((expr6 * (-1 * (expr10 + expr21))) + expr21)
  let expr23 := ((expr6 * (1 - (expr10 + expr10))) + expr10)
  let expr24 := ((-1 * momy) / expr1)
  let expr25 := ((-1 * momx) / expr1)
  let expr26 := (rho / expr1)
  let expr27 := (By * expr26)
  let expr28 := (-1 * expr27)
  let expr29 := (Bx * expr26)
  let expr30 := (momy / rho)
  let expr31 := (momx / rho)
  let expr32 := ((-1 * momz) / expr1)
  let expr33 := (Bz * expr26)
  let expr34 := (momz / rho)
  let expr35 := ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz)))
  let expr36 := (energy + ((expr6 * (energy - (((1 / 2 : Real) * ((expr7 / rho) + (expr4 / rho) + (expr8 / rho))) +
    expr35))) + expr35))
  {
    flux_rho :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 1
        d_momz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_energy := 0
      }
    flux_momx :=
      {
        d_rho := ((-1 * (momy * momx)) / expr1)
        d_momx := expr2
        d_momy := ((rho * momx) / expr1)
        d_momz := 0
        d_Bx := expr3
        d_By := (-1 * Bx)
        d_Bz := 0
        d_energy := 0
      }
    flux_momy :=
      {
        d_rho := (expr5 + expr11)
        d_momx := expr12
        d_momy := (expr13 + expr14)
        d_momz := expr15
        d_Bx := expr17
        d_By := (expr20 - expr18)
        d_Bz := expr22
        d_energy := expr23
      }
    flux_momz :=
      {
        d_rho := ((-1 * (momy * momz)) / expr1)
        d_momx := 0
        d_momy := ((rho * momz) / expr1)
        d_momz := expr2
        d_Bx := 0
        d_By := (-1 * Bz)
        d_Bz := expr3
        d_energy := 0
      }
    flux_Bx :=
      {
        d_rho := ((Bx * expr24) - (By * expr25))
        d_momx := expr28
        d_momy := expr29
        d_momz := 0
        d_Bx := expr30
        d_By := (-1 * expr31)
        d_Bz := 0
        d_energy := 0
      }
    flux_By :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 0
        d_momz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_energy := 0
      }
    flux_Bz :=
      {
        d_rho := ((Bz * expr24) - (By * expr32))
        d_momx := 0
        d_momy := expr33
        d_momz := expr28
        d_Bx := 0
        d_By := (-1 * expr34)
        d_Bz := expr30
        d_energy := 0
      }
    flux_energy :=
      {
        d_rho := (((expr11 * expr30) + (expr36 * expr24)) - (By * ((Bx * expr25) + (By * expr24) + (Bz * expr32))))
        d_momx := ((expr12 * expr30) - (By * (expr29 + 0 + 0)))
        d_momy := (((expr14 * expr30) + (expr36 * expr26)) - (By * (0 + expr27 + 0)))
        d_momz := ((expr15 * expr30) - (By * (0 + 0 + expr33)))
        d_Bx := ((expr17 * expr30) - (By * (expr31 + 0 + 0)))
        d_By := ((expr20 * expr30) - (((Bx * expr31) + (By * expr30) + (Bz * expr34)) + (By * (0 + expr30 + 0))))
        d_Bz := ((expr22 * expr30) - (By * (0 + 0 + expr34)))
        d_energy := (((1 + expr23) * expr30) - (By * expr9))
      }
  }

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians2D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
    yFluxJacobian := yFluxJacobianExprs C P U
  }

structure FluxJacobianEigen where
  lambda1 : Real
  lambda2 : Real
  lambda3 : Real
  lambda4 : Real
  lambda5 : Real
  lambda6 : Real
  lambda7 : Real
  lambda8 : Real

structure FluxJacobianEigendecomposition2D where
  xFluxJacobianEigen : FluxJacobianEigen
  yFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let expr1 := (momx / rho)
  let expr2 := (Bx * Bx)
  let expr3 := (By * By)
  let expr4 := (expr2 + expr3 + (Bz * Bz))
  let expr5 := ((Real.sqrt expr4) / (Real.sqrt rho))
  let expr6 := (expr5 * expr5)
  let expr7 := (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * expr4))))) / rho))
  let expr8 := (expr7 * expr7)
  let expr9 := (expr6 + expr8)
  let expr10 := (expr9 * expr9)
  let expr11 := (Real.sqrt (expr2 / rho))
  let expr12 := (Real.sqrt (expr10 - (4 * expr11 * expr11 * expr7 * expr7)))
  let expr13 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr8 + expr12)))
  let expr14 := (Real.sqrt ((1 / 2 : Real) * (expr9 - expr12)))
  let expr15 := (momy / rho)
  let expr16 := (Real.sqrt (expr3 / rho))
  let expr17 := (Real.sqrt (expr10 - (4 * expr16 * expr16 * expr7 * expr7)))
  let expr18 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr8 + expr17)))
  let expr19 := (Real.sqrt ((1 / 2 : Real) * (expr9 - expr17)))
  {
    lambda1 := (expr1 - expr13)
    lambda2 := (expr1 - expr14)
    lambda3 := (expr1 - expr11)
    lambda4 := expr1
    lambda5 := expr1
    lambda6 := (expr1 + expr11)
    lambda7 := (expr1 + expr14)
    lambda8 := (expr1 + expr13)
  }

noncomputable def yFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let expr1 := (momx / rho)
  let expr2 := (Bx * Bx)
  let expr3 := (By * By)
  let expr4 := (expr2 + expr3 + (Bz * Bz))
  let expr5 := ((Real.sqrt expr4) / (Real.sqrt rho))
  let expr6 := (expr5 * expr5)
  let expr7 := (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * expr4))))) / rho))
  let expr8 := (expr7 * expr7)
  let expr9 := (expr6 + expr8)
  let expr10 := (expr9 * expr9)
  let expr11 := (Real.sqrt (expr2 / rho))
  let expr12 := (Real.sqrt (expr10 - (4 * expr11 * expr11 * expr7 * expr7)))
  let expr13 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr8 + expr12)))
  let expr14 := (Real.sqrt ((1 / 2 : Real) * (expr9 - expr12)))
  let expr15 := (momy / rho)
  let expr16 := (Real.sqrt (expr3 / rho))
  let expr17 := (Real.sqrt (expr10 - (4 * expr16 * expr16 * expr7 * expr7)))
  let expr18 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr8 + expr17)))
  let expr19 := (Real.sqrt ((1 / 2 : Real) * (expr9 - expr17)))
  {
    lambda1 := (expr15 - expr18)
    lambda2 := (expr15 - expr19)
    lambda3 := (expr15 - expr16)
    lambda4 := expr15
    lambda5 := expr15
    lambda6 := (expr15 + expr16)
    lambda7 := (expr15 + expr19)
    lambda8 := (expr15 + expr18)
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition2D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
    yFluxJacobianEigen := yFluxJacobianEigenExprs C P U
  }

theorem xHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (xFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (xFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (xFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (xFluxJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (xFluxJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (xFluxJacobianEigenExprs C P U).lambda6) ∧
    (∃ r7 : Real, r7 = (xFluxJacobianEigenExprs C P U).lambda7) ∧
    (∃ r8 : Real, r8 = (xFluxJacobianEigenExprs C P U).lambda8) := by
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda4, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda5, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda6, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda7, rfl⟩
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda8, rfl⟩

theorem yHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (yFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (yFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (yFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (yFluxJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (yFluxJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (yFluxJacobianEigenExprs C P U).lambda6) ∧
    (∃ r7 : Real, r7 = (yFluxJacobianEigenExprs C P U).lambda7) ∧
    (∃ r8 : Real, r8 = (yFluxJacobianEigenExprs C P U).lambda8) := by
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda4, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda5, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda6, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda7, rfl⟩
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda8, rfl⟩

theorem xWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (xWaveSpeedExprs C P U).mu1) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (xWaveSpeedExprs C P U).mu2) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (xWaveSpeedExprs C P U).mu3) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (xWaveSpeedExprs C P U).mu4) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (xWaveSpeedExprs C P U).mu5) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (xWaveSpeedExprs C P U).mu6) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda6)) ∧
    ((abs (xWaveSpeedExprs C P U).mu7) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda7)) ∧
    ((abs (xWaveSpeedExprs C P U).mu8) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda8)) := by
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf

theorem yWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (yWaveSpeedExprs C P U).mu1) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (yWaveSpeedExprs C P U).mu2) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (yWaveSpeedExprs C P U).mu3) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (yWaveSpeedExprs C P U).mu4) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (yWaveSpeedExprs C P U).mu5) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (yWaveSpeedExprs C P U).mu6) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda6)) ∧
    ((abs (yWaveSpeedExprs C P U).mu7) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda7)) ∧
    ((abs (yWaveSpeedExprs C P U).mu8) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda8)) := by
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf

structure SpatialGradient where
  rho_x : Real
  momx_x : Real
  momy_x : Real
  momz_x : Real
  Bx_x : Real
  By_x : Real
  Bz_x : Real
  energy_x : Real
  rho_y : Real
  momx_y : Real
  momy_y : Real
  momz_y : Real
  Bx_y : Real
  By_y : Real
  Bz_y : Real
  energy_y : Real

structure DiffusiveFlux where
  diffusive_flux_rho : Real
  diffusive_flux_momx : Real
  diffusive_flux_momy : Real
  diffusive_flux_momz : Real
  diffusive_flux_Bx : Real
  diffusive_flux_By : Real
  diffusive_flux_Bz : Real
  diffusive_flux_energy : Real

structure DiffusiveFluxes2D where
  xDiffusiveFlux : DiffusiveFlux
  yDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let rho_x := DU.rho_x
  let momx_x := DU.momx_x
  let momy_x := DU.momy_x
  let momz_x := DU.momz_x
  let Bx_x := DU.Bx_x
  let By_x := DU.By_x
  let Bz_x := DU.Bz_x
  let energy_x := DU.energy_x
  let rho_y := DU.rho_y
  let momx_y := DU.momx_y
  let momy_y := DU.momy_y
  let momz_y := DU.momz_y
  let Bx_y := DU.Bx_y
  let By_y := DU.By_y
  let Bz_y := DU.Bz_y
  let energy_y := DU.energy_y

  {
    diffusive_flux_rho := 0
    diffusive_flux_momx := 0
    diffusive_flux_momy := 0
    diffusive_flux_momz := 0
    diffusive_flux_Bx := 0
    diffusive_flux_By := 0
    diffusive_flux_Bz := 0
    diffusive_flux_energy := 0
  }

noncomputable def yDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let rho_x := DU.rho_x
  let momx_x := DU.momx_x
  let momy_x := DU.momy_x
  let momz_x := DU.momz_x
  let Bx_x := DU.Bx_x
  let By_x := DU.By_x
  let Bz_x := DU.Bz_x
  let energy_x := DU.energy_x
  let rho_y := DU.rho_y
  let momx_y := DU.momx_y
  let momy_y := DU.momy_y
  let momz_y := DU.momz_y
  let Bx_y := DU.Bx_y
  let By_y := DU.By_y
  let Bz_y := DU.Bz_y
  let energy_y := DU.energy_y

  {
    diffusive_flux_rho := 0
    diffusive_flux_momx := 0
    diffusive_flux_momy := 0
    diffusive_flux_momz := 0
    diffusive_flux_Bx := 0
    diffusive_flux_By := 0
    diffusive_flux_Bz := 0
    diffusive_flux_energy := 0
  }

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes2D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
    yDiffusiveFlux := yDiffusiveFluxExprs C P U DU
  }

theorem xDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        rho_x := 0
        momx_x := 0
        momy_x := 0
        momz_x := 0
        Bx_x := 0
        By_x := 0
        Bz_x := 0
        energy_x := 0
        rho_y := 0
        momx_y := 0
        momy_y := 0
        momz_y := 0
        Bx_y := 0
        By_y := 0
        Bz_y := 0
        energy_y := 0
      }
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_rho) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_momx) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_momy) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_momz) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_energy) = 0 := by
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  . simp only [xDiffusiveFluxExprs] <;> ring_nf

theorem yDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        rho_x := 0
        momx_x := 0
        momy_x := 0
        momz_x := 0
        Bx_x := 0
        By_x := 0
        Bz_x := 0
        energy_x := 0
        rho_y := 0
        momx_y := 0
        momy_y := 0
        momz_y := 0
        Bx_y := 0
        By_y := 0
        Bz_y := 0
        energy_y := 0
      }
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_rho) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_momx) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_momy) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_momz) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_energy) = 0 := by
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  . simp only [yDiffusiveFluxExprs] <;> ring_nf

structure Source where
  source_rho : Real
  source_momx : Real
  source_momy : Real
  source_momz : Real
  source_Bx : Real
  source_By : Real
  source_Bz : Real
  source_energy : Real

noncomputable def SourceExprs (C : Coordinates) (P : Parameters) (U : State) : Source :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy

  {
    source_rho := 0
    source_momx := 0
    source_momy := 0
    source_momz := 0
    source_Bx := 0
    source_By := 0
    source_Bz := 0
    source_energy := 0
  }

structure SourceSpeed where
  mu1 : Real
  mu2 : Real
  mu3 : Real
  mu4 : Real
  mu5 : Real
  mu6 : Real
  mu7 : Real
  mu8 : Real

noncomputable def SourceSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : SourceSpeed :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy

  {
    mu1 := 0
    mu2 := 0
    mu3 := 0
    mu4 := 0
    mu5 := 0
    mu6 := 0
    mu7 := 0
  }

structure SourceJacobian where
  source_rho : StateGradient
  source_momx : StateGradient
  source_momy : StateGradient
  source_momz : StateGradient
  source_Bx : StateGradient
  source_By : StateGradient
  source_Bz : StateGradient
  source_energy : StateGradient

noncomputable def SourceJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobian :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy

  {
    source_rho :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 0
        d_momz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_energy := 0
      }
    source_momx :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 0
        d_momz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_energy := 0
      }
    source_momy :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 0
        d_momz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_energy := 0
      }
    source_momz :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 0
        d_momz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_energy := 0
      }
    source_Bx :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 0
        d_momz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_energy := 0
      }
    source_By :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 0
        d_momz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_energy := 0
      }
    source_Bz :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 0
        d_momz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_energy := 0
      }
    source_energy :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 0
        d_momz := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_energy := 0
      }
  }

structure SourceJacobianEigen where
  lambda1 : Real
  lambda2 : Real
  lambda3 : Real
  lambda4 : Real
  lambda5 : Real
  lambda6 : Real
  lambda7 : Real
  lambda8 : Real

noncomputable def SourceJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobianEigen :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy

  {
    lambda1 := 0
    lambda2 := 0
    lambda3 := 0
    lambda4 := 0
    lambda5 := 0
    lambda6 := 0
    lambda7 := 0
  }

theorem SourceHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (SourceJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (SourceJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (SourceJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (SourceJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (SourceJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (SourceJacobianEigenExprs C P U).lambda6) ∧
    (∃ r7 : Real, r7 = (SourceJacobianEigenExprs C P U).lambda7) := by
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda3, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda4, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda5, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda6, rfl⟩
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda7, rfl⟩

theorem SourceStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (SourceSpeedExprs C P U).mu1) ≥ (abs (SourceJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (SourceSpeedExprs C P U).mu2) ≥ (abs (SourceJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (SourceSpeedExprs C P U).mu3) ≥ (abs (SourceJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (SourceSpeedExprs C P U).mu4) ≥ (abs (SourceJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (SourceSpeedExprs C P U).mu5) ≥ (abs (SourceJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (SourceSpeedExprs C P U).mu6) ≥ (abs (SourceJacobianEigenExprs C P U).lambda6)) ∧
    ((abs (SourceSpeedExprs C P U).mu7) ≥ (abs (SourceJacobianEigenExprs C P U).lambda7)) := by
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf

end ideal_mhd_2d

namespace ideal_mhd_2d_hll

open ideal_mhd_2d

structure Wave where
  wave_rho : Real
  wave_momx : Real
  wave_momy : Real
  wave_momz : Real
  wave_Bx : Real
  wave_By : Real
  wave_Bz : Real
  wave_energy : Real

structure WaveFamily where
  wave1 : Wave
  wave2 : Wave

structure Waves2D where
  xWaveFamily : WaveFamily
  yWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let rho_L := UL.rho
  let rho_R := UR.rho
  let momx_L := UL.momx
  let momx_R := UR.momx
  let momy_L := UL.momy
  let momy_R := UR.momy
  let momz_L := UL.momz
  let momz_R := UR.momz
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let energy_L := UL.energy
  let energy_R := UR.energy
  let gas_gamma := P.gas_gamma
  let expr1 := (rho_R - rho_L)
  let expr2 := ((1 / 2 : Real) * expr1)
  let expr3 := (momx_L / rho_L)
  let expr4 := (Bx_L * Bx_L)
  let expr5 := (By_L * By_L)
  let expr6 := (expr4 + expr5 + (Bz_L * Bz_L))
  let expr7 := ((Real.sqrt expr6) / (Real.sqrt rho_L))
  let expr8 := (expr7 * expr7)
  let expr9 := (gas_gamma - 1)
  let expr10 := ((momx_L * momx_L) / rho_L)
  let expr11 := ((momy_L * momy_L) / rho_L)
  let expr12 := ((1 / 2 : Real) * expr6)
  let expr13 := (expr9 * (energy_L - (((1 / 2 : Real) * (expr10 + expr11 + ((momz_L * momz_L) / rho_L))) + expr12)))
  let expr14 := (Real.sqrt ((gas_gamma * expr13) / rho_L))
  let expr15 := (expr14 * expr14)
  let expr16 := (expr8 + expr15)
  let expr17 := (expr16 * expr16)
  let expr18 := (Real.sqrt (expr4 / rho_L))
  let expr19 := (Real.sqrt ((1 / 2 : Real) * (expr8 + expr15 + (Real.sqrt (expr17 - (4 * expr18 * expr18 * expr14 *
    expr14))))))
  let expr20 := (momx_R / rho_R)
  let expr21 := (Bx_R * Bx_R)
  let expr22 := (By_R * By_R)
  let expr23 := (expr21 + expr22 + (Bz_R * Bz_R))
  let expr24 := ((Real.sqrt expr23) / (Real.sqrt rho_R))
  let expr25 := (expr24 * expr24)
  let expr26 := ((momx_R * momx_R) / rho_R)
  let expr27 := ((momy_R * momy_R) / rho_R)
  let expr28 := ((1 / 2 : Real) * expr23)
  let expr29 := (expr9 * (energy_R - (((1 / 2 : Real) * (expr26 + expr27 + ((momz_R * momz_R) / rho_R))) + expr28)))
  let expr30 := (Real.sqrt ((gas_gamma * expr29) / rho_R))
  let expr31 := (expr30 * expr30)
  let expr32 := (expr25 + expr31)
  let expr33 := (expr32 * expr32)
  let expr34 := (Real.sqrt (expr21 / rho_R))
  let expr35 := (Real.sqrt ((1 / 2 : Real) * (expr25 + expr31 + (Real.sqrt (expr33 - (4 * expr34 * expr34 * expr30 *
    expr30))))))
  let expr36 := (min (expr3 - expr19) (expr20 - expr35))
  let expr37 := (max (expr3 + expr19) (expr20 + expr35))
  let expr38 := (expr36 + expr37)
  let expr39 := (momx_R - momx_L)
  let expr40 := (expr37 - expr36)
  let expr41 := ((((1 / 2 : Real) * (expr38 * expr1)) - expr39) / expr40)
  let expr42 := ((1 / 2 : Real) * expr39)
  let expr43 := (expr29 + expr28)
  let expr44 := (expr13 + expr12)
  let expr45 := ((((1 / 2 : Real) * (expr38 * expr39)) - (((expr26 + expr43) - expr21) - ((expr10 + expr44) - expr4))) /
    expr40)
  let expr46 := (momy_R - momy_L)
  let expr47 := ((1 / 2 : Real) * expr46)
  let expr48 := ((((1 / 2 : Real) * (expr38 * expr46)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L *
    momy_L) / rho_L) - (Bx_L * By_L)))) / expr40)
  let expr49 := (momz_R - momz_L)
  let expr50 := ((1 / 2 : Real) * expr49)
  let expr51 := ((((1 / 2 : Real) * (expr38 * expr49)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L *
    momz_L) / rho_L) - (Bx_L * Bz_L)))) / expr40)
  let expr52 := (Bx_R - Bx_L)
  let expr53 := ((1 / 2 : Real) * expr52)
  let expr54 := (0 - 0)
  let expr55 := ((((1 / 2 : Real) * (expr38 * expr52)) - expr54) / expr40)
  let expr56 := (By_R - By_L)
  let expr57 := ((1 / 2 : Real) * expr56)
  let expr58 := (By_R * expr20)
  let expr59 := (momy_R / rho_R)
  let expr60 := (Bx_R * expr59)
  let expr61 := (By_L * expr3)
  let expr62 := (momy_L / rho_L)
  let expr63 := (Bx_L * expr62)
  let expr64 := ((((1 / 2 : Real) * (expr38 * expr56)) - ((expr58 - expr60) - (expr61 - expr63))) / expr40)
  let expr65 := (Bz_R - Bz_L)
  let expr66 := ((1 / 2 : Real) * expr65)
  let expr67 := (momz_R / rho_R)
  let expr68 := (momz_L / rho_L)
  let expr69 := ((((1 / 2 : Real) * (expr38 * expr65)) - (((Bz_R * expr20) - (Bx_R * expr67)) - ((Bz_L * expr3) - (Bx_L
    * expr68)))) / expr40)
  let expr70 := (energy_R - energy_L)
  let expr71 := ((1 / 2 : Real) * expr70)
  let expr72 := (energy_R + expr43)
  let expr73 := ((Bx_R * expr20) + (By_R * expr59) + (Bz_R * expr67))
  let expr74 := (energy_L + expr44)
  let expr75 := ((Bx_L * expr3) + (By_L * expr62) + (Bz_L * expr68))
  let expr76 := ((((1 / 2 : Real) * (expr38 * expr70)) - (((expr72 * expr20) - (Bx_R * expr73)) - ((expr74 * expr3) -
    (Bx_L * expr75)))) / expr40)
  let expr77 := (Real.sqrt (expr5 / rho_L))
  let expr78 := (Real.sqrt ((1 / 2 : Real) * (expr8 + expr15 + (Real.sqrt (expr17 - (4 * expr77 * expr77 * expr14 *
    expr14))))))
  let expr79 := (Real.sqrt (expr22 / rho_R))
  let expr80 := (Real.sqrt ((1 / 2 : Real) * (expr25 + expr31 + (Real.sqrt (expr33 - (4 * expr79 * expr79 * expr30 *
    expr30))))))
  let expr81 := (min (expr62 - expr78) (expr59 - expr80))
  let expr82 := (max (expr62 + expr78) (expr59 + expr80))
  let expr83 := (expr81 + expr82)
  let expr84 := (expr82 - expr81)
  let expr85 := ((((1 / 2 : Real) * (expr83 * expr1)) - expr46) / expr84)
  let expr86 := ((((1 / 2 : Real) * (expr83 * expr39)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L *
    momx_L) / rho_L) - (By_L * Bx_L)))) / expr84)
  let expr87 := ((((1 / 2 : Real) * (expr83 * expr46)) - (((expr27 + expr43) - expr22) - ((expr11 + expr44) - expr5))) /
    expr84)
  let expr88 := ((((1 / 2 : Real) * (expr83 * expr49)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L *
    momz_L) / rho_L) - (By_L * Bz_L)))) / expr84)
  let expr89 := ((((1 / 2 : Real) * (expr83 * expr52)) - ((expr60 - expr58) - (expr63 - expr61))) / expr84)
  let expr90 := ((((1 / 2 : Real) * (expr83 * expr56)) - expr54) / expr84)
  let expr91 := ((((1 / 2 : Real) * (expr83 * expr65)) - (((Bz_R * expr59) - (By_R * expr67)) - ((Bz_L * expr62) - (By_L
    * expr68)))) / expr84)
  let expr92 := ((((1 / 2 : Real) * (expr83 * expr70)) - (((expr72 * expr59) - (By_R * expr73)) - ((expr74 * expr62) -
    (By_L * expr75)))) / expr84)
  {
    wave1 :=
      {
        wave_rho := (expr2 + expr41)
        wave_momx := (expr42 + expr45)
        wave_momy := (expr47 + expr48)
        wave_momz := (expr50 + expr51)
        wave_Bx := (expr53 + expr55)
        wave_By := (expr57 + expr64)
        wave_Bz := (expr66 + expr69)
        wave_energy := (expr71 + expr76)
      }
    wave2 :=
      {
        wave_rho := (expr2 - expr41)
        wave_momx := (expr42 - expr45)
        wave_momy := (expr47 - expr48)
        wave_momz := (expr50 - expr51)
        wave_Bx := (expr53 - expr55)
        wave_By := (expr57 - expr64)
        wave_Bz := (expr66 - expr69)
        wave_energy := (expr71 - expr76)
      }
  }

noncomputable def yWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let rho_L := UL.rho
  let rho_R := UR.rho
  let momx_L := UL.momx
  let momx_R := UR.momx
  let momy_L := UL.momy
  let momy_R := UR.momy
  let momz_L := UL.momz
  let momz_R := UR.momz
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let energy_L := UL.energy
  let energy_R := UR.energy
  let gas_gamma := P.gas_gamma
  let expr1 := (rho_R - rho_L)
  let expr2 := ((1 / 2 : Real) * expr1)
  let expr3 := (momx_L / rho_L)
  let expr4 := (Bx_L * Bx_L)
  let expr5 := (By_L * By_L)
  let expr6 := (expr4 + expr5 + (Bz_L * Bz_L))
  let expr7 := ((Real.sqrt expr6) / (Real.sqrt rho_L))
  let expr8 := (expr7 * expr7)
  let expr9 := (gas_gamma - 1)
  let expr10 := ((momx_L * momx_L) / rho_L)
  let expr11 := ((momy_L * momy_L) / rho_L)
  let expr12 := ((1 / 2 : Real) * expr6)
  let expr13 := (expr9 * (energy_L - (((1 / 2 : Real) * (expr10 + expr11 + ((momz_L * momz_L) / rho_L))) + expr12)))
  let expr14 := (Real.sqrt ((gas_gamma * expr13) / rho_L))
  let expr15 := (expr14 * expr14)
  let expr16 := (expr8 + expr15)
  let expr17 := (expr16 * expr16)
  let expr18 := (Real.sqrt (expr4 / rho_L))
  let expr19 := (Real.sqrt ((1 / 2 : Real) * (expr8 + expr15 + (Real.sqrt (expr17 - (4 * expr18 * expr18 * expr14 *
    expr14))))))
  let expr20 := (momx_R / rho_R)
  let expr21 := (Bx_R * Bx_R)
  let expr22 := (By_R * By_R)
  let expr23 := (expr21 + expr22 + (Bz_R * Bz_R))
  let expr24 := ((Real.sqrt expr23) / (Real.sqrt rho_R))
  let expr25 := (expr24 * expr24)
  let expr26 := ((momx_R * momx_R) / rho_R)
  let expr27 := ((momy_R * momy_R) / rho_R)
  let expr28 := ((1 / 2 : Real) * expr23)
  let expr29 := (expr9 * (energy_R - (((1 / 2 : Real) * (expr26 + expr27 + ((momz_R * momz_R) / rho_R))) + expr28)))
  let expr30 := (Real.sqrt ((gas_gamma * expr29) / rho_R))
  let expr31 := (expr30 * expr30)
  let expr32 := (expr25 + expr31)
  let expr33 := (expr32 * expr32)
  let expr34 := (Real.sqrt (expr21 / rho_R))
  let expr35 := (Real.sqrt ((1 / 2 : Real) * (expr25 + expr31 + (Real.sqrt (expr33 - (4 * expr34 * expr34 * expr30 *
    expr30))))))
  let expr36 := (min (expr3 - expr19) (expr20 - expr35))
  let expr37 := (max (expr3 + expr19) (expr20 + expr35))
  let expr38 := (expr36 + expr37)
  let expr39 := (momx_R - momx_L)
  let expr40 := (expr37 - expr36)
  let expr41 := ((((1 / 2 : Real) * (expr38 * expr1)) - expr39) / expr40)
  let expr42 := ((1 / 2 : Real) * expr39)
  let expr43 := (expr29 + expr28)
  let expr44 := (expr13 + expr12)
  let expr45 := ((((1 / 2 : Real) * (expr38 * expr39)) - (((expr26 + expr43) - expr21) - ((expr10 + expr44) - expr4))) /
    expr40)
  let expr46 := (momy_R - momy_L)
  let expr47 := ((1 / 2 : Real) * expr46)
  let expr48 := ((((1 / 2 : Real) * (expr38 * expr46)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L *
    momy_L) / rho_L) - (Bx_L * By_L)))) / expr40)
  let expr49 := (momz_R - momz_L)
  let expr50 := ((1 / 2 : Real) * expr49)
  let expr51 := ((((1 / 2 : Real) * (expr38 * expr49)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L *
    momz_L) / rho_L) - (Bx_L * Bz_L)))) / expr40)
  let expr52 := (Bx_R - Bx_L)
  let expr53 := ((1 / 2 : Real) * expr52)
  let expr54 := (0 - 0)
  let expr55 := ((((1 / 2 : Real) * (expr38 * expr52)) - expr54) / expr40)
  let expr56 := (By_R - By_L)
  let expr57 := ((1 / 2 : Real) * expr56)
  let expr58 := (By_R * expr20)
  let expr59 := (momy_R / rho_R)
  let expr60 := (Bx_R * expr59)
  let expr61 := (By_L * expr3)
  let expr62 := (momy_L / rho_L)
  let expr63 := (Bx_L * expr62)
  let expr64 := ((((1 / 2 : Real) * (expr38 * expr56)) - ((expr58 - expr60) - (expr61 - expr63))) / expr40)
  let expr65 := (Bz_R - Bz_L)
  let expr66 := ((1 / 2 : Real) * expr65)
  let expr67 := (momz_R / rho_R)
  let expr68 := (momz_L / rho_L)
  let expr69 := ((((1 / 2 : Real) * (expr38 * expr65)) - (((Bz_R * expr20) - (Bx_R * expr67)) - ((Bz_L * expr3) - (Bx_L
    * expr68)))) / expr40)
  let expr70 := (energy_R - energy_L)
  let expr71 := ((1 / 2 : Real) * expr70)
  let expr72 := (energy_R + expr43)
  let expr73 := ((Bx_R * expr20) + (By_R * expr59) + (Bz_R * expr67))
  let expr74 := (energy_L + expr44)
  let expr75 := ((Bx_L * expr3) + (By_L * expr62) + (Bz_L * expr68))
  let expr76 := ((((1 / 2 : Real) * (expr38 * expr70)) - (((expr72 * expr20) - (Bx_R * expr73)) - ((expr74 * expr3) -
    (Bx_L * expr75)))) / expr40)
  let expr77 := (Real.sqrt (expr5 / rho_L))
  let expr78 := (Real.sqrt ((1 / 2 : Real) * (expr8 + expr15 + (Real.sqrt (expr17 - (4 * expr77 * expr77 * expr14 *
    expr14))))))
  let expr79 := (Real.sqrt (expr22 / rho_R))
  let expr80 := (Real.sqrt ((1 / 2 : Real) * (expr25 + expr31 + (Real.sqrt (expr33 - (4 * expr79 * expr79 * expr30 *
    expr30))))))
  let expr81 := (min (expr62 - expr78) (expr59 - expr80))
  let expr82 := (max (expr62 + expr78) (expr59 + expr80))
  let expr83 := (expr81 + expr82)
  let expr84 := (expr82 - expr81)
  let expr85 := ((((1 / 2 : Real) * (expr83 * expr1)) - expr46) / expr84)
  let expr86 := ((((1 / 2 : Real) * (expr83 * expr39)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L *
    momx_L) / rho_L) - (By_L * Bx_L)))) / expr84)
  let expr87 := ((((1 / 2 : Real) * (expr83 * expr46)) - (((expr27 + expr43) - expr22) - ((expr11 + expr44) - expr5))) /
    expr84)
  let expr88 := ((((1 / 2 : Real) * (expr83 * expr49)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L *
    momz_L) / rho_L) - (By_L * Bz_L)))) / expr84)
  let expr89 := ((((1 / 2 : Real) * (expr83 * expr52)) - ((expr60 - expr58) - (expr63 - expr61))) / expr84)
  let expr90 := ((((1 / 2 : Real) * (expr83 * expr56)) - expr54) / expr84)
  let expr91 := ((((1 / 2 : Real) * (expr83 * expr65)) - (((Bz_R * expr59) - (By_R * expr67)) - ((Bz_L * expr62) - (By_L
    * expr68)))) / expr84)
  let expr92 := ((((1 / 2 : Real) * (expr83 * expr70)) - (((expr72 * expr59) - (By_R * expr73)) - ((expr74 * expr62) -
    (By_L * expr75)))) / expr84)
  {
    wave1 :=
      {
        wave_rho := (expr2 + expr85)
        wave_momx := (expr42 + expr86)
        wave_momy := (expr47 + expr87)
        wave_momz := (expr50 + expr88)
        wave_Bx := (expr53 + expr89)
        wave_By := (expr57 + expr90)
        wave_Bz := (expr66 + expr91)
        wave_energy := (expr71 + expr92)
      }
    wave2 :=
      {
        wave_rho := (expr2 - expr85)
        wave_momx := (expr42 - expr86)
        wave_momy := (expr47 - expr87)
        wave_momz := (expr50 - expr88)
        wave_Bx := (expr53 - expr89)
        wave_By := (expr57 - expr90)
        wave_Bz := (expr66 - expr91)
        wave_energy := (expr71 - expr92)
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves2D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
    yWaveFamily := yWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_rho) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_rho) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_momx) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_momx) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_momy) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_momy) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_momz) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_momz) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Bx) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bx) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_By) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_By) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Bz) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_energy) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_energy) = 0 := by
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp

theorem yWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((yWaveFamilyExprs C C U U P).wave1.wave_rho) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_rho) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_momx) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_momx) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_momy) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_momy) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_momz) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_momz) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Bx) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Bx) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_By) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_By) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Bz) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_energy) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_energy) = 0 := by
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp

structure StateJump where
  jump_rho : Real
  jump_momx : Real
  jump_momy : Real
  jump_momz : Real
  jump_Bx : Real
  jump_By : Real
  jump_Bz : Real
  jump_energy : Real

structure StateJumps2D where
  xStateJump : StateJump
  yStateJump : StateJump

noncomputable def xStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let rho_L := UL.rho
  let rho_R := UR.rho
  let momx_L := UL.momx
  let momx_R := UR.momx
  let momy_L := UL.momy
  let momy_R := UR.momy
  let momz_L := UL.momz
  let momz_R := UR.momz
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let energy_L := UL.energy
  let energy_R := UR.energy
  {
    jump_rho := rho_R - rho_L
    jump_momx := momx_R - momx_L
    jump_momy := momy_R - momy_L
    jump_momz := momz_R - momz_L
    jump_Bx := Bx_R - Bx_L
    jump_By := By_R - By_L
    jump_Bz := Bz_R - Bz_L
    jump_energy := energy_R - energy_L
  }

noncomputable def yStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let rho_L := UL.rho
  let rho_R := UR.rho
  let momx_L := UL.momx
  let momx_R := UR.momx
  let momy_L := UL.momy
  let momy_R := UR.momy
  let momz_L := UL.momz
  let momz_R := UR.momz
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let energy_L := UL.energy
  let energy_R := UR.energy
  {
    jump_rho := rho_R - rho_L
    jump_momx := momx_R - momx_L
    jump_momy := momy_R - momy_L
    jump_momz := momz_R - momz_L
    jump_Bx := Bx_R - Bx_L
    jump_By := By_R - By_L
    jump_Bz := Bz_R - Bz_L
    jump_energy := energy_R - energy_L
  }

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps2D :=
  {
    xStateJump := xStateJumpExprs UL UR
    yStateJump := yStateJumpExprs UL UR
  }

structure WaveSum where
  wave_sum_rho : Real
  wave_sum_momx : Real
  wave_sum_momy : Real
  wave_sum_momz : Real
  wave_sum_Bx : Real
  wave_sum_By : Real
  wave_sum_Bz : Real
  wave_sum_energy : Real

structure WaveSums2D where
  xWaveSum : WaveSum
  yWaveSum : WaveSum

noncomputable def xWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_rho := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_rho + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_rho
    wave_sum_momx := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_momx + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_momx
    wave_sum_momy := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_momy + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_momy
    wave_sum_momz := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_momz + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_momz
    wave_sum_Bx := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx
    wave_sum_By := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_By + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_By
    wave_sum_Bz := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz
    wave_sum_energy := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_energy + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_energy
  }

noncomputable def yWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_rho := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_rho + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_rho
    wave_sum_momx := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_momx + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_momx
    wave_sum_momy := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_momy + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_momy
    wave_sum_momz := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_momz + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_momz
    wave_sum_Bx := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx
    wave_sum_By := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_By + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_By
    wave_sum_Bz := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz
    wave_sum_energy := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_energy + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_energy
  }

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums2D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
    yWaveSum := yWaveSumExprs CL CR UL UR P
  }

theorem xWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((xStateJumpExprs UL UR).jump_rho = (xWaveSumExprs CL CR UL UR P).wave_sum_rho) ∧
    ((xStateJumpExprs UL UR).jump_momx = (xWaveSumExprs CL CR UL UR P).wave_sum_momx) ∧
    ((xStateJumpExprs UL UR).jump_momy = (xWaveSumExprs CL CR UL UR P).wave_sum_momy) ∧
    ((xStateJumpExprs UL UR).jump_momz = (xWaveSumExprs CL CR UL UR P).wave_sum_momz) ∧
    ((xStateJumpExprs UL UR).jump_Bx = (xWaveSumExprs CL CR UL UR P).wave_sum_Bx) ∧
    ((xStateJumpExprs UL UR).jump_By = (xWaveSumExprs CL CR UL UR P).wave_sum_By) ∧
    ((xStateJumpExprs UL UR).jump_Bz = (xWaveSumExprs CL CR UL UR P).wave_sum_Bz) ∧
    ((xStateJumpExprs UL UR).jump_energy = (xWaveSumExprs CL CR UL UR P).wave_sum_energy) := by
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)

theorem yWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((yStateJumpExprs UL UR).jump_rho = (yWaveSumExprs CL CR UL UR P).wave_sum_rho) ∧
    ((yStateJumpExprs UL UR).jump_momx = (yWaveSumExprs CL CR UL UR P).wave_sum_momx) ∧
    ((yStateJumpExprs UL UR).jump_momy = (yWaveSumExprs CL CR UL UR P).wave_sum_momy) ∧
    ((yStateJumpExprs UL UR).jump_momz = (yWaveSumExprs CL CR UL UR P).wave_sum_momz) ∧
    ((yStateJumpExprs UL UR).jump_Bx = (yWaveSumExprs CL CR UL UR P).wave_sum_Bx) ∧
    ((yStateJumpExprs UL UR).jump_By = (yWaveSumExprs CL CR UL UR P).wave_sum_By) ∧
    ((yStateJumpExprs UL UR).jump_Bz = (yWaveSumExprs CL CR UL UR P).wave_sum_Bz) ∧
    ((yStateJumpExprs UL UR).jump_energy = (yWaveSumExprs CL CR UL UR P).wave_sum_energy) := by
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds2D where
  xSpeedFamily : SpeedFamily
  ySpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let rho_L := UL.rho
  let rho_R := UR.rho
  let momx_L := UL.momx
  let momx_R := UR.momx
  let momy_L := UL.momy
  let momy_R := UR.momy
  let momz_L := UL.momz
  let momz_R := UR.momz
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let energy_L := UL.energy
  let energy_R := UR.energy
  let gas_gamma := P.gas_gamma
  let expr1 := (momx_L / rho_L)
  let expr2 := (Bx_L * Bx_L)
  let expr3 := (By_L * By_L)
  let expr4 := (expr2 + expr3 + (Bz_L * Bz_L))
  let expr5 := ((Real.sqrt expr4) / (Real.sqrt rho_L))
  let expr6 := (expr5 * expr5)
  let expr7 := (gas_gamma - 1)
  let expr8 := (Real.sqrt ((gas_gamma * (expr7 * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L
    * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * expr4))))) / rho_L))
  let expr9 := (expr8 * expr8)
  let expr10 := (expr6 + expr9)
  let expr11 := (expr10 * expr10)
  let expr12 := (Real.sqrt (expr2 / rho_L))
  let expr13 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr9 + (Real.sqrt (expr11 - (4 * expr12 * expr12 * expr8 *
    expr8))))))
  let expr14 := (momx_R / rho_R)
  let expr15 := (Bx_R * Bx_R)
  let expr16 := (By_R * By_R)
  let expr17 := (expr15 + expr16 + (Bz_R * Bz_R))
  let expr18 := ((Real.sqrt expr17) / (Real.sqrt rho_R))
  let expr19 := (expr18 * expr18)
  let expr20 := (Real.sqrt ((gas_gamma * (expr7 * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R
    * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * expr17))))) / rho_R))
  let expr21 := (expr20 * expr20)
  let expr22 := (expr19 + expr21)
  let expr23 := (expr22 * expr22)
  let expr24 := (Real.sqrt (expr15 / rho_R))
  let expr25 := (Real.sqrt ((1 / 2 : Real) * (expr19 + expr21 + (Real.sqrt (expr23 - (4 * expr24 * expr24 * expr20 *
    expr20))))))
  let expr26 := (momy_L / rho_L)
  let expr27 := (Real.sqrt (expr3 / rho_L))
  let expr28 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr9 + (Real.sqrt (expr11 - (4 * expr27 * expr27 * expr8 *
    expr8))))))
  let expr29 := (momy_R / rho_R)
  let expr30 := (Real.sqrt (expr16 / rho_R))
  let expr31 := (Real.sqrt ((1 / 2 : Real) * (expr19 + expr21 + (Real.sqrt (expr23 - (4 * expr30 * expr30 * expr20 *
    expr20))))))
  {
    speed1 := (min (expr1 - expr13) (expr14 - expr25))
    speed2 := (max (expr1 + expr13) (expr14 + expr25))
  }

noncomputable def ySpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let rho_L := UL.rho
  let rho_R := UR.rho
  let momx_L := UL.momx
  let momx_R := UR.momx
  let momy_L := UL.momy
  let momy_R := UR.momy
  let momz_L := UL.momz
  let momz_R := UR.momz
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let energy_L := UL.energy
  let energy_R := UR.energy
  let gas_gamma := P.gas_gamma
  let expr1 := (momx_L / rho_L)
  let expr2 := (Bx_L * Bx_L)
  let expr3 := (By_L * By_L)
  let expr4 := (expr2 + expr3 + (Bz_L * Bz_L))
  let expr5 := ((Real.sqrt expr4) / (Real.sqrt rho_L))
  let expr6 := (expr5 * expr5)
  let expr7 := (gas_gamma - 1)
  let expr8 := (Real.sqrt ((gas_gamma * (expr7 * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L
    * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * expr4))))) / rho_L))
  let expr9 := (expr8 * expr8)
  let expr10 := (expr6 + expr9)
  let expr11 := (expr10 * expr10)
  let expr12 := (Real.sqrt (expr2 / rho_L))
  let expr13 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr9 + (Real.sqrt (expr11 - (4 * expr12 * expr12 * expr8 *
    expr8))))))
  let expr14 := (momx_R / rho_R)
  let expr15 := (Bx_R * Bx_R)
  let expr16 := (By_R * By_R)
  let expr17 := (expr15 + expr16 + (Bz_R * Bz_R))
  let expr18 := ((Real.sqrt expr17) / (Real.sqrt rho_R))
  let expr19 := (expr18 * expr18)
  let expr20 := (Real.sqrt ((gas_gamma * (expr7 * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R
    * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * expr17))))) / rho_R))
  let expr21 := (expr20 * expr20)
  let expr22 := (expr19 + expr21)
  let expr23 := (expr22 * expr22)
  let expr24 := (Real.sqrt (expr15 / rho_R))
  let expr25 := (Real.sqrt ((1 / 2 : Real) * (expr19 + expr21 + (Real.sqrt (expr23 - (4 * expr24 * expr24 * expr20 *
    expr20))))))
  let expr26 := (momy_L / rho_L)
  let expr27 := (Real.sqrt (expr3 / rho_L))
  let expr28 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr9 + (Real.sqrt (expr11 - (4 * expr27 * expr27 * expr8 *
    expr8))))))
  let expr29 := (momy_R / rho_R)
  let expr30 := (Real.sqrt (expr16 / rho_R))
  let expr31 := (Real.sqrt ((1 / 2 : Real) * (expr19 + expr21 + (Real.sqrt (expr23 - (4 * expr30 * expr30 * expr20 *
    expr20))))))
  {
    speed1 := (min (expr26 - expr28) (expr29 - expr31))
    speed2 := (max (expr26 + expr28) (expr29 + expr31))
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds2D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
    ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P
  }

structure Fluctuation where
  fluctuation_rho : Real
  fluctuation_momx : Real
  fluctuation_momy : Real
  fluctuation_momz : Real
  fluctuation_Bx : Real
  fluctuation_By : Real
  fluctuation_Bz : Real
  fluctuation_energy : Real

structure Fluctuations2D where
  xFluctuation : Fluctuation
  yFluctuation : Fluctuation

noncomputable def xLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_rho := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_rho * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_rho * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_momx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_momx * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_momx * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_momy := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_momy * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_momy * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_momz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_momz * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_momz * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_energy := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_energy * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_energy * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def yLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_rho := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_rho * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_rho * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_momx := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_momx * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_momx * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_momy := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_momy * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_momy * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_momz := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_momz * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_momz * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_energy := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_energy * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_energy * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def xRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_rho := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_rho * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_rho * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_momx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_momx * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_momx * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_momy := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_momy * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_momy * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_momz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_momz * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_momz * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_energy := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_energy * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_energy * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def yRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_rho := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_rho * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_rho * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_momx := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_momx * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_momx * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_momy := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_momy * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_momy * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_momz := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_momz * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_momz * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_energy := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_energy * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_energy * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations2D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
    yFluctuation := yLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations2D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
    yFluctuation := yRightFluctuationExprs CL CR UL UR P
  }

theorem xLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftFluctuationExprs C C U U P).fluctuation_rho) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_momx) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_momy) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_momz) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_energy) = 0 := by
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftFluctuationExprs C C U U P).fluctuation_rho) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_momx) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_momy) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_momz) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_energy) = 0 := by
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_rho) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_momx) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_momy) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_momz) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_energy) = 0 := by
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightFluctuationExprs C C U U P).fluctuation_rho) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_momx) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_momy) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_momz) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_energy) = 0 := by
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

structure FluxJump where
  flux_jump_rho : Real
  flux_jump_momx : Real
  flux_jump_momy : Real
  flux_jump_momz : Real
  flux_jump_Bx : Real
  flux_jump_By : Real
  flux_jump_Bz : Real
  flux_jump_energy : Real

structure FluxJumps2D where
  xFluxJump : FluxJump
  yFluxJump : FluxJump

noncomputable def xFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_rho := (xFluxExprs CR P UR).flux_rho - (xFluxExprs CL P UL).flux_rho
    flux_jump_momx := (xFluxExprs CR P UR).flux_momx - (xFluxExprs CL P UL).flux_momx
    flux_jump_momy := (xFluxExprs CR P UR).flux_momy - (xFluxExprs CL P UL).flux_momy
    flux_jump_momz := (xFluxExprs CR P UR).flux_momz - (xFluxExprs CL P UL).flux_momz
    flux_jump_Bx := (xFluxExprs CR P UR).flux_Bx - (xFluxExprs CL P UL).flux_Bx
    flux_jump_By := (xFluxExprs CR P UR).flux_By - (xFluxExprs CL P UL).flux_By
    flux_jump_Bz := (xFluxExprs CR P UR).flux_Bz - (xFluxExprs CL P UL).flux_Bz
    flux_jump_energy := (xFluxExprs CR P UR).flux_energy - (xFluxExprs CL P UL).flux_energy
  }

noncomputable def yFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_rho := (yFluxExprs CR P UR).flux_rho - (yFluxExprs CL P UL).flux_rho
    flux_jump_momx := (yFluxExprs CR P UR).flux_momx - (yFluxExprs CL P UL).flux_momx
    flux_jump_momy := (yFluxExprs CR P UR).flux_momy - (yFluxExprs CL P UL).flux_momy
    flux_jump_momz := (yFluxExprs CR P UR).flux_momz - (yFluxExprs CL P UL).flux_momz
    flux_jump_Bx := (yFluxExprs CR P UR).flux_Bx - (yFluxExprs CL P UL).flux_Bx
    flux_jump_By := (yFluxExprs CR P UR).flux_By - (yFluxExprs CL P UL).flux_By
    flux_jump_Bz := (yFluxExprs CR P UR).flux_Bz - (yFluxExprs CL P UL).flux_Bz
    flux_jump_energy := (yFluxExprs CR P UR).flux_energy - (yFluxExprs CL P UL).flux_energy
  }

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps2D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
    yFluxJump := yFluxJumpExprs CL CR UL UR P
  }

structure FluctuationSum where
  fluctuation_sum_rho : Real
  fluctuation_sum_momx : Real
  fluctuation_sum_momy : Real
  fluctuation_sum_momz : Real
  fluctuation_sum_Bx : Real
  fluctuation_sum_By : Real
  fluctuation_sum_Bz : Real
  fluctuation_sum_energy : Real

structure FluctuationSums2D where
  xFluctuationSum : FluctuationSum
  yFluctuationSum : FluctuationSum

noncomputable def xFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_rho := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_rho + (xRightFluctuationExprs CL CR UL UR P).fluctuation_rho
    fluctuation_sum_momx := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_momx + (xRightFluctuationExprs CL CR UL UR P).fluctuation_momx
    fluctuation_sum_momy := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_momy + (xRightFluctuationExprs CL CR UL UR P).fluctuation_momy
    fluctuation_sum_momz := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_momz + (xRightFluctuationExprs CL CR UL UR P).fluctuation_momz
    fluctuation_sum_Bx := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Bx + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Bx
    fluctuation_sum_By := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_By + (xRightFluctuationExprs CL CR UL UR P).fluctuation_By
    fluctuation_sum_Bz := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Bz + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Bz
    fluctuation_sum_energy := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_energy + (xRightFluctuationExprs CL CR UL UR P).fluctuation_energy
  }

noncomputable def yFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_rho := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_rho + (yRightFluctuationExprs CL CR UL UR P).fluctuation_rho
    fluctuation_sum_momx := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_momx + (yRightFluctuationExprs CL CR UL UR P).fluctuation_momx
    fluctuation_sum_momy := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_momy + (yRightFluctuationExprs CL CR UL UR P).fluctuation_momy
    fluctuation_sum_momz := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_momz + (yRightFluctuationExprs CL CR UL UR P).fluctuation_momz
    fluctuation_sum_Bx := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Bx + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Bx
    fluctuation_sum_By := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_By + (yRightFluctuationExprs CL CR UL UR P).fluctuation_By
    fluctuation_sum_Bz := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Bz + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Bz
    fluctuation_sum_energy := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_energy + (yRightFluctuationExprs CL CR UL UR P).fluctuation_energy
  }

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums2D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
    yFluctuationSum := yFluctuationSumExprs CL CR UL UR P
  }

lemma two_wave_flux_jump (sL sR J F w1 w2 : Real) (gap : sR - sL ≠ 0)
    (h1 : w1 = (1 / 2 : Real) * J + ((1 / 2 : Real) * ((sL + sR) * J) - F) / (sR - sL))
    (h2 : w2 = (1 / 2 : Real) * J - ((1 / 2 : Real) * ((sL + sR) * J) - F) / (sR - sL)) :
    F = w1 * sL + w2 * sR := by
  subst h1 h2
  field_simp
  ring

lemma Rinv_sym_gap (a : Real) : (a - -a)⁻¹ = (1 / 2 : Real) * a⁻¹ := by
  rw [show a - -a = 2 * a by ring, mul_inv]
  ring

theorem xFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let rho_L := UL.rho
      let rho_R := UR.rho
      let momx_L := UL.momx
      let momx_R := UR.momx
      let momy_L := UL.momy
      let momy_R := UR.momy
      let momz_L := UL.momz
      let momz_R := UR.momz
      let Bx_L := UL.Bx
      let Bx_R := UR.Bx
      let By_L := UL.By
      let By_R := UR.By
      let Bz_L := UL.Bz
      let Bz_R := UR.Bz
      let energy_L := UL.energy
      let energy_R := UR.energy
      let gas_gamma := P.gas_gamma
      let expr1 := (momx_L / rho_L)
      let expr2 := (Bx_L * Bx_L)
      let expr3 := (By_L * By_L)
      let expr4 := (expr2 + expr3 + (Bz_L * Bz_L))
      let expr5 := ((Real.sqrt expr4) / (Real.sqrt rho_L))
      let expr6 := (expr5 * expr5)
      let expr7 := (gas_gamma - 1)
      let expr8 := (Real.sqrt ((gas_gamma * (expr7 * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
        ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * expr4))))) / rho_L))
      let expr9 := (expr8 * expr8)
      let expr10 := (expr6 + expr9)
      let expr11 := (expr10 * expr10)
      let expr12 := (Real.sqrt (expr2 / rho_L))
      let expr13 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr9 + (Real.sqrt (expr11 - (4 * expr12 * expr12 * expr8 *
        expr8))))))
      let expr14 := (momx_R / rho_R)
      let expr15 := (Bx_R * Bx_R)
      let expr16 := (By_R * By_R)
      let expr17 := (expr15 + expr16 + (Bz_R * Bz_R))
      let expr18 := ((Real.sqrt expr17) / (Real.sqrt rho_R))
      let expr19 := (expr18 * expr18)
      let expr20 := (Real.sqrt ((gas_gamma * (expr7 * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
        ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * expr17))))) / rho_R))
      let expr21 := (expr20 * expr20)
      let expr22 := (expr19 + expr21)
      let expr23 := (expr22 * expr22)
      let expr24 := (Real.sqrt (expr15 / rho_R))
      let expr25 := (Real.sqrt ((1 / 2 : Real) * (expr19 + expr21 + (Real.sqrt (expr23 - (4 * expr24 * expr24 * expr20 *
        expr20))))))
      let expr26 := (momy_L / rho_L)
      let expr27 := (Real.sqrt (expr3 / rho_L))
      let expr28 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr9 + (Real.sqrt (expr11 - (4 * expr27 * expr27 * expr8 *
        expr8))))))
      let expr29 := (momy_R / rho_R)
      let expr30 := (Real.sqrt (expr16 / rho_R))
      let expr31 := (Real.sqrt ((1 / 2 : Real) * (expr19 + expr21 + (Real.sqrt (expr23 - (4 * expr30 * expr30 * expr20 *
        expr20))))))
      ((max (expr1 + expr13) (expr14 + expr25)) - (min (expr1 - expr13) (expr14 - expr25)) ≠ 0))) :    ((xFluxJumpExprs CL CR UL UR P).flux_jump_rho = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_rho) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_momx = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momx) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_momy = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momy) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_momz = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momz) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_By = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_energy = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_energy) := by 
    set sL := (xSpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (xSpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, xSpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_rho
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_rho * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_rho * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_rho _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_rho :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_momx
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_momx * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_momx * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_momx _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momx :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_momy
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_momy * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_momy * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_momy _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momy :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_momz
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_momz * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_momz * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_momz _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momz :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Bx
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Bx _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_By
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_By _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Bz
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Bz _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz :=
                  (fluctuationSum _ _).symm
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_energy
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_energy * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_energy * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_energy _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_energy :=
                  (fluctuationSum _ _).symm

theorem yFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let rho_L := UL.rho
      let rho_R := UR.rho
      let momx_L := UL.momx
      let momx_R := UR.momx
      let momy_L := UL.momy
      let momy_R := UR.momy
      let momz_L := UL.momz
      let momz_R := UR.momz
      let Bx_L := UL.Bx
      let Bx_R := UR.Bx
      let By_L := UL.By
      let By_R := UR.By
      let Bz_L := UL.Bz
      let Bz_R := UR.Bz
      let energy_L := UL.energy
      let energy_R := UR.energy
      let gas_gamma := P.gas_gamma
      let expr1 := (momx_L / rho_L)
      let expr2 := (Bx_L * Bx_L)
      let expr3 := (By_L * By_L)
      let expr4 := (expr2 + expr3 + (Bz_L * Bz_L))
      let expr5 := ((Real.sqrt expr4) / (Real.sqrt rho_L))
      let expr6 := (expr5 * expr5)
      let expr7 := (gas_gamma - 1)
      let expr8 := (Real.sqrt ((gas_gamma * (expr7 * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
        ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * expr4))))) / rho_L))
      let expr9 := (expr8 * expr8)
      let expr10 := (expr6 + expr9)
      let expr11 := (expr10 * expr10)
      let expr12 := (Real.sqrt (expr2 / rho_L))
      let expr13 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr9 + (Real.sqrt (expr11 - (4 * expr12 * expr12 * expr8 *
        expr8))))))
      let expr14 := (momx_R / rho_R)
      let expr15 := (Bx_R * Bx_R)
      let expr16 := (By_R * By_R)
      let expr17 := (expr15 + expr16 + (Bz_R * Bz_R))
      let expr18 := ((Real.sqrt expr17) / (Real.sqrt rho_R))
      let expr19 := (expr18 * expr18)
      let expr20 := (Real.sqrt ((gas_gamma * (expr7 * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
        ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * expr17))))) / rho_R))
      let expr21 := (expr20 * expr20)
      let expr22 := (expr19 + expr21)
      let expr23 := (expr22 * expr22)
      let expr24 := (Real.sqrt (expr15 / rho_R))
      let expr25 := (Real.sqrt ((1 / 2 : Real) * (expr19 + expr21 + (Real.sqrt (expr23 - (4 * expr24 * expr24 * expr20 *
        expr20))))))
      let expr26 := (momy_L / rho_L)
      let expr27 := (Real.sqrt (expr3 / rho_L))
      let expr28 := (Real.sqrt ((1 / 2 : Real) * (expr6 + expr9 + (Real.sqrt (expr11 - (4 * expr27 * expr27 * expr8 *
        expr8))))))
      let expr29 := (momy_R / rho_R)
      let expr30 := (Real.sqrt (expr16 / rho_R))
      let expr31 := (Real.sqrt ((1 / 2 : Real) * (expr19 + expr21 + (Real.sqrt (expr23 - (4 * expr30 * expr30 * expr20 *
        expr20))))))
      ((max (expr26 + expr28) (expr29 + expr31)) - (min (expr26 - expr28) (expr29 - expr31)) ≠ 0))) :    ((yFluxJumpExprs CL CR UL UR P).flux_jump_rho = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_rho) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_momx = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momx) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_momy = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momy) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_momz = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momz) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_By = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_energy = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_energy) := by 
    set sL := (ySpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (ySpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, ySpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_rho
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_rho * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_rho * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_rho _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_rho :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_momx
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_momx * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_momx * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_momx _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momx :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_momy
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_momy * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_momy * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_momy _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momy :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_momz
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_momz * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_momz * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_momz _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momz :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Bx
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Bx _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_By
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_By * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_By * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_By _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Bz
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Bz _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz :=
                  (fluctuationSum _ _).symm
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_energy
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_energy * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_energy * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_energy _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_energy :=
                  (fluctuationSum _ _).symm

end ideal_mhd_2d_hll

namespace ideal_mhd_2d_p2_modal_dg_ideal_mhd

open ideal_mhd_2d

structure ModalState where
  dg_state_rho_0 : Real
  dg_state_rho_1 : Real
  dg_state_rho_2 : Real
  dg_state_rho_3 : Real
  dg_state_rho_4 : Real
  dg_state_rho_5 : Real
  dg_state_rho_6 : Real
  dg_state_rho_7 : Real
  dg_state_rho_8 : Real
  dg_state_momx_0 : Real
  dg_state_momx_1 : Real
  dg_state_momx_2 : Real
  dg_state_momx_3 : Real
  dg_state_momx_4 : Real
  dg_state_momx_5 : Real
  dg_state_momx_6 : Real
  dg_state_momx_7 : Real
  dg_state_momx_8 : Real
  dg_state_momy_0 : Real
  dg_state_momy_1 : Real
  dg_state_momy_2 : Real
  dg_state_momy_3 : Real
  dg_state_momy_4 : Real
  dg_state_momy_5 : Real
  dg_state_momy_6 : Real
  dg_state_momy_7 : Real
  dg_state_momy_8 : Real
  dg_state_momz_0 : Real
  dg_state_momz_1 : Real
  dg_state_momz_2 : Real
  dg_state_momz_3 : Real
  dg_state_momz_4 : Real
  dg_state_momz_5 : Real
  dg_state_momz_6 : Real
  dg_state_momz_7 : Real
  dg_state_momz_8 : Real
  dg_state_Bx_0 : Real
  dg_state_Bx_1 : Real
  dg_state_Bx_2 : Real
  dg_state_Bx_3 : Real
  dg_state_Bx_4 : Real
  dg_state_Bx_5 : Real
  dg_state_Bx_6 : Real
  dg_state_Bx_7 : Real
  dg_state_Bx_8 : Real
  dg_state_By_0 : Real
  dg_state_By_1 : Real
  dg_state_By_2 : Real
  dg_state_By_3 : Real
  dg_state_By_4 : Real
  dg_state_By_5 : Real
  dg_state_By_6 : Real
  dg_state_By_7 : Real
  dg_state_By_8 : Real
  dg_state_Bz_0 : Real
  dg_state_Bz_1 : Real
  dg_state_Bz_2 : Real
  dg_state_Bz_3 : Real
  dg_state_Bz_4 : Real
  dg_state_Bz_5 : Real
  dg_state_Bz_6 : Real
  dg_state_Bz_7 : Real
  dg_state_Bz_8 : Real
  dg_state_energy_0 : Real
  dg_state_energy_1 : Real
  dg_state_energy_2 : Real
  dg_state_energy_3 : Real
  dg_state_energy_4 : Real
  dg_state_energy_5 : Real
  dg_state_energy_6 : Real
  dg_state_energy_7 : Real
  dg_state_energy_8 : Real

structure ModalBasis where
  dg_basis_0 : Real
  dg_basis_1 : Real
  dg_basis_2 : Real

structure ModalBasis2D where
  xModalBasis : ModalBasis
  yModalBasis : ModalBasis

noncomputable def xModalBasisExprs (xi : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := xi
    dg_basis_2 := ((1 / 2 : Real) * ((3 * xi * xi) - 1))
  }

noncomputable def yModalBasisExprs (eta : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := eta
    dg_basis_2 := ((1 / 2 : Real) * ((3 * eta * eta) - 1))
  }

noncomputable def modalBasis (xi : Real) (eta : Real) : ModalBasis2D :=
  {
    xModalBasis := xModalBasisExprs xi
    yModalBasis := yModalBasisExprs eta
  }

structure ModalReconstruction where
  dg_reconstruction_rho : Real
  dg_reconstruction_momx : Real
  dg_reconstruction_momy : Real
  dg_reconstruction_momz : Real
  dg_reconstruction_Bx : Real
  dg_reconstruction_By : Real
  dg_reconstruction_Bz : Real
  dg_reconstruction_energy : Real

structure ModalReconstruction2D where
  xModalReconstruction : ModalReconstruction
  yModalReconstruction : ModalReconstruction

noncomputable def xLeftModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let rho_0 := U_DG.dg_state_rho_0
  let rho_1 := U_DG.dg_state_rho_1
  let rho_2 := U_DG.dg_state_rho_2
  let rho_3 := U_DG.dg_state_rho_3
  let rho_4 := U_DG.dg_state_rho_4
  let rho_5 := U_DG.dg_state_rho_5
  let rho_6 := U_DG.dg_state_rho_6
  let rho_7 := U_DG.dg_state_rho_7
  let rho_8 := U_DG.dg_state_rho_8
  let momx_0 := U_DG.dg_state_momx_0
  let momx_1 := U_DG.dg_state_momx_1
  let momx_2 := U_DG.dg_state_momx_2
  let momx_3 := U_DG.dg_state_momx_3
  let momx_4 := U_DG.dg_state_momx_4
  let momx_5 := U_DG.dg_state_momx_5
  let momx_6 := U_DG.dg_state_momx_6
  let momx_7 := U_DG.dg_state_momx_7
  let momx_8 := U_DG.dg_state_momx_8
  let momy_0 := U_DG.dg_state_momy_0
  let momy_1 := U_DG.dg_state_momy_1
  let momy_2 := U_DG.dg_state_momy_2
  let momy_3 := U_DG.dg_state_momy_3
  let momy_4 := U_DG.dg_state_momy_4
  let momy_5 := U_DG.dg_state_momy_5
  let momy_6 := U_DG.dg_state_momy_6
  let momy_7 := U_DG.dg_state_momy_7
  let momy_8 := U_DG.dg_state_momy_8
  let momz_0 := U_DG.dg_state_momz_0
  let momz_1 := U_DG.dg_state_momz_1
  let momz_2 := U_DG.dg_state_momz_2
  let momz_3 := U_DG.dg_state_momz_3
  let momz_4 := U_DG.dg_state_momz_4
  let momz_5 := U_DG.dg_state_momz_5
  let momz_6 := U_DG.dg_state_momz_6
  let momz_7 := U_DG.dg_state_momz_7
  let momz_8 := U_DG.dg_state_momz_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let energy_0 := U_DG.dg_state_energy_0
  let energy_1 := U_DG.dg_state_energy_1
  let energy_2 := U_DG.dg_state_energy_2
  let energy_3 := U_DG.dg_state_energy_3
  let energy_4 := U_DG.dg_state_energy_4
  let energy_5 := U_DG.dg_state_energy_5
  let energy_6 := U_DG.dg_state_energy_6
  let energy_7 := U_DG.dg_state_energy_7
  let energy_8 := U_DG.dg_state_energy_8
  let gas_gamma := P.gas_gamma
  {
    dg_reconstruction_rho := (((rho_0 - rho_1) + rho_2) + (eta * ((rho_3 - rho_4) + rho_5)) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * ((rho_6 - rho_7) + rho_8)))
    dg_reconstruction_momx := (((momx_0 - momx_1) + momx_2) + (eta * ((momx_3 - momx_4) + momx_5)) + (((1 / 2 : Real) *
      ((3 * eta * eta) - 1)) * ((momx_6 - momx_7) + momx_8)))
    dg_reconstruction_momy := (((momy_0 - momy_1) + momy_2) + (eta * ((momy_3 - momy_4) + momy_5)) + (((1 / 2 : Real) *
      ((3 * eta * eta) - 1)) * ((momy_6 - momy_7) + momy_8)))
    dg_reconstruction_momz := (((momz_0 - momz_1) + momz_2) + (eta * ((momz_3 - momz_4) + momz_5)) + (((1 / 2 : Real) *
      ((3 * eta * eta) - 1)) * ((momz_6 - momz_7) + momz_8)))
    dg_reconstruction_Bx := (((Bx_0 - Bx_1) + Bx_2) + (eta * ((Bx_3 - Bx_4) + Bx_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Bx_6 - Bx_7) + Bx_8)))
    dg_reconstruction_By := (((By_0 - By_1) + By_2) + (eta * ((By_3 - By_4) + By_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((By_6 - By_7) + By_8)))
    dg_reconstruction_Bz := (((Bz_0 - Bz_1) + Bz_2) + (eta * ((Bz_3 - Bz_4) + Bz_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Bz_6 - Bz_7) + Bz_8)))
    dg_reconstruction_energy := (((energy_0 - energy_1) + energy_2) + (eta * ((energy_3 - energy_4) + energy_5)) + (((1
      / 2 : Real) * ((3 * eta * eta) - 1)) * ((energy_6 - energy_7) + energy_8)))
  }

noncomputable def yLeftModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let rho_0 := U_DG.dg_state_rho_0
  let rho_1 := U_DG.dg_state_rho_1
  let rho_2 := U_DG.dg_state_rho_2
  let rho_3 := U_DG.dg_state_rho_3
  let rho_4 := U_DG.dg_state_rho_4
  let rho_5 := U_DG.dg_state_rho_5
  let rho_6 := U_DG.dg_state_rho_6
  let rho_7 := U_DG.dg_state_rho_7
  let rho_8 := U_DG.dg_state_rho_8
  let momx_0 := U_DG.dg_state_momx_0
  let momx_1 := U_DG.dg_state_momx_1
  let momx_2 := U_DG.dg_state_momx_2
  let momx_3 := U_DG.dg_state_momx_3
  let momx_4 := U_DG.dg_state_momx_4
  let momx_5 := U_DG.dg_state_momx_5
  let momx_6 := U_DG.dg_state_momx_6
  let momx_7 := U_DG.dg_state_momx_7
  let momx_8 := U_DG.dg_state_momx_8
  let momy_0 := U_DG.dg_state_momy_0
  let momy_1 := U_DG.dg_state_momy_1
  let momy_2 := U_DG.dg_state_momy_2
  let momy_3 := U_DG.dg_state_momy_3
  let momy_4 := U_DG.dg_state_momy_4
  let momy_5 := U_DG.dg_state_momy_5
  let momy_6 := U_DG.dg_state_momy_6
  let momy_7 := U_DG.dg_state_momy_7
  let momy_8 := U_DG.dg_state_momy_8
  let momz_0 := U_DG.dg_state_momz_0
  let momz_1 := U_DG.dg_state_momz_1
  let momz_2 := U_DG.dg_state_momz_2
  let momz_3 := U_DG.dg_state_momz_3
  let momz_4 := U_DG.dg_state_momz_4
  let momz_5 := U_DG.dg_state_momz_5
  let momz_6 := U_DG.dg_state_momz_6
  let momz_7 := U_DG.dg_state_momz_7
  let momz_8 := U_DG.dg_state_momz_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let energy_0 := U_DG.dg_state_energy_0
  let energy_1 := U_DG.dg_state_energy_1
  let energy_2 := U_DG.dg_state_energy_2
  let energy_3 := U_DG.dg_state_energy_3
  let energy_4 := U_DG.dg_state_energy_4
  let energy_5 := U_DG.dg_state_energy_5
  let energy_6 := U_DG.dg_state_energy_6
  let energy_7 := U_DG.dg_state_energy_7
  let energy_8 := U_DG.dg_state_energy_8
  let gas_gamma := P.gas_gamma
  {
    dg_reconstruction_rho := (((rho_0 - rho_3) + rho_6) + (xi * ((rho_1 - rho_4) + rho_7)) + (((1 / 2 : Real) * ((3 * xi
      * xi) - 1)) * ((rho_2 - rho_5) + rho_8)))
    dg_reconstruction_momx := (((momx_0 - momx_3) + momx_6) + (xi * ((momx_1 - momx_4) + momx_7)) + (((1 / 2 : Real) *
      ((3 * xi * xi) - 1)) * ((momx_2 - momx_5) + momx_8)))
    dg_reconstruction_momy := (((momy_0 - momy_3) + momy_6) + (xi * ((momy_1 - momy_4) + momy_7)) + (((1 / 2 : Real) *
      ((3 * xi * xi) - 1)) * ((momy_2 - momy_5) + momy_8)))
    dg_reconstruction_momz := (((momz_0 - momz_3) + momz_6) + (xi * ((momz_1 - momz_4) + momz_7)) + (((1 / 2 : Real) *
      ((3 * xi * xi) - 1)) * ((momz_2 - momz_5) + momz_8)))
    dg_reconstruction_Bx := (((Bx_0 - Bx_3) + Bx_6) + (xi * ((Bx_1 - Bx_4) + Bx_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Bx_2 - Bx_5) + Bx_8)))
    dg_reconstruction_By := (((By_0 - By_3) + By_6) + (xi * ((By_1 - By_4) + By_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((By_2 - By_5) + By_8)))
    dg_reconstruction_Bz := (((Bz_0 - Bz_3) + Bz_6) + (xi * ((Bz_1 - Bz_4) + Bz_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Bz_2 - Bz_5) + Bz_8)))
    dg_reconstruction_energy := (((energy_0 - energy_3) + energy_6) + (xi * ((energy_1 - energy_4) + energy_7)) + (((1 /
      2 : Real) * ((3 * xi * xi) - 1)) * ((energy_2 - energy_5) + energy_8)))
  }

noncomputable def xRightModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let rho_0 := U_DG.dg_state_rho_0
  let rho_1 := U_DG.dg_state_rho_1
  let rho_2 := U_DG.dg_state_rho_2
  let rho_3 := U_DG.dg_state_rho_3
  let rho_4 := U_DG.dg_state_rho_4
  let rho_5 := U_DG.dg_state_rho_5
  let rho_6 := U_DG.dg_state_rho_6
  let rho_7 := U_DG.dg_state_rho_7
  let rho_8 := U_DG.dg_state_rho_8
  let momx_0 := U_DG.dg_state_momx_0
  let momx_1 := U_DG.dg_state_momx_1
  let momx_2 := U_DG.dg_state_momx_2
  let momx_3 := U_DG.dg_state_momx_3
  let momx_4 := U_DG.dg_state_momx_4
  let momx_5 := U_DG.dg_state_momx_5
  let momx_6 := U_DG.dg_state_momx_6
  let momx_7 := U_DG.dg_state_momx_7
  let momx_8 := U_DG.dg_state_momx_8
  let momy_0 := U_DG.dg_state_momy_0
  let momy_1 := U_DG.dg_state_momy_1
  let momy_2 := U_DG.dg_state_momy_2
  let momy_3 := U_DG.dg_state_momy_3
  let momy_4 := U_DG.dg_state_momy_4
  let momy_5 := U_DG.dg_state_momy_5
  let momy_6 := U_DG.dg_state_momy_6
  let momy_7 := U_DG.dg_state_momy_7
  let momy_8 := U_DG.dg_state_momy_8
  let momz_0 := U_DG.dg_state_momz_0
  let momz_1 := U_DG.dg_state_momz_1
  let momz_2 := U_DG.dg_state_momz_2
  let momz_3 := U_DG.dg_state_momz_3
  let momz_4 := U_DG.dg_state_momz_4
  let momz_5 := U_DG.dg_state_momz_5
  let momz_6 := U_DG.dg_state_momz_6
  let momz_7 := U_DG.dg_state_momz_7
  let momz_8 := U_DG.dg_state_momz_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let energy_0 := U_DG.dg_state_energy_0
  let energy_1 := U_DG.dg_state_energy_1
  let energy_2 := U_DG.dg_state_energy_2
  let energy_3 := U_DG.dg_state_energy_3
  let energy_4 := U_DG.dg_state_energy_4
  let energy_5 := U_DG.dg_state_energy_5
  let energy_6 := U_DG.dg_state_energy_6
  let energy_7 := U_DG.dg_state_energy_7
  let energy_8 := U_DG.dg_state_energy_8
  let gas_gamma := P.gas_gamma
  {
    dg_reconstruction_rho := (((rho_0 + rho_1) + rho_2) + (eta * ((rho_3 + rho_4) + rho_5)) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * ((rho_6 + rho_7) + rho_8)))
    dg_reconstruction_momx := (((momx_0 + momx_1) + momx_2) + (eta * ((momx_3 + momx_4) + momx_5)) + (((1 / 2 : Real) *
      ((3 * eta * eta) - 1)) * ((momx_6 + momx_7) + momx_8)))
    dg_reconstruction_momy := (((momy_0 + momy_1) + momy_2) + (eta * ((momy_3 + momy_4) + momy_5)) + (((1 / 2 : Real) *
      ((3 * eta * eta) - 1)) * ((momy_6 + momy_7) + momy_8)))
    dg_reconstruction_momz := (((momz_0 + momz_1) + momz_2) + (eta * ((momz_3 + momz_4) + momz_5)) + (((1 / 2 : Real) *
      ((3 * eta * eta) - 1)) * ((momz_6 + momz_7) + momz_8)))
    dg_reconstruction_Bx := (((Bx_0 + Bx_1) + Bx_2) + (eta * ((Bx_3 + Bx_4) + Bx_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Bx_6 + Bx_7) + Bx_8)))
    dg_reconstruction_By := (((By_0 + By_1) + By_2) + (eta * ((By_3 + By_4) + By_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((By_6 + By_7) + By_8)))
    dg_reconstruction_Bz := (((Bz_0 + Bz_1) + Bz_2) + (eta * ((Bz_3 + Bz_4) + Bz_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Bz_6 + Bz_7) + Bz_8)))
    dg_reconstruction_energy := (((energy_0 + energy_1) + energy_2) + (eta * ((energy_3 + energy_4) + energy_5)) + (((1
      / 2 : Real) * ((3 * eta * eta) - 1)) * ((energy_6 + energy_7) + energy_8)))
  }

noncomputable def yRightModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let rho_0 := U_DG.dg_state_rho_0
  let rho_1 := U_DG.dg_state_rho_1
  let rho_2 := U_DG.dg_state_rho_2
  let rho_3 := U_DG.dg_state_rho_3
  let rho_4 := U_DG.dg_state_rho_4
  let rho_5 := U_DG.dg_state_rho_5
  let rho_6 := U_DG.dg_state_rho_6
  let rho_7 := U_DG.dg_state_rho_7
  let rho_8 := U_DG.dg_state_rho_8
  let momx_0 := U_DG.dg_state_momx_0
  let momx_1 := U_DG.dg_state_momx_1
  let momx_2 := U_DG.dg_state_momx_2
  let momx_3 := U_DG.dg_state_momx_3
  let momx_4 := U_DG.dg_state_momx_4
  let momx_5 := U_DG.dg_state_momx_5
  let momx_6 := U_DG.dg_state_momx_6
  let momx_7 := U_DG.dg_state_momx_7
  let momx_8 := U_DG.dg_state_momx_8
  let momy_0 := U_DG.dg_state_momy_0
  let momy_1 := U_DG.dg_state_momy_1
  let momy_2 := U_DG.dg_state_momy_2
  let momy_3 := U_DG.dg_state_momy_3
  let momy_4 := U_DG.dg_state_momy_4
  let momy_5 := U_DG.dg_state_momy_5
  let momy_6 := U_DG.dg_state_momy_6
  let momy_7 := U_DG.dg_state_momy_7
  let momy_8 := U_DG.dg_state_momy_8
  let momz_0 := U_DG.dg_state_momz_0
  let momz_1 := U_DG.dg_state_momz_1
  let momz_2 := U_DG.dg_state_momz_2
  let momz_3 := U_DG.dg_state_momz_3
  let momz_4 := U_DG.dg_state_momz_4
  let momz_5 := U_DG.dg_state_momz_5
  let momz_6 := U_DG.dg_state_momz_6
  let momz_7 := U_DG.dg_state_momz_7
  let momz_8 := U_DG.dg_state_momz_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let energy_0 := U_DG.dg_state_energy_0
  let energy_1 := U_DG.dg_state_energy_1
  let energy_2 := U_DG.dg_state_energy_2
  let energy_3 := U_DG.dg_state_energy_3
  let energy_4 := U_DG.dg_state_energy_4
  let energy_5 := U_DG.dg_state_energy_5
  let energy_6 := U_DG.dg_state_energy_6
  let energy_7 := U_DG.dg_state_energy_7
  let energy_8 := U_DG.dg_state_energy_8
  let gas_gamma := P.gas_gamma
  {
    dg_reconstruction_rho := (((rho_0 + rho_3) + rho_6) + (xi * ((rho_1 + rho_4) + rho_7)) + (((1 / 2 : Real) * ((3 * xi
      * xi) - 1)) * ((rho_2 + rho_5) + rho_8)))
    dg_reconstruction_momx := (((momx_0 + momx_3) + momx_6) + (xi * ((momx_1 + momx_4) + momx_7)) + (((1 / 2 : Real) *
      ((3 * xi * xi) - 1)) * ((momx_2 + momx_5) + momx_8)))
    dg_reconstruction_momy := (((momy_0 + momy_3) + momy_6) + (xi * ((momy_1 + momy_4) + momy_7)) + (((1 / 2 : Real) *
      ((3 * xi * xi) - 1)) * ((momy_2 + momy_5) + momy_8)))
    dg_reconstruction_momz := (((momz_0 + momz_3) + momz_6) + (xi * ((momz_1 + momz_4) + momz_7)) + (((1 / 2 : Real) *
      ((3 * xi * xi) - 1)) * ((momz_2 + momz_5) + momz_8)))
    dg_reconstruction_Bx := (((Bx_0 + Bx_3) + Bx_6) + (xi * ((Bx_1 + Bx_4) + Bx_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Bx_2 + Bx_5) + Bx_8)))
    dg_reconstruction_By := (((By_0 + By_3) + By_6) + (xi * ((By_1 + By_4) + By_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((By_2 + By_5) + By_8)))
    dg_reconstruction_Bz := (((Bz_0 + Bz_3) + Bz_6) + (xi * ((Bz_1 + Bz_4) + Bz_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Bz_2 + Bz_5) + Bz_8)))
    dg_reconstruction_energy := (((energy_0 + energy_3) + energy_6) + (xi * ((energy_1 + energy_4) + energy_7)) + (((1 /
      2 : Real) * ((3 * xi * xi) - 1)) * ((energy_2 + energy_5) + energy_8)))
  }

noncomputable def leftModalReconstruction (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction2D :=
  {
    xModalReconstruction := xLeftModalReconstructionExprs xi eta C P U_DG
    yModalReconstruction := yLeftModalReconstructionExprs xi eta C P U_DG
  }

noncomputable def rightModalReconstruction (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction2D :=
  {
    xModalReconstruction := xRightModalReconstructionExprs xi eta C P U_DG
    yModalReconstruction := yRightModalReconstructionExprs xi eta C P U_DG
  }

theorem xLeftModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_rho_0 := U.rho
        dg_state_rho_1 := 0
        dg_state_rho_2 := 0
        dg_state_rho_3 := 0
        dg_state_rho_4 := 0
        dg_state_rho_5 := 0
        dg_state_rho_6 := 0
        dg_state_rho_7 := 0
        dg_state_rho_8 := 0
        dg_state_momx_0 := U.momx
        dg_state_momx_1 := 0
        dg_state_momx_2 := 0
        dg_state_momx_3 := 0
        dg_state_momx_4 := 0
        dg_state_momx_5 := 0
        dg_state_momx_6 := 0
        dg_state_momx_7 := 0
        dg_state_momx_8 := 0
        dg_state_momy_0 := U.momy
        dg_state_momy_1 := 0
        dg_state_momy_2 := 0
        dg_state_momy_3 := 0
        dg_state_momy_4 := 0
        dg_state_momy_5 := 0
        dg_state_momy_6 := 0
        dg_state_momy_7 := 0
        dg_state_momy_8 := 0
        dg_state_momz_0 := U.momz
        dg_state_momz_1 := 0
        dg_state_momz_2 := 0
        dg_state_momz_3 := 0
        dg_state_momz_4 := 0
        dg_state_momz_5 := 0
        dg_state_momz_6 := 0
        dg_state_momz_7 := 0
        dg_state_momz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_energy_0 := U.energy
        dg_state_energy_1 := 0
        dg_state_energy_2 := 0
        dg_state_energy_3 := 0
        dg_state_energy_4 := 0
        dg_state_energy_5 := 0
        dg_state_energy_6 := 0
        dg_state_energy_7 := 0
        dg_state_energy_8 := 0
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_rho) = U.rho ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momx) = U.momx ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momy) = U.momy ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momz) = U.momz ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_energy) = U.energy := by
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yLeftModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_rho_0 := U.rho
        dg_state_rho_1 := 0
        dg_state_rho_2 := 0
        dg_state_rho_3 := 0
        dg_state_rho_4 := 0
        dg_state_rho_5 := 0
        dg_state_rho_6 := 0
        dg_state_rho_7 := 0
        dg_state_rho_8 := 0
        dg_state_momx_0 := U.momx
        dg_state_momx_1 := 0
        dg_state_momx_2 := 0
        dg_state_momx_3 := 0
        dg_state_momx_4 := 0
        dg_state_momx_5 := 0
        dg_state_momx_6 := 0
        dg_state_momx_7 := 0
        dg_state_momx_8 := 0
        dg_state_momy_0 := U.momy
        dg_state_momy_1 := 0
        dg_state_momy_2 := 0
        dg_state_momy_3 := 0
        dg_state_momy_4 := 0
        dg_state_momy_5 := 0
        dg_state_momy_6 := 0
        dg_state_momy_7 := 0
        dg_state_momy_8 := 0
        dg_state_momz_0 := U.momz
        dg_state_momz_1 := 0
        dg_state_momz_2 := 0
        dg_state_momz_3 := 0
        dg_state_momz_4 := 0
        dg_state_momz_5 := 0
        dg_state_momz_6 := 0
        dg_state_momz_7 := 0
        dg_state_momz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_energy_0 := U.energy
        dg_state_energy_1 := 0
        dg_state_energy_2 := 0
        dg_state_energy_3 := 0
        dg_state_energy_4 := 0
        dg_state_energy_5 := 0
        dg_state_energy_6 := 0
        dg_state_energy_7 := 0
        dg_state_energy_8 := 0
      }
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_rho) = U.rho ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momx) = U.momx ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momy) = U.momy ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momz) = U.momz ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_energy) = U.energy := by
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_rho_0 := U.rho
        dg_state_rho_1 := 0
        dg_state_rho_2 := 0
        dg_state_rho_3 := 0
        dg_state_rho_4 := 0
        dg_state_rho_5 := 0
        dg_state_rho_6 := 0
        dg_state_rho_7 := 0
        dg_state_rho_8 := 0
        dg_state_momx_0 := U.momx
        dg_state_momx_1 := 0
        dg_state_momx_2 := 0
        dg_state_momx_3 := 0
        dg_state_momx_4 := 0
        dg_state_momx_5 := 0
        dg_state_momx_6 := 0
        dg_state_momx_7 := 0
        dg_state_momx_8 := 0
        dg_state_momy_0 := U.momy
        dg_state_momy_1 := 0
        dg_state_momy_2 := 0
        dg_state_momy_3 := 0
        dg_state_momy_4 := 0
        dg_state_momy_5 := 0
        dg_state_momy_6 := 0
        dg_state_momy_7 := 0
        dg_state_momy_8 := 0
        dg_state_momz_0 := U.momz
        dg_state_momz_1 := 0
        dg_state_momz_2 := 0
        dg_state_momz_3 := 0
        dg_state_momz_4 := 0
        dg_state_momz_5 := 0
        dg_state_momz_6 := 0
        dg_state_momz_7 := 0
        dg_state_momz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_energy_0 := U.energy
        dg_state_energy_1 := 0
        dg_state_energy_2 := 0
        dg_state_energy_3 := 0
        dg_state_energy_4 := 0
        dg_state_energy_5 := 0
        dg_state_energy_6 := 0
        dg_state_energy_7 := 0
        dg_state_energy_8 := 0
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_rho) = U.rho ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momx) = U.momx ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momy) = U.momy ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momz) = U.momz ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_energy) = U.energy := by
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yRightModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_rho_0 := U.rho
        dg_state_rho_1 := 0
        dg_state_rho_2 := 0
        dg_state_rho_3 := 0
        dg_state_rho_4 := 0
        dg_state_rho_5 := 0
        dg_state_rho_6 := 0
        dg_state_rho_7 := 0
        dg_state_rho_8 := 0
        dg_state_momx_0 := U.momx
        dg_state_momx_1 := 0
        dg_state_momx_2 := 0
        dg_state_momx_3 := 0
        dg_state_momx_4 := 0
        dg_state_momx_5 := 0
        dg_state_momx_6 := 0
        dg_state_momx_7 := 0
        dg_state_momx_8 := 0
        dg_state_momy_0 := U.momy
        dg_state_momy_1 := 0
        dg_state_momy_2 := 0
        dg_state_momy_3 := 0
        dg_state_momy_4 := 0
        dg_state_momy_5 := 0
        dg_state_momy_6 := 0
        dg_state_momy_7 := 0
        dg_state_momy_8 := 0
        dg_state_momz_0 := U.momz
        dg_state_momz_1 := 0
        dg_state_momz_2 := 0
        dg_state_momz_3 := 0
        dg_state_momz_4 := 0
        dg_state_momz_5 := 0
        dg_state_momz_6 := 0
        dg_state_momz_7 := 0
        dg_state_momz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_energy_0 := U.energy
        dg_state_energy_1 := 0
        dg_state_energy_2 := 0
        dg_state_energy_3 := 0
        dg_state_energy_4 := 0
        dg_state_energy_5 := 0
        dg_state_energy_6 := 0
        dg_state_energy_7 := 0
        dg_state_energy_8 := 0
      }
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_rho) = U.rho ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momx) = U.momx ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momy) = U.momy ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momz) = U.momz ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_energy) = U.energy := by
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xLeftModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_rho_0 := U.rho
        dg_state_rho_1 := D
        dg_state_rho_2 := 0
        dg_state_rho_3 := 0
        dg_state_rho_4 := 0
        dg_state_rho_5 := 0
        dg_state_rho_6 := 0
        dg_state_rho_7 := 0
        dg_state_rho_8 := 0
        dg_state_momx_0 := U.momx
        dg_state_momx_1 := D
        dg_state_momx_2 := 0
        dg_state_momx_3 := 0
        dg_state_momx_4 := 0
        dg_state_momx_5 := 0
        dg_state_momx_6 := 0
        dg_state_momx_7 := 0
        dg_state_momx_8 := 0
        dg_state_momy_0 := U.momy
        dg_state_momy_1 := D
        dg_state_momy_2 := 0
        dg_state_momy_3 := 0
        dg_state_momy_4 := 0
        dg_state_momy_5 := 0
        dg_state_momy_6 := 0
        dg_state_momy_7 := 0
        dg_state_momy_8 := 0
        dg_state_momz_0 := U.momz
        dg_state_momz_1 := D
        dg_state_momz_2 := 0
        dg_state_momz_3 := 0
        dg_state_momz_4 := 0
        dg_state_momz_5 := 0
        dg_state_momz_6 := 0
        dg_state_momz_7 := 0
        dg_state_momz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := D
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := D
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := D
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_energy_0 := U.energy
        dg_state_energy_1 := D
        dg_state_energy_2 := 0
        dg_state_energy_3 := 0
        dg_state_energy_4 := 0
        dg_state_energy_5 := 0
        dg_state_energy_6 := 0
        dg_state_energy_7 := 0
        dg_state_energy_8 := 0
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_rho) = U.rho - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momx) = U.momx - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momy) = U.momy - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momz) = U.momz - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_energy) = U.energy - D := by
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yLeftModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_rho_0 := U.rho
        dg_state_rho_1 := 0
        dg_state_rho_2 := 0
        dg_state_rho_3 := D
        dg_state_rho_4 := 0
        dg_state_rho_5 := 0
        dg_state_rho_6 := 0
        dg_state_rho_7 := 0
        dg_state_rho_8 := 0
        dg_state_momx_0 := U.momx
        dg_state_momx_1 := 0
        dg_state_momx_2 := 0
        dg_state_momx_3 := D
        dg_state_momx_4 := 0
        dg_state_momx_5 := 0
        dg_state_momx_6 := 0
        dg_state_momx_7 := 0
        dg_state_momx_8 := 0
        dg_state_momy_0 := U.momy
        dg_state_momy_1 := 0
        dg_state_momy_2 := 0
        dg_state_momy_3 := D
        dg_state_momy_4 := 0
        dg_state_momy_5 := 0
        dg_state_momy_6 := 0
        dg_state_momy_7 := 0
        dg_state_momy_8 := 0
        dg_state_momz_0 := U.momz
        dg_state_momz_1 := 0
        dg_state_momz_2 := 0
        dg_state_momz_3 := D
        dg_state_momz_4 := 0
        dg_state_momz_5 := 0
        dg_state_momz_6 := 0
        dg_state_momz_7 := 0
        dg_state_momz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := D
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := D
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := D
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_energy_0 := U.energy
        dg_state_energy_1 := 0
        dg_state_energy_2 := 0
        dg_state_energy_3 := D
        dg_state_energy_4 := 0
        dg_state_energy_5 := 0
        dg_state_energy_6 := 0
        dg_state_energy_7 := 0
        dg_state_energy_8 := 0
      }
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_rho) = U.rho - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momx) = U.momx - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momy) = U.momy - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momz) = U.momz - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_energy) = U.energy - D := by
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_rho_0 := U.rho
        dg_state_rho_1 := D
        dg_state_rho_2 := 0
        dg_state_rho_3 := 0
        dg_state_rho_4 := 0
        dg_state_rho_5 := 0
        dg_state_rho_6 := 0
        dg_state_rho_7 := 0
        dg_state_rho_8 := 0
        dg_state_momx_0 := U.momx
        dg_state_momx_1 := D
        dg_state_momx_2 := 0
        dg_state_momx_3 := 0
        dg_state_momx_4 := 0
        dg_state_momx_5 := 0
        dg_state_momx_6 := 0
        dg_state_momx_7 := 0
        dg_state_momx_8 := 0
        dg_state_momy_0 := U.momy
        dg_state_momy_1 := D
        dg_state_momy_2 := 0
        dg_state_momy_3 := 0
        dg_state_momy_4 := 0
        dg_state_momy_5 := 0
        dg_state_momy_6 := 0
        dg_state_momy_7 := 0
        dg_state_momy_8 := 0
        dg_state_momz_0 := U.momz
        dg_state_momz_1 := D
        dg_state_momz_2 := 0
        dg_state_momz_3 := 0
        dg_state_momz_4 := 0
        dg_state_momz_5 := 0
        dg_state_momz_6 := 0
        dg_state_momz_7 := 0
        dg_state_momz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := D
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := D
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := D
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_energy_0 := U.energy
        dg_state_energy_1 := D
        dg_state_energy_2 := 0
        dg_state_energy_3 := 0
        dg_state_energy_4 := 0
        dg_state_energy_5 := 0
        dg_state_energy_6 := 0
        dg_state_energy_7 := 0
        dg_state_energy_8 := 0
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_rho) = U.rho + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momx) = U.momx + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momy) = U.momy + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momz) = U.momz + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_energy) = U.energy + D := by
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yRightModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_rho_0 := U.rho
        dg_state_rho_1 := 0
        dg_state_rho_2 := 0
        dg_state_rho_3 := D
        dg_state_rho_4 := 0
        dg_state_rho_5 := 0
        dg_state_rho_6 := 0
        dg_state_rho_7 := 0
        dg_state_rho_8 := 0
        dg_state_momx_0 := U.momx
        dg_state_momx_1 := 0
        dg_state_momx_2 := 0
        dg_state_momx_3 := D
        dg_state_momx_4 := 0
        dg_state_momx_5 := 0
        dg_state_momx_6 := 0
        dg_state_momx_7 := 0
        dg_state_momx_8 := 0
        dg_state_momy_0 := U.momy
        dg_state_momy_1 := 0
        dg_state_momy_2 := 0
        dg_state_momy_3 := D
        dg_state_momy_4 := 0
        dg_state_momy_5 := 0
        dg_state_momy_6 := 0
        dg_state_momy_7 := 0
        dg_state_momy_8 := 0
        dg_state_momz_0 := U.momz
        dg_state_momz_1 := 0
        dg_state_momz_2 := 0
        dg_state_momz_3 := D
        dg_state_momz_4 := 0
        dg_state_momz_5 := 0
        dg_state_momz_6 := 0
        dg_state_momz_7 := 0
        dg_state_momz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := D
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := D
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := D
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_energy_0 := U.energy
        dg_state_energy_1 := 0
        dg_state_energy_2 := 0
        dg_state_energy_3 := D
        dg_state_energy_4 := 0
        dg_state_energy_5 := 0
        dg_state_energy_6 := 0
        dg_state_energy_7 := 0
        dg_state_energy_8 := 0
      }
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_rho) = U.rho + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momx) = U.momx + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momy) = U.momy + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_momz) = U.momz + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_energy) = U.energy + D := by
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp

structure VolumeIntegral where
  dg_volume_integral_rho_0 : Real
  dg_volume_integral_rho_1 : Real
  dg_volume_integral_rho_2 : Real
  dg_volume_integral_rho_3 : Real
  dg_volume_integral_rho_4 : Real
  dg_volume_integral_rho_5 : Real
  dg_volume_integral_rho_6 : Real
  dg_volume_integral_rho_7 : Real
  dg_volume_integral_rho_8 : Real
  dg_volume_integral_momx_0 : Real
  dg_volume_integral_momx_1 : Real
  dg_volume_integral_momx_2 : Real
  dg_volume_integral_momx_3 : Real
  dg_volume_integral_momx_4 : Real
  dg_volume_integral_momx_5 : Real
  dg_volume_integral_momx_6 : Real
  dg_volume_integral_momx_7 : Real
  dg_volume_integral_momx_8 : Real
  dg_volume_integral_momy_0 : Real
  dg_volume_integral_momy_1 : Real
  dg_volume_integral_momy_2 : Real
  dg_volume_integral_momy_3 : Real
  dg_volume_integral_momy_4 : Real
  dg_volume_integral_momy_5 : Real
  dg_volume_integral_momy_6 : Real
  dg_volume_integral_momy_7 : Real
  dg_volume_integral_momy_8 : Real
  dg_volume_integral_momz_0 : Real
  dg_volume_integral_momz_1 : Real
  dg_volume_integral_momz_2 : Real
  dg_volume_integral_momz_3 : Real
  dg_volume_integral_momz_4 : Real
  dg_volume_integral_momz_5 : Real
  dg_volume_integral_momz_6 : Real
  dg_volume_integral_momz_7 : Real
  dg_volume_integral_momz_8 : Real
  dg_volume_integral_Bx_0 : Real
  dg_volume_integral_Bx_1 : Real
  dg_volume_integral_Bx_2 : Real
  dg_volume_integral_Bx_3 : Real
  dg_volume_integral_Bx_4 : Real
  dg_volume_integral_Bx_5 : Real
  dg_volume_integral_Bx_6 : Real
  dg_volume_integral_Bx_7 : Real
  dg_volume_integral_Bx_8 : Real
  dg_volume_integral_By_0 : Real
  dg_volume_integral_By_1 : Real
  dg_volume_integral_By_2 : Real
  dg_volume_integral_By_3 : Real
  dg_volume_integral_By_4 : Real
  dg_volume_integral_By_5 : Real
  dg_volume_integral_By_6 : Real
  dg_volume_integral_By_7 : Real
  dg_volume_integral_By_8 : Real
  dg_volume_integral_Bz_0 : Real
  dg_volume_integral_Bz_1 : Real
  dg_volume_integral_Bz_2 : Real
  dg_volume_integral_Bz_3 : Real
  dg_volume_integral_Bz_4 : Real
  dg_volume_integral_Bz_5 : Real
  dg_volume_integral_Bz_6 : Real
  dg_volume_integral_Bz_7 : Real
  dg_volume_integral_Bz_8 : Real
  dg_volume_integral_energy_0 : Real
  dg_volume_integral_energy_1 : Real
  dg_volume_integral_energy_2 : Real
  dg_volume_integral_energy_3 : Real
  dg_volume_integral_energy_4 : Real
  dg_volume_integral_energy_5 : Real
  dg_volume_integral_energy_6 : Real
  dg_volume_integral_energy_7 : Real
  dg_volume_integral_energy_8 : Real

structure VolumeIntegral2D where
  xVolumeIntegral : VolumeIntegral
  yVolumeIntegral : VolumeIntegral

noncomputable def xVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let y := C.y
  let rho_0 := U_DG.dg_state_rho_0
  let rho_1 := U_DG.dg_state_rho_1
  let rho_2 := U_DG.dg_state_rho_2
  let rho_3 := U_DG.dg_state_rho_3
  let rho_4 := U_DG.dg_state_rho_4
  let rho_5 := U_DG.dg_state_rho_5
  let rho_6 := U_DG.dg_state_rho_6
  let rho_7 := U_DG.dg_state_rho_7
  let rho_8 := U_DG.dg_state_rho_8
  let momx_0 := U_DG.dg_state_momx_0
  let momx_1 := U_DG.dg_state_momx_1
  let momx_2 := U_DG.dg_state_momx_2
  let momx_3 := U_DG.dg_state_momx_3
  let momx_4 := U_DG.dg_state_momx_4
  let momx_5 := U_DG.dg_state_momx_5
  let momx_6 := U_DG.dg_state_momx_6
  let momx_7 := U_DG.dg_state_momx_7
  let momx_8 := U_DG.dg_state_momx_8
  let momy_0 := U_DG.dg_state_momy_0
  let momy_1 := U_DG.dg_state_momy_1
  let momy_2 := U_DG.dg_state_momy_2
  let momy_3 := U_DG.dg_state_momy_3
  let momy_4 := U_DG.dg_state_momy_4
  let momy_5 := U_DG.dg_state_momy_5
  let momy_6 := U_DG.dg_state_momy_6
  let momy_7 := U_DG.dg_state_momy_7
  let momy_8 := U_DG.dg_state_momy_8
  let momz_0 := U_DG.dg_state_momz_0
  let momz_1 := U_DG.dg_state_momz_1
  let momz_2 := U_DG.dg_state_momz_2
  let momz_3 := U_DG.dg_state_momz_3
  let momz_4 := U_DG.dg_state_momz_4
  let momz_5 := U_DG.dg_state_momz_5
  let momz_6 := U_DG.dg_state_momz_6
  let momz_7 := U_DG.dg_state_momz_7
  let momz_8 := U_DG.dg_state_momz_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let energy_0 := U_DG.dg_state_energy_0
  let energy_1 := U_DG.dg_state_energy_1
  let energy_2 := U_DG.dg_state_energy_2
  let energy_3 := U_DG.dg_state_energy_3
  let energy_4 := U_DG.dg_state_energy_4
  let energy_5 := U_DG.dg_state_energy_5
  let energy_6 := U_DG.dg_state_energy_6
  let energy_7 := U_DG.dg_state_energy_7
  let energy_8 := U_DG.dg_state_energy_8
  let gas_gamma := P.gas_gamma
  let expr1 := (5 / 9)
  let expr2 := (1 * 1 * momx_0)
  let expr3 := (Real.sqrt (3 / 5))
  let expr4 := (-(expr3))
  let expr5 := (expr4 * 1 * momx_1)
  let expr6 := ((2 / 5 : Real) * 1 * momx_2)
  let expr7 := (1 * expr4 * momx_3)
  let expr8 := ((2 / 5 : Real) * expr4 * momx_5)
  let expr9 := (1 * (2 / 5 : Real) * momx_6)
  let expr10 := (expr4 * (2 / 5 : Real) * momx_7)
  let expr11 := ((2 / 5 : Real) * (2 / 5 : Real) * momx_8)
  let expr12 := (expr2 + expr5 + expr6 + expr7 + (expr4 * expr4 * momx_4) + expr8 + expr9 + expr10 + expr11)
  let expr13 := (8 / 9)
  let expr14 := (0 * 1 * momx_1)
  let expr15 := ((-1 / 2 : Real) * 1 * momx_2)
  let expr16 := (0 * (2 / 5 : Real) * momx_7)
  let expr17 := ((-1 / 2 : Real) * (2 / 5 : Real) * momx_8)
  let expr18 := (expr2 + expr14 + expr15 + expr7 + (0 * expr4 * momx_4) + ((-1 / 2 : Real) * expr4 * momx_5) + expr9 +
    expr16 + expr17)
  let expr19 := (expr3 * 1 * momx_1)
  let expr20 := (expr3 * (2 / 5 : Real) * momx_7)
  let expr21 := (expr2 + expr19 + expr6 + expr7 + (expr3 * expr4 * momx_4) + expr8 + expr9 + expr20 + expr11)
  let expr22 := (1 * 0 * momx_3)
  let expr23 := ((2 / 5 : Real) * 0 * momx_5)
  let expr24 := (1 * (-1 / 2 : Real) * momx_6)
  let expr25 := ((2 / 5 : Real) * (-1 / 2 : Real) * momx_8)
  let expr26 := (expr2 + expr5 + expr6 + expr22 + (expr4 * 0 * momx_4) + expr23 + expr24 + (expr4 * (-1 / 2 : Real) *
    momx_7) + expr25)
  let expr27 := (expr2 + expr14 + expr15 + expr22 + (0 * 0 * momx_4) + ((-1 / 2 : Real) * 0 * momx_5) + expr24 + (0 *
    (-1 / 2 : Real) * momx_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * momx_8))
  let expr28 := (expr2 + expr19 + expr6 + expr22 + (expr3 * 0 * momx_4) + expr23 + expr24 + (expr3 * (-1 / 2 : Real) *
    momx_7) + expr25)
  let expr29 := (1 * expr3 * momx_3)
  let expr30 := ((2 / 5 : Real) * expr3 * momx_5)
  let expr31 := (expr2 + expr5 + expr6 + expr29 + (expr4 * expr3 * momx_4) + expr30 + expr9 + expr10 + expr11)
  let expr32 := (expr2 + expr14 + expr15 + expr29 + (0 * expr3 * momx_4) + ((-1 / 2 : Real) * expr3 * momx_5) + expr9 +
    expr16 + expr17)
  let expr33 := (expr2 + expr19 + expr6 + expr29 + (expr3 * expr3 * momx_4) + expr30 + expr9 + expr20 + expr11)
  let expr34 := (1 * 1 * rho_0)
  let expr35 := (expr4 * 1 * rho_1)
  let expr36 := ((2 / 5 : Real) * 1 * rho_2)
  let expr37 := (1 * expr4 * rho_3)
  let expr38 := ((2 / 5 : Real) * expr4 * rho_5)
  let expr39 := (1 * (2 / 5 : Real) * rho_6)
  let expr40 := (expr4 * (2 / 5 : Real) * rho_7)
  let expr41 := ((2 / 5 : Real) * (2 / 5 : Real) * rho_8)
  let expr42 := (expr34 + expr35 + expr36 + expr37 + (expr4 * expr4 * rho_4) + expr38 + expr39 + expr40 + expr41)
  let expr43 := ((expr12 * expr12) / expr42)
  let expr44 := (gas_gamma - 1)
  let expr45 := (1 * 1 * energy_0)
  let expr46 := (expr4 * 1 * energy_1)
  let expr47 := ((2 / 5 : Real) * 1 * energy_2)
  let expr48 := (1 * expr4 * energy_3)
  let expr49 := ((2 / 5 : Real) * expr4 * energy_5)
  let expr50 := (1 * (2 / 5 : Real) * energy_6)
  let expr51 := (expr4 * (2 / 5 : Real) * energy_7)
  let expr52 := ((2 / 5 : Real) * (2 / 5 : Real) * energy_8)
  let expr53 := (expr45 + expr46 + expr47 + expr48 + (expr4 * expr4 * energy_4) + expr49 + expr50 + expr51 + expr52)
  let expr54 := (1 * 1 * momy_0)
  let expr55 := (expr4 * 1 * momy_1)
  let expr56 := ((2 / 5 : Real) * 1 * momy_2)
  let expr57 := (1 * expr4 * momy_3)
  let expr58 := ((2 / 5 : Real) * expr4 * momy_5)
  let expr59 := (1 * (2 / 5 : Real) * momy_6)
  let expr60 := (expr4 * (2 / 5 : Real) * momy_7)
  let expr61 := ((2 / 5 : Real) * (2 / 5 : Real) * momy_8)
  let expr62 := (expr54 + expr55 + expr56 + expr57 + (expr4 * expr4 * momy_4) + expr58 + expr59 + expr60 + expr61)
  let expr63 := ((expr62 * expr62) / expr42)
  let expr64 := (1 * 1 * momz_0)
  let expr65 := (expr4 * 1 * momz_1)
  let expr66 := ((2 / 5 : Real) * 1 * momz_2)
  let expr67 := (1 * expr4 * momz_3)
  let expr68 := ((2 / 5 : Real) * expr4 * momz_5)
  let expr69 := (1 * (2 / 5 : Real) * momz_6)
  let expr70 := (expr4 * (2 / 5 : Real) * momz_7)
  let expr71 := ((2 / 5 : Real) * (2 / 5 : Real) * momz_8)
  let expr72 := (expr64 + expr65 + expr66 + expr67 + (expr4 * expr4 * momz_4) + expr68 + expr69 + expr70 + expr71)
  let expr73 := (1 * 1 * Bx_0)
  let expr74 := (expr4 * 1 * Bx_1)
  let expr75 := ((2 / 5 : Real) * 1 * Bx_2)
  let expr76 := (1 * expr4 * Bx_3)
  let expr77 := ((2 / 5 : Real) * expr4 * Bx_5)
  let expr78 := (1 * (2 / 5 : Real) * Bx_6)
  let expr79 := (expr4 * (2 / 5 : Real) * Bx_7)
  let expr80 := ((2 / 5 : Real) * (2 / 5 : Real) * Bx_8)
  let expr81 := (expr73 + expr74 + expr75 + expr76 + (expr4 * expr4 * Bx_4) + expr77 + expr78 + expr79 + expr80)
  let expr82 := (expr81 * expr81)
  let expr83 := (1 * 1 * By_0)
  let expr84 := (expr4 * 1 * By_1)
  let expr85 := ((2 / 5 : Real) * 1 * By_2)
  let expr86 := (1 * expr4 * By_3)
  let expr87 := ((2 / 5 : Real) * expr4 * By_5)
  let expr88 := (1 * (2 / 5 : Real) * By_6)
  let expr89 := (expr4 * (2 / 5 : Real) * By_7)
  let expr90 := ((2 / 5 : Real) * (2 / 5 : Real) * By_8)
  let expr91 := (expr83 + expr84 + expr85 + expr86 + (expr4 * expr4 * By_4) + expr87 + expr88 + expr89 + expr90)
  let expr92 := (expr91 * expr91)
  let expr93 := (1 * 1 * Bz_0)
  let expr94 := (expr4 * 1 * Bz_1)
  let expr95 := ((2 / 5 : Real) * 1 * Bz_2)
  let expr96 := (1 * expr4 * Bz_3)
  let expr97 := ((2 / 5 : Real) * expr4 * Bz_5)
  let expr98 := (1 * (2 / 5 : Real) * Bz_6)
  let expr99 := (expr4 * (2 / 5 : Real) * Bz_7)
  let expr100 := ((2 / 5 : Real) * (2 / 5 : Real) * Bz_8)
  let expr101 := (expr93 + expr94 + expr95 + expr96 + (expr4 * expr4 * Bz_4) + expr97 + expr98 + expr99 + expr100)
  let expr102 := ((1 / 2 : Real) * (expr82 + expr92 + (expr101 * expr101)))
  let expr103 := ((expr44 * (expr53 - (((1 / 2 : Real) * (expr43 + expr63 + ((expr72 * expr72) / expr42))) + expr102)))
    + expr102)
  let expr104 := ((expr43 + expr103) - expr82)
  let expr105 := (0 * 1 * rho_1)
  let expr106 := ((-1 / 2 : Real) * 1 * rho_2)
  let expr107 := (0 * (2 / 5 : Real) * rho_7)
  let expr108 := ((-1 / 2 : Real) * (2 / 5 : Real) * rho_8)
  let expr109 := (expr34 + expr105 + expr106 + expr37 + (0 * expr4 * rho_4) + ((-1 / 2 : Real) * expr4 * rho_5) + expr39
    + expr107 + expr108)
  let expr110 := ((expr18 * expr18) / expr109)
  let expr111 := (0 * 1 * energy_1)
  let expr112 := ((-1 / 2 : Real) * 1 * energy_2)
  let expr113 := (0 * (2 / 5 : Real) * energy_7)
  let expr114 := ((-1 / 2 : Real) * (2 / 5 : Real) * energy_8)
  let expr115 := (expr45 + expr111 + expr112 + expr48 + (0 * expr4 * energy_4) + ((-1 / 2 : Real) * expr4 * energy_5) +
    expr50 + expr113 + expr114)
  let expr116 := (0 * 1 * momy_1)
  let expr117 := ((-1 / 2 : Real) * 1 * momy_2)
  let expr118 := (0 * (2 / 5 : Real) * momy_7)
  let expr119 := ((-1 / 2 : Real) * (2 / 5 : Real) * momy_8)
  let expr120 := (expr54 + expr116 + expr117 + expr57 + (0 * expr4 * momy_4) + ((-1 / 2 : Real) * expr4 * momy_5) +
    expr59 + expr118 + expr119)
  let expr121 := ((expr120 * expr120) / expr109)
  let expr122 := (0 * 1 * momz_1)
  let expr123 := ((-1 / 2 : Real) * 1 * momz_2)
  let expr124 := (0 * (2 / 5 : Real) * momz_7)
  let expr125 := ((-1 / 2 : Real) * (2 / 5 : Real) * momz_8)
  let expr126 := (expr64 + expr122 + expr123 + expr67 + (0 * expr4 * momz_4) + ((-1 / 2 : Real) * expr4 * momz_5) +
    expr69 + expr124 + expr125)
  let expr127 := (0 * 1 * Bx_1)
  let expr128 := ((-1 / 2 : Real) * 1 * Bx_2)
  let expr129 := (0 * (2 / 5 : Real) * Bx_7)
  let expr130 := ((-1 / 2 : Real) * (2 / 5 : Real) * Bx_8)
  let expr131 := (expr73 + expr127 + expr128 + expr76 + (0 * expr4 * Bx_4) + ((-1 / 2 : Real) * expr4 * Bx_5) + expr78 +
    expr129 + expr130)
  let expr132 := (expr131 * expr131)
  let expr133 := (0 * 1 * By_1)
  let expr134 := ((-1 / 2 : Real) * 1 * By_2)
  let expr135 := (0 * (2 / 5 : Real) * By_7)
  let expr136 := ((-1 / 2 : Real) * (2 / 5 : Real) * By_8)
  let expr137 := (expr83 + expr133 + expr134 + expr86 + (0 * expr4 * By_4) + ((-1 / 2 : Real) * expr4 * By_5) + expr88 +
    expr135 + expr136)
  let expr138 := (expr137 * expr137)
  let expr139 := (0 * 1 * Bz_1)
  let expr140 := ((-1 / 2 : Real) * 1 * Bz_2)
  let expr141 := (0 * (2 / 5 : Real) * Bz_7)
  let expr142 := ((-1 / 2 : Real) * (2 / 5 : Real) * Bz_8)
  let expr143 := (expr93 + expr139 + expr140 + expr96 + (0 * expr4 * Bz_4) + ((-1 / 2 : Real) * expr4 * Bz_5) + expr98 +
    expr141 + expr142)
  let expr144 := ((1 / 2 : Real) * (expr132 + expr138 + (expr143 * expr143)))
  let expr145 := ((expr44 * (expr115 - (((1 / 2 : Real) * (expr110 + expr121 + ((expr126 * expr126) / expr109))) +
    expr144))) + expr144)
  let expr146 := ((expr110 + expr145) - expr132)
  let expr147 := (expr3 * 1 * rho_1)
  let expr148 := (expr3 * (2 / 5 : Real) * rho_7)
  let expr149 := (expr34 + expr147 + expr36 + expr37 + (expr3 * expr4 * rho_4) + expr38 + expr39 + expr148 + expr41)
  let expr150 := ((expr21 * expr21) / expr149)
  let expr151 := (expr3 * 1 * energy_1)
  let expr152 := (expr3 * (2 / 5 : Real) * energy_7)
  let expr153 := (expr45 + expr151 + expr47 + expr48 + (expr3 * expr4 * energy_4) + expr49 + expr50 + expr152 + expr52)
  let expr154 := (expr3 * 1 * momy_1)
  let expr155 := (expr3 * (2 / 5 : Real) * momy_7)
  let expr156 := (expr54 + expr154 + expr56 + expr57 + (expr3 * expr4 * momy_4) + expr58 + expr59 + expr155 + expr61)
  let expr157 := ((expr156 * expr156) / expr149)
  let expr158 := (expr3 * 1 * momz_1)
  let expr159 := (expr3 * (2 / 5 : Real) * momz_7)
  let expr160 := (expr64 + expr158 + expr66 + expr67 + (expr3 * expr4 * momz_4) + expr68 + expr69 + expr159 + expr71)
  let expr161 := (expr3 * 1 * Bx_1)
  let expr162 := (expr3 * (2 / 5 : Real) * Bx_7)
  let expr163 := (expr73 + expr161 + expr75 + expr76 + (expr3 * expr4 * Bx_4) + expr77 + expr78 + expr162 + expr80)
  let expr164 := (expr163 * expr163)
  let expr165 := (expr3 * 1 * By_1)
  let expr166 := (expr3 * (2 / 5 : Real) * By_7)
  let expr167 := (expr83 + expr165 + expr85 + expr86 + (expr3 * expr4 * By_4) + expr87 + expr88 + expr166 + expr90)
  let expr168 := (expr167 * expr167)
  let expr169 := (expr3 * 1 * Bz_1)
  let expr170 := (expr3 * (2 / 5 : Real) * Bz_7)
  let expr171 := (expr93 + expr169 + expr95 + expr96 + (expr3 * expr4 * Bz_4) + expr97 + expr98 + expr170 + expr100)
  let expr172 := ((1 / 2 : Real) * (expr164 + expr168 + (expr171 * expr171)))
  let expr173 := ((expr44 * (expr153 - (((1 / 2 : Real) * (expr150 + expr157 + ((expr160 * expr160) / expr149))) +
    expr172))) + expr172)
  let expr174 := ((expr150 + expr173) - expr164)
  let expr175 := (1 * 0 * rho_3)
  let expr176 := ((2 / 5 : Real) * 0 * rho_5)
  let expr177 := (1 * (-1 / 2 : Real) * rho_6)
  let expr178 := ((2 / 5 : Real) * (-1 / 2 : Real) * rho_8)
  let expr179 := (expr34 + expr35 + expr36 + expr175 + (expr4 * 0 * rho_4) + expr176 + expr177 + (expr4 * (-1 / 2 :
    Real) * rho_7) + expr178)
  let expr180 := ((expr26 * expr26) / expr179)
  let expr181 := (1 * 0 * energy_3)
  let expr182 := ((2 / 5 : Real) * 0 * energy_5)
  let expr183 := (1 * (-1 / 2 : Real) * energy_6)
  let expr184 := ((2 / 5 : Real) * (-1 / 2 : Real) * energy_8)
  let expr185 := (expr45 + expr46 + expr47 + expr181 + (expr4 * 0 * energy_4) + expr182 + expr183 + (expr4 * (-1 / 2 :
    Real) * energy_7) + expr184)
  let expr186 := (1 * 0 * momy_3)
  let expr187 := ((2 / 5 : Real) * 0 * momy_5)
  let expr188 := (1 * (-1 / 2 : Real) * momy_6)
  let expr189 := ((2 / 5 : Real) * (-1 / 2 : Real) * momy_8)
  let expr190 := (expr54 + expr55 + expr56 + expr186 + (expr4 * 0 * momy_4) + expr187 + expr188 + (expr4 * (-1 / 2 :
    Real) * momy_7) + expr189)
  let expr191 := ((expr190 * expr190) / expr179)
  let expr192 := (1 * 0 * momz_3)
  let expr193 := ((2 / 5 : Real) * 0 * momz_5)
  let expr194 := (1 * (-1 / 2 : Real) * momz_6)
  let expr195 := ((2 / 5 : Real) * (-1 / 2 : Real) * momz_8)
  let expr196 := (expr64 + expr65 + expr66 + expr192 + (expr4 * 0 * momz_4) + expr193 + expr194 + (expr4 * (-1 / 2 :
    Real) * momz_7) + expr195)
  let expr197 := (1 * 0 * Bx_3)
  let expr198 := ((2 / 5 : Real) * 0 * Bx_5)
  let expr199 := (1 * (-1 / 2 : Real) * Bx_6)
  let expr200 := ((2 / 5 : Real) * (-1 / 2 : Real) * Bx_8)
  let expr201 := (expr73 + expr74 + expr75 + expr197 + (expr4 * 0 * Bx_4) + expr198 + expr199 + (expr4 * (-1 / 2 : Real)
    * Bx_7) + expr200)
  let expr202 := (expr201 * expr201)
  let expr203 := (1 * 0 * By_3)
  let expr204 := ((2 / 5 : Real) * 0 * By_5)
  let expr205 := (1 * (-1 / 2 : Real) * By_6)
  let expr206 := ((2 / 5 : Real) * (-1 / 2 : Real) * By_8)
  let expr207 := (expr83 + expr84 + expr85 + expr203 + (expr4 * 0 * By_4) + expr204 + expr205 + (expr4 * (-1 / 2 : Real)
    * By_7) + expr206)
  let expr208 := (expr207 * expr207)
  let expr209 := (1 * 0 * Bz_3)
  let expr210 := ((2 / 5 : Real) * 0 * Bz_5)
  let expr211 := (1 * (-1 / 2 : Real) * Bz_6)
  let expr212 := ((2 / 5 : Real) * (-1 / 2 : Real) * Bz_8)
  let expr213 := (expr93 + expr94 + expr95 + expr209 + (expr4 * 0 * Bz_4) + expr210 + expr211 + (expr4 * (-1 / 2 : Real)
    * Bz_7) + expr212)
  let expr214 := ((1 / 2 : Real) * (expr202 + expr208 + (expr213 * expr213)))
  let expr215 := ((expr44 * (expr185 - (((1 / 2 : Real) * (expr180 + expr191 + ((expr196 * expr196) / expr179))) +
    expr214))) + expr214)
  let expr216 := ((expr180 + expr215) - expr202)
  let expr217 := (expr34 + expr105 + expr106 + expr175 + (0 * 0 * rho_4) + ((-1 / 2 : Real) * 0 * rho_5) + expr177 + (0
    * (-1 / 2 : Real) * rho_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * rho_8))
  let expr218 := ((expr27 * expr27) / expr217)
  let expr219 := (expr45 + expr111 + expr112 + expr181 + (0 * 0 * energy_4) + ((-1 / 2 : Real) * 0 * energy_5) + expr183
    + (0 * (-1 / 2 : Real) * energy_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * energy_8))
  let expr220 := (expr54 + expr116 + expr117 + expr186 + (0 * 0 * momy_4) + ((-1 / 2 : Real) * 0 * momy_5) + expr188 +
    (0 * (-1 / 2 : Real) * momy_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * momy_8))
  let expr221 := ((expr220 * expr220) / expr217)
  let expr222 := (expr64 + expr122 + expr123 + expr192 + (0 * 0 * momz_4) + ((-1 / 2 : Real) * 0 * momz_5) + expr194 +
    (0 * (-1 / 2 : Real) * momz_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * momz_8))
  let expr223 := (expr73 + expr127 + expr128 + expr197 + (0 * 0 * Bx_4) + ((-1 / 2 : Real) * 0 * Bx_5) + expr199 + (0 *
    (-1 / 2 : Real) * Bx_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * Bx_8))
  let expr224 := (expr223 * expr223)
  let expr225 := (expr83 + expr133 + expr134 + expr203 + (0 * 0 * By_4) + ((-1 / 2 : Real) * 0 * By_5) + expr205 + (0 *
    (-1 / 2 : Real) * By_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * By_8))
  let expr226 := (expr225 * expr225)
  let expr227 := (expr93 + expr139 + expr140 + expr209 + (0 * 0 * Bz_4) + ((-1 / 2 : Real) * 0 * Bz_5) + expr211 + (0 *
    (-1 / 2 : Real) * Bz_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * Bz_8))
  let expr228 := ((1 / 2 : Real) * (expr224 + expr226 + (expr227 * expr227)))
  let expr229 := ((expr44 * (expr219 - (((1 / 2 : Real) * (expr218 + expr221 + ((expr222 * expr222) / expr217))) +
    expr228))) + expr228)
  let expr230 := ((expr218 + expr229) - expr224)
  let expr231 := (expr34 + expr147 + expr36 + expr175 + (expr3 * 0 * rho_4) + expr176 + expr177 + (expr3 * (-1 / 2 :
    Real) * rho_7) + expr178)
  let expr232 := ((expr28 * expr28) / expr231)
  let expr233 := (expr45 + expr151 + expr47 + expr181 + (expr3 * 0 * energy_4) + expr182 + expr183 + (expr3 * (-1 / 2 :
    Real) * energy_7) + expr184)
  let expr234 := (expr54 + expr154 + expr56 + expr186 + (expr3 * 0 * momy_4) + expr187 + expr188 + (expr3 * (-1 / 2 :
    Real) * momy_7) + expr189)
  let expr235 := ((expr234 * expr234) / expr231)
  let expr236 := (expr64 + expr158 + expr66 + expr192 + (expr3 * 0 * momz_4) + expr193 + expr194 + (expr3 * (-1 / 2 :
    Real) * momz_7) + expr195)
  let expr237 := (expr73 + expr161 + expr75 + expr197 + (expr3 * 0 * Bx_4) + expr198 + expr199 + (expr3 * (-1 / 2 :
    Real) * Bx_7) + expr200)
  let expr238 := (expr237 * expr237)
  let expr239 := (expr83 + expr165 + expr85 + expr203 + (expr3 * 0 * By_4) + expr204 + expr205 + (expr3 * (-1 / 2 :
    Real) * By_7) + expr206)
  let expr240 := (expr239 * expr239)
  let expr241 := (expr93 + expr169 + expr95 + expr209 + (expr3 * 0 * Bz_4) + expr210 + expr211 + (expr3 * (-1 / 2 :
    Real) * Bz_7) + expr212)
  let expr242 := ((1 / 2 : Real) * (expr238 + expr240 + (expr241 * expr241)))
  let expr243 := ((expr44 * (expr233 - (((1 / 2 : Real) * (expr232 + expr235 + ((expr236 * expr236) / expr231))) +
    expr242))) + expr242)
  let expr244 := ((expr232 + expr243) - expr238)
  let expr245 := (1 * expr3 * rho_3)
  let expr246 := ((2 / 5 : Real) * expr3 * rho_5)
  let expr247 := (expr34 + expr35 + expr36 + expr245 + (expr4 * expr3 * rho_4) + expr246 + expr39 + expr40 + expr41)
  let expr248 := ((expr31 * expr31) / expr247)
  let expr249 := (1 * expr3 * energy_3)
  let expr250 := ((2 / 5 : Real) * expr3 * energy_5)
  let expr251 := (expr45 + expr46 + expr47 + expr249 + (expr4 * expr3 * energy_4) + expr250 + expr50 + expr51 + expr52)
  let expr252 := (1 * expr3 * momy_3)
  let expr253 := ((2 / 5 : Real) * expr3 * momy_5)
  let expr254 := (expr54 + expr55 + expr56 + expr252 + (expr4 * expr3 * momy_4) + expr253 + expr59 + expr60 + expr61)
  let expr255 := ((expr254 * expr254) / expr247)
  let expr256 := (1 * expr3 * momz_3)
  let expr257 := ((2 / 5 : Real) * expr3 * momz_5)
  let expr258 := (expr64 + expr65 + expr66 + expr256 + (expr4 * expr3 * momz_4) + expr257 + expr69 + expr70 + expr71)
  let expr259 := (1 * expr3 * Bx_3)
  let expr260 := ((2 / 5 : Real) * expr3 * Bx_5)
  let expr261 := (expr73 + expr74 + expr75 + expr259 + (expr4 * expr3 * Bx_4) + expr260 + expr78 + expr79 + expr80)
  let expr262 := (expr261 * expr261)
  let expr263 := (1 * expr3 * By_3)
  let expr264 := ((2 / 5 : Real) * expr3 * By_5)
  let expr265 := (expr83 + expr84 + expr85 + expr263 + (expr4 * expr3 * By_4) + expr264 + expr88 + expr89 + expr90)
  let expr266 := (expr265 * expr265)
  let expr267 := (1 * expr3 * Bz_3)
  let expr268 := ((2 / 5 : Real) * expr3 * Bz_5)
  let expr269 := (expr93 + expr94 + expr95 + expr267 + (expr4 * expr3 * Bz_4) + expr268 + expr98 + expr99 + expr100)
  let expr270 := ((1 / 2 : Real) * (expr262 + expr266 + (expr269 * expr269)))
  let expr271 := ((expr44 * (expr251 - (((1 / 2 : Real) * (expr248 + expr255 + ((expr258 * expr258) / expr247))) +
    expr270))) + expr270)
  let expr272 := ((expr248 + expr271) - expr262)
  let expr273 := (expr34 + expr105 + expr106 + expr245 + (0 * expr3 * rho_4) + ((-1 / 2 : Real) * expr3 * rho_5) +
    expr39 + expr107 + expr108)
  let expr274 := ((expr32 * expr32) / expr273)
  let expr275 := (expr45 + expr111 + expr112 + expr249 + (0 * expr3 * energy_4) + ((-1 / 2 : Real) * expr3 * energy_5) +
    expr50 + expr113 + expr114)
  let expr276 := (expr54 + expr116 + expr117 + expr252 + (0 * expr3 * momy_4) + ((-1 / 2 : Real) * expr3 * momy_5) +
    expr59 + expr118 + expr119)
  let expr277 := ((expr276 * expr276) / expr273)
  let expr278 := (expr64 + expr122 + expr123 + expr256 + (0 * expr3 * momz_4) + ((-1 / 2 : Real) * expr3 * momz_5) +
    expr69 + expr124 + expr125)
  let expr279 := (expr73 + expr127 + expr128 + expr259 + (0 * expr3 * Bx_4) + ((-1 / 2 : Real) * expr3 * Bx_5) + expr78
    + expr129 + expr130)
  let expr280 := (expr279 * expr279)
  let expr281 := (expr83 + expr133 + expr134 + expr263 + (0 * expr3 * By_4) + ((-1 / 2 : Real) * expr3 * By_5) + expr88
    + expr135 + expr136)
  let expr282 := (expr281 * expr281)
  let expr283 := (expr93 + expr139 + expr140 + expr267 + (0 * expr3 * Bz_4) + ((-1 / 2 : Real) * expr3 * Bz_5) + expr98
    + expr141 + expr142)
  let expr284 := ((1 / 2 : Real) * (expr280 + expr282 + (expr283 * expr283)))
  let expr285 := ((expr44 * (expr275 - (((1 / 2 : Real) * (expr274 + expr277 + ((expr278 * expr278) / expr273))) +
    expr284))) + expr284)
  let expr286 := ((expr274 + expr285) - expr280)
  let expr287 := (expr34 + expr147 + expr36 + expr245 + (expr3 * expr3 * rho_4) + expr246 + expr39 + expr148 + expr41)
  let expr288 := ((expr33 * expr33) / expr287)
  let expr289 := (expr45 + expr151 + expr47 + expr249 + (expr3 * expr3 * energy_4) + expr250 + expr50 + expr152 +
    expr52)
  let expr290 := (expr54 + expr154 + expr56 + expr252 + (expr3 * expr3 * momy_4) + expr253 + expr59 + expr155 + expr61)
  let expr291 := ((expr290 * expr290) / expr287)
  let expr292 := (expr64 + expr158 + expr66 + expr256 + (expr3 * expr3 * momz_4) + expr257 + expr69 + expr159 + expr71)
  let expr293 := (expr73 + expr161 + expr75 + expr259 + (expr3 * expr3 * Bx_4) + expr260 + expr78 + expr162 + expr80)
  let expr294 := (expr293 * expr293)
  let expr295 := (expr83 + expr165 + expr85 + expr263 + (expr3 * expr3 * By_4) + expr264 + expr88 + expr166 + expr90)
  let expr296 := (expr295 * expr295)
  let expr297 := (expr93 + expr169 + expr95 + expr267 + (expr3 * expr3 * Bz_4) + expr268 + expr98 + expr170 + expr100)
  let expr298 := ((1 / 2 : Real) * (expr294 + expr296 + (expr297 * expr297)))
  let expr299 := ((expr44 * (expr289 - (((1 / 2 : Real) * (expr288 + expr291 + ((expr292 * expr292) / expr287))) +
    expr298))) + expr298)
  let expr300 := ((expr288 + expr299) - expr294)
  let expr301 := (((expr12 * expr62) / expr42) - (expr81 * expr91))
  let expr302 := (((expr18 * expr120) / expr109) - (expr131 * expr137))
  let expr303 := (((expr21 * expr156) / expr149) - (expr163 * expr167))
  let expr304 := (((expr26 * expr190) / expr179) - (expr201 * expr207))
  let expr305 := (((expr27 * expr220) / expr217) - (expr223 * expr225))
  let expr306 := (((expr28 * expr234) / expr231) - (expr237 * expr239))
  let expr307 := (((expr31 * expr254) / expr247) - (expr261 * expr265))
  let expr308 := (((expr32 * expr276) / expr273) - (expr279 * expr281))
  let expr309 := (((expr33 * expr290) / expr287) - (expr293 * expr295))
  let expr310 := (((expr12 * expr72) / expr42) - (expr81 * expr101))
  let expr311 := (((expr18 * expr126) / expr109) - (expr131 * expr143))
  let expr312 := (((expr21 * expr160) / expr149) - (expr163 * expr171))
  let expr313 := (((expr26 * expr196) / expr179) - (expr201 * expr213))
  let expr314 := (((expr27 * expr222) / expr217) - (expr223 * expr227))
  let expr315 := (((expr28 * expr236) / expr231) - (expr237 * expr241))
  let expr316 := (((expr31 * expr258) / expr247) - (expr261 * expr269))
  let expr317 := (((expr32 * expr278) / expr273) - (expr279 * expr283))
  let expr318 := (((expr33 * expr292) / expr287) - (expr293 * expr297))
  let expr319 := (expr1 * expr1 * 1 * 1 * 0)
  let expr320 := (expr13 * expr1 * 1 * 1 * 0)
  let expr321 := (expr1 * expr13 * 1 * 1 * 0)
  let expr322 := (expr319 + expr320 + expr319 + expr321 + (expr13 * expr13 * 1 * 1 * 0) + expr321 + expr319 + expr320 +
    expr319)
  let expr323 := (expr12 / expr42)
  let expr324 := (expr91 * expr323)
  let expr325 := (expr62 / expr42)
  let expr326 := (expr81 * expr325)
  let expr327 := (expr324 - expr326)
  let expr328 := (expr18 / expr109)
  let expr329 := (expr137 * expr328)
  let expr330 := (expr120 / expr109)
  let expr331 := (expr131 * expr330)
  let expr332 := (expr329 - expr331)
  let expr333 := (expr21 / expr149)
  let expr334 := (expr167 * expr333)
  let expr335 := (expr156 / expr149)
  let expr336 := (expr163 * expr335)
  let expr337 := (expr334 - expr336)
  let expr338 := (expr26 / expr179)
  let expr339 := (expr207 * expr338)
  let expr340 := (expr190 / expr179)
  let expr341 := (expr201 * expr340)
  let expr342 := (expr339 - expr341)
  let expr343 := (expr27 / expr217)
  let expr344 := (expr225 * expr343)
  let expr345 := (expr220 / expr217)
  let expr346 := (expr223 * expr345)
  let expr347 := (expr344 - expr346)
  let expr348 := (expr28 / expr231)
  let expr349 := (expr239 * expr348)
  let expr350 := (expr234 / expr231)
  let expr351 := (expr237 * expr350)
  let expr352 := (expr349 - expr351)
  let expr353 := (expr31 / expr247)
  let expr354 := (expr265 * expr353)
  let expr355 := (expr254 / expr247)
  let expr356 := (expr261 * expr355)
  let expr357 := (expr354 - expr356)
  let expr358 := (expr32 / expr273)
  let expr359 := (expr281 * expr358)
  let expr360 := (expr276 / expr273)
  let expr361 := (expr279 * expr360)
  let expr362 := (expr359 - expr361)
  let expr363 := (expr33 / expr287)
  let expr364 := (expr295 * expr363)
  let expr365 := (expr290 / expr287)
  let expr366 := (expr293 * expr365)
  let expr367 := (expr364 - expr366)
  let expr368 := (expr72 / expr42)
  let expr369 := ((expr101 * expr323) - (expr81 * expr368))
  let expr370 := (expr126 / expr109)
  let expr371 := ((expr143 * expr328) - (expr131 * expr370))
  let expr372 := (expr160 / expr149)
  let expr373 := ((expr171 * expr333) - (expr163 * expr372))
  let expr374 := (expr196 / expr179)
  let expr375 := ((expr213 * expr338) - (expr201 * expr374))
  let expr376 := (expr222 / expr217)
  let expr377 := ((expr227 * expr343) - (expr223 * expr376))
  let expr378 := (expr236 / expr231)
  let expr379 := ((expr241 * expr348) - (expr237 * expr378))
  let expr380 := (expr258 / expr247)
  let expr381 := ((expr269 * expr353) - (expr261 * expr380))
  let expr382 := (expr278 / expr273)
  let expr383 := ((expr283 * expr358) - (expr279 * expr382))
  let expr384 := (expr292 / expr287)
  let expr385 := ((expr297 * expr363) - (expr293 * expr384))
  let expr386 := (expr53 + expr103)
  let expr387 := ((expr81 * expr323) + (expr91 * expr325) + (expr101 * expr368))
  let expr388 := ((expr386 * expr323) - (expr81 * expr387))
  let expr389 := (expr115 + expr145)
  let expr390 := ((expr131 * expr328) + (expr137 * expr330) + (expr143 * expr370))
  let expr391 := ((expr389 * expr328) - (expr131 * expr390))
  let expr392 := (expr153 + expr173)
  let expr393 := ((expr163 * expr333) + (expr167 * expr335) + (expr171 * expr372))
  let expr394 := ((expr392 * expr333) - (expr163 * expr393))
  let expr395 := (expr185 + expr215)
  let expr396 := ((expr201 * expr338) + (expr207 * expr340) + (expr213 * expr374))
  let expr397 := ((expr395 * expr338) - (expr201 * expr396))
  let expr398 := (expr219 + expr229)
  let expr399 := ((expr223 * expr343) + (expr225 * expr345) + (expr227 * expr376))
  let expr400 := ((expr398 * expr343) - (expr223 * expr399))
  let expr401 := (expr233 + expr243)
  let expr402 := ((expr237 * expr348) + (expr239 * expr350) + (expr241 * expr378))
  let expr403 := ((expr401 * expr348) - (expr237 * expr402))
  let expr404 := (expr251 + expr271)
  let expr405 := ((expr261 * expr353) + (expr265 * expr355) + (expr269 * expr380))
  let expr406 := ((expr404 * expr353) - (expr261 * expr405))
  let expr407 := (expr275 + expr285)
  let expr408 := ((expr279 * expr358) + (expr281 * expr360) + (expr283 * expr382))
  let expr409 := ((expr407 * expr358) - (expr279 * expr408))
  let expr410 := (expr289 + expr299)
  let expr411 := ((expr293 * expr363) + (expr295 * expr365) + (expr297 * expr384))
  let expr412 := ((expr410 * expr363) - (expr293 * expr411))
  let expr413 := (-3 * expr3)
  let expr414 := (3 * expr3)
  let expr415 := (expr1 * expr1 * expr413 * 1 * 0)
  let expr416 := (expr13 * expr1 * 0 * 1 * 0)
  let expr417 := (expr1 * expr1 * expr414 * 1 * 0)
  let expr418 := (expr13 * expr13 * 0 * 1 * 0)
  let expr419 := (expr1 * expr1 * 1 * expr4 * 0)
  let expr420 := (expr1 * expr13 * 1 * 0 * 0)
  let expr421 := (expr13 * expr13 * 1 * 0 * 0)
  let expr422 := (expr1 * expr1 * 1 * expr3 * 0)
  let expr423 := (expr13 * expr13 * 0 * 0 * 0)
  let expr424 := (expr1 * expr1 * 1 * (2 / 5 : Real) * 0)
  let expr425 := (expr13 * expr1 * 1 * (2 / 5 : Real) * 0)
  let expr426 := (expr1 * expr13 * 1 * (-1 / 2 : Real) * 0)
  let expr427 := (expr1 * expr1 * expr413 * (2 / 5 : Real) * 0)
  let expr428 := (expr13 * expr1 * 0 * (2 / 5 : Real) * 0)
  let expr429 := (expr1 * expr1 * expr414 * (2 / 5 : Real) * 0)
  let expr430 := (((expr62 * expr12) / expr42) - (expr91 * expr81))
  let expr431 := (((expr120 * expr18) / expr109) - (expr137 * expr131))
  let expr432 := (((expr156 * expr21) / expr149) - (expr167 * expr163))
  let expr433 := (((expr190 * expr26) / expr179) - (expr207 * expr201))
  let expr434 := (((expr220 * expr27) / expr217) - (expr225 * expr223))
  let expr435 := (((expr234 * expr28) / expr231) - (expr239 * expr237))
  let expr436 := (((expr254 * expr31) / expr247) - (expr265 * expr261))
  let expr437 := (((expr276 * expr32) / expr273) - (expr281 * expr279))
  let expr438 := (((expr290 * expr33) / expr287) - (expr295 * expr293))
  let expr439 := ((expr63 + expr103) - expr92)
  let expr440 := ((expr121 + expr145) - expr138)
  let expr441 := ((expr157 + expr173) - expr168)
  let expr442 := ((expr191 + expr215) - expr208)
  let expr443 := ((expr221 + expr229) - expr226)
  let expr444 := ((expr235 + expr243) - expr240)
  let expr445 := ((expr255 + expr271) - expr266)
  let expr446 := ((expr277 + expr285) - expr282)
  let expr447 := ((expr291 + expr299) - expr296)
  let expr448 := (((expr62 * expr72) / expr42) - (expr91 * expr101))
  let expr449 := (((expr120 * expr126) / expr109) - (expr137 * expr143))
  let expr450 := (((expr156 * expr160) / expr149) - (expr167 * expr171))
  let expr451 := (((expr190 * expr196) / expr179) - (expr207 * expr213))
  let expr452 := (((expr220 * expr222) / expr217) - (expr225 * expr227))
  let expr453 := (((expr234 * expr236) / expr231) - (expr239 * expr241))
  let expr454 := (((expr254 * expr258) / expr247) - (expr265 * expr269))
  let expr455 := (((expr276 * expr278) / expr273) - (expr281 * expr283))
  let expr456 := (((expr290 * expr292) / expr287) - (expr295 * expr297))
  let expr457 := (expr326 - expr324)
  let expr458 := (expr331 - expr329)
  let expr459 := (expr336 - expr334)
  let expr460 := (expr341 - expr339)
  let expr461 := (expr346 - expr344)
  let expr462 := (expr351 - expr349)
  let expr463 := (expr356 - expr354)
  let expr464 := (expr361 - expr359)
  let expr465 := (expr366 - expr364)
  let expr466 := ((expr101 * expr325) - (expr91 * expr368))
  let expr467 := ((expr143 * expr330) - (expr137 * expr370))
  let expr468 := ((expr171 * expr335) - (expr167 * expr372))
  let expr469 := ((expr213 * expr340) - (expr207 * expr374))
  let expr470 := ((expr227 * expr345) - (expr225 * expr376))
  let expr471 := ((expr241 * expr350) - (expr239 * expr378))
  let expr472 := ((expr269 * expr355) - (expr265 * expr380))
  let expr473 := ((expr283 * expr360) - (expr281 * expr382))
  let expr474 := ((expr297 * expr365) - (expr295 * expr384))
  let expr475 := ((expr386 * expr325) - (expr91 * expr387))
  let expr476 := ((expr389 * expr330) - (expr137 * expr390))
  let expr477 := ((expr392 * expr335) - (expr167 * expr393))
  let expr478 := ((expr395 * expr340) - (expr207 * expr396))
  let expr479 := ((expr398 * expr345) - (expr225 * expr399))
  let expr480 := ((expr401 * expr350) - (expr239 * expr402))
  let expr481 := ((expr404 * expr355) - (expr265 * expr405))
  let expr482 := ((expr407 * expr360) - (expr281 * expr408))
  let expr483 := ((expr410 * expr365) - (expr295 * expr411))
  let expr484 := (expr1 * expr1 * expr4 * 1 * 0)
  let expr485 := (expr1 * expr1 * expr3 * 1 * 0)
  let expr486 := (expr1 * expr1 * (2 / 5 : Real) * 1 * 0)
  let expr487 := (expr13 * expr1 * (-1 / 2 : Real) * 1 * 0)
  let expr488 := (expr1 * expr13 * (2 / 5 : Real) * 1 * 0)
  let expr489 := (expr1 * expr1 * 1 * expr413 * 0)
  let expr490 := (expr1 * expr1 * 1 * expr414 * 0)
  let expr491 := (expr1 * expr1 * (2 / 5 : Real) * expr413 * 0)
  let expr492 := (expr1 * expr13 * (2 / 5 : Real) * 0 * 0)
  let expr493 := (expr1 * expr1 * (2 / 5 : Real) * expr414 * 0)
  {
    dg_volume_integral_rho_0 := 0
    dg_volume_integral_rho_1 := ((expr1 * expr1 * 1 * 1 * expr12) + (expr13 * expr1 * 1 * 1 * expr18) + (expr1 * expr1 *
      1 * 1 * expr21) + (expr1 * expr13 * 1 * 1 * expr26) + (expr13 * expr13 * 1 * 1 * expr27) + (expr1 * expr13 * 1 * 1
      * expr28) + (expr1 * expr1 * 1 * 1 * expr31) + (expr13 * expr1 * 1 * 1 * expr32) + (expr1 * expr1 * 1 * 1 *
      expr33))
    dg_volume_integral_rho_2 := ((expr1 * expr1 * expr413 * 1 * expr12) + (expr13 * expr1 * 0 * 1 * expr18) + (expr1 *
      expr1 * expr414 * 1 * expr21) + (expr1 * expr13 * expr413 * 1 * expr26) + (expr13 * expr13 * 0 * 1 * expr27) +
      (expr1 * expr13 * expr414 * 1 * expr28) + (expr1 * expr1 * expr413 * 1 * expr31) + (expr13 * expr1 * 0 * 1 *
      expr32) + (expr1 * expr1 * expr414 * 1 * expr33))
    dg_volume_integral_rho_3 := 0
    dg_volume_integral_rho_4 := ((expr1 * expr1 * 1 * expr4 * expr12) + (expr13 * expr1 * 1 * expr4 * expr18) + (expr1 *
      expr1 * 1 * expr4 * expr21) + (expr1 * expr13 * 1 * 0 * expr26) + (expr13 * expr13 * 1 * 0 * expr27) + (expr1 *
      expr13 * 1 * 0 * expr28) + (expr1 * expr1 * 1 * expr3 * expr31) + (expr13 * expr1 * 1 * expr3 * expr32) + (expr1 *
      expr1 * 1 * expr3 * expr33))
    dg_volume_integral_rho_5 := ((expr1 * expr1 * expr413 * expr4 * expr12) + (expr13 * expr1 * 0 * expr4 * expr18) +
      (expr1 * expr1 * expr414 * expr4 * expr21) + (expr1 * expr13 * expr413 * 0 * expr26) + (expr13 * expr13 * 0 * 0 *
      expr27) + (expr1 * expr13 * expr414 * 0 * expr28) + (expr1 * expr1 * expr413 * expr3 * expr31) + (expr13 * expr1 *
      0 * expr3 * expr32) + (expr1 * expr1 * expr414 * expr3 * expr33))
    dg_volume_integral_rho_6 := 0
    dg_volume_integral_rho_7 := ((expr1 * expr1 * 1 * (2 / 5 : Real) * expr12) + (expr13 * expr1 * 1 * (2 / 5 : Real) *
      expr18) + (expr1 * expr1 * 1 * (2 / 5 : Real) * expr21) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr26) +
      (expr13 * expr13 * 1 * (-1 / 2 : Real) * expr27) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr28) + (expr1 *
      expr1 * 1 * (2 / 5 : Real) * expr31) + (expr13 * expr1 * 1 * (2 / 5 : Real) * expr32) + (expr1 * expr1 * 1 * (2 /
      5 : Real) * expr33))
    dg_volume_integral_rho_8 := ((expr1 * expr1 * expr413 * (2 / 5 : Real) * expr12) + (expr13 * expr1 * 0 * (2 / 5 :
      Real) * expr18) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr21) + (expr1 * expr13 * expr413 * (-1 / 2 :
      Real) * expr26) + (expr13 * expr13 * 0 * (-1 / 2 : Real) * expr27) + (expr1 * expr13 * expr414 * (-1 / 2 : Real) *
      expr28) + (expr1 * expr1 * expr413 * (2 / 5 : Real) * expr31) + (expr13 * expr1 * 0 * (2 / 5 : Real) * expr32) +
      (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr33))
    dg_volume_integral_momx_0 := 0
    dg_volume_integral_momx_1 := ((expr1 * expr1 * 1 * 1 * expr104) + (expr13 * expr1 * 1 * 1 * expr146) + (expr1 *
      expr1 * 1 * 1 * expr174) + (expr1 * expr13 * 1 * 1 * expr216) + (expr13 * expr13 * 1 * 1 * expr230) + (expr1 *
      expr13 * 1 * 1 * expr244) + (expr1 * expr1 * 1 * 1 * expr272) + (expr13 * expr1 * 1 * 1 * expr286) + (expr1 *
      expr1 * 1 * 1 * expr300))
    dg_volume_integral_momx_2 := ((expr1 * expr1 * expr413 * 1 * expr104) + (expr13 * expr1 * 0 * 1 * expr146) + (expr1
      * expr1 * expr414 * 1 * expr174) + (expr1 * expr13 * expr413 * 1 * expr216) + (expr13 * expr13 * 0 * 1 * expr230)
      + (expr1 * expr13 * expr414 * 1 * expr244) + (expr1 * expr1 * expr413 * 1 * expr272) + (expr13 * expr1 * 0 * 1 *
      expr286) + (expr1 * expr1 * expr414 * 1 * expr300))
    dg_volume_integral_momx_3 := 0
    dg_volume_integral_momx_4 := ((expr1 * expr1 * 1 * expr4 * expr104) + (expr13 * expr1 * 1 * expr4 * expr146) +
      (expr1 * expr1 * 1 * expr4 * expr174) + (expr1 * expr13 * 1 * 0 * expr216) + (expr13 * expr13 * 1 * 0 * expr230) +
      (expr1 * expr13 * 1 * 0 * expr244) + (expr1 * expr1 * 1 * expr3 * expr272) + (expr13 * expr1 * 1 * expr3 *
      expr286) + (expr1 * expr1 * 1 * expr3 * expr300))
    dg_volume_integral_momx_5 := ((expr1 * expr1 * expr413 * expr4 * expr104) + (expr13 * expr1 * 0 * expr4 * expr146) +
      (expr1 * expr1 * expr414 * expr4 * expr174) + (expr1 * expr13 * expr413 * 0 * expr216) + (expr13 * expr13 * 0 * 0
      * expr230) + (expr1 * expr13 * expr414 * 0 * expr244) + (expr1 * expr1 * expr413 * expr3 * expr272) + (expr13 *
      expr1 * 0 * expr3 * expr286) + (expr1 * expr1 * expr414 * expr3 * expr300))
    dg_volume_integral_momx_6 := 0
    dg_volume_integral_momx_7 := ((expr1 * expr1 * 1 * (2 / 5 : Real) * expr104) + (expr13 * expr1 * 1 * (2 / 5 : Real)
      * expr146) + (expr1 * expr1 * 1 * (2 / 5 : Real) * expr174) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr216) +
      (expr13 * expr13 * 1 * (-1 / 2 : Real) * expr230) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr244) + (expr1 *
      expr1 * 1 * (2 / 5 : Real) * expr272) + (expr13 * expr1 * 1 * (2 / 5 : Real) * expr286) + (expr1 * expr1 * 1 * (2
      / 5 : Real) * expr300))
    dg_volume_integral_momx_8 := ((expr1 * expr1 * expr413 * (2 / 5 : Real) * expr104) + (expr13 * expr1 * 0 * (2 / 5 :
      Real) * expr146) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr174) + (expr1 * expr13 * expr413 * (-1 / 2 :
      Real) * expr216) + (expr13 * expr13 * 0 * (-1 / 2 : Real) * expr230) + (expr1 * expr13 * expr414 * (-1 / 2 : Real)
      * expr244) + (expr1 * expr1 * expr413 * (2 / 5 : Real) * expr272) + (expr13 * expr1 * 0 * (2 / 5 : Real) *
      expr286) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr300))
    dg_volume_integral_momy_0 := 0
    dg_volume_integral_momy_1 := ((expr1 * expr1 * 1 * 1 * expr301) + (expr13 * expr1 * 1 * 1 * expr302) + (expr1 *
      expr1 * 1 * 1 * expr303) + (expr1 * expr13 * 1 * 1 * expr304) + (expr13 * expr13 * 1 * 1 * expr305) + (expr1 *
      expr13 * 1 * 1 * expr306) + (expr1 * expr1 * 1 * 1 * expr307) + (expr13 * expr1 * 1 * 1 * expr308) + (expr1 *
      expr1 * 1 * 1 * expr309))
    dg_volume_integral_momy_2 := ((expr1 * expr1 * expr413 * 1 * expr301) + (expr13 * expr1 * 0 * 1 * expr302) + (expr1
      * expr1 * expr414 * 1 * expr303) + (expr1 * expr13 * expr413 * 1 * expr304) + (expr13 * expr13 * 0 * 1 * expr305)
      + (expr1 * expr13 * expr414 * 1 * expr306) + (expr1 * expr1 * expr413 * 1 * expr307) + (expr13 * expr1 * 0 * 1 *
      expr308) + (expr1 * expr1 * expr414 * 1 * expr309))
    dg_volume_integral_momy_3 := 0
    dg_volume_integral_momy_4 := ((expr1 * expr1 * 1 * expr4 * expr301) + (expr13 * expr1 * 1 * expr4 * expr302) +
      (expr1 * expr1 * 1 * expr4 * expr303) + (expr1 * expr13 * 1 * 0 * expr304) + (expr13 * expr13 * 1 * 0 * expr305) +
      (expr1 * expr13 * 1 * 0 * expr306) + (expr1 * expr1 * 1 * expr3 * expr307) + (expr13 * expr1 * 1 * expr3 *
      expr308) + (expr1 * expr1 * 1 * expr3 * expr309))
    dg_volume_integral_momy_5 := ((expr1 * expr1 * expr413 * expr4 * expr301) + (expr13 * expr1 * 0 * expr4 * expr302) +
      (expr1 * expr1 * expr414 * expr4 * expr303) + (expr1 * expr13 * expr413 * 0 * expr304) + (expr13 * expr13 * 0 * 0
      * expr305) + (expr1 * expr13 * expr414 * 0 * expr306) + (expr1 * expr1 * expr413 * expr3 * expr307) + (expr13 *
      expr1 * 0 * expr3 * expr308) + (expr1 * expr1 * expr414 * expr3 * expr309))
    dg_volume_integral_momy_6 := 0
    dg_volume_integral_momy_7 := ((expr1 * expr1 * 1 * (2 / 5 : Real) * expr301) + (expr13 * expr1 * 1 * (2 / 5 : Real)
      * expr302) + (expr1 * expr1 * 1 * (2 / 5 : Real) * expr303) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr304) +
      (expr13 * expr13 * 1 * (-1 / 2 : Real) * expr305) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr306) + (expr1 *
      expr1 * 1 * (2 / 5 : Real) * expr307) + (expr13 * expr1 * 1 * (2 / 5 : Real) * expr308) + (expr1 * expr1 * 1 * (2
      / 5 : Real) * expr309))
    dg_volume_integral_momy_8 := ((expr1 * expr1 * expr413 * (2 / 5 : Real) * expr301) + (expr13 * expr1 * 0 * (2 / 5 :
      Real) * expr302) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr303) + (expr1 * expr13 * expr413 * (-1 / 2 :
      Real) * expr304) + (expr13 * expr13 * 0 * (-1 / 2 : Real) * expr305) + (expr1 * expr13 * expr414 * (-1 / 2 : Real)
      * expr306) + (expr1 * expr1 * expr413 * (2 / 5 : Real) * expr307) + (expr13 * expr1 * 0 * (2 / 5 : Real) *
      expr308) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr309))
    dg_volume_integral_momz_0 := 0
    dg_volume_integral_momz_1 := ((expr1 * expr1 * 1 * 1 * expr310) + (expr13 * expr1 * 1 * 1 * expr311) + (expr1 *
      expr1 * 1 * 1 * expr312) + (expr1 * expr13 * 1 * 1 * expr313) + (expr13 * expr13 * 1 * 1 * expr314) + (expr1 *
      expr13 * 1 * 1 * expr315) + (expr1 * expr1 * 1 * 1 * expr316) + (expr13 * expr1 * 1 * 1 * expr317) + (expr1 *
      expr1 * 1 * 1 * expr318))
    dg_volume_integral_momz_2 := ((expr1 * expr1 * expr413 * 1 * expr310) + (expr13 * expr1 * 0 * 1 * expr311) + (expr1
      * expr1 * expr414 * 1 * expr312) + (expr1 * expr13 * expr413 * 1 * expr313) + (expr13 * expr13 * 0 * 1 * expr314)
      + (expr1 * expr13 * expr414 * 1 * expr315) + (expr1 * expr1 * expr413 * 1 * expr316) + (expr13 * expr1 * 0 * 1 *
      expr317) + (expr1 * expr1 * expr414 * 1 * expr318))
    dg_volume_integral_momz_3 := 0
    dg_volume_integral_momz_4 := ((expr1 * expr1 * 1 * expr4 * expr310) + (expr13 * expr1 * 1 * expr4 * expr311) +
      (expr1 * expr1 * 1 * expr4 * expr312) + (expr1 * expr13 * 1 * 0 * expr313) + (expr13 * expr13 * 1 * 0 * expr314) +
      (expr1 * expr13 * 1 * 0 * expr315) + (expr1 * expr1 * 1 * expr3 * expr316) + (expr13 * expr1 * 1 * expr3 *
      expr317) + (expr1 * expr1 * 1 * expr3 * expr318))
    dg_volume_integral_momz_5 := ((expr1 * expr1 * expr413 * expr4 * expr310) + (expr13 * expr1 * 0 * expr4 * expr311) +
      (expr1 * expr1 * expr414 * expr4 * expr312) + (expr1 * expr13 * expr413 * 0 * expr313) + (expr13 * expr13 * 0 * 0
      * expr314) + (expr1 * expr13 * expr414 * 0 * expr315) + (expr1 * expr1 * expr413 * expr3 * expr316) + (expr13 *
      expr1 * 0 * expr3 * expr317) + (expr1 * expr1 * expr414 * expr3 * expr318))
    dg_volume_integral_momz_6 := 0
    dg_volume_integral_momz_7 := ((expr1 * expr1 * 1 * (2 / 5 : Real) * expr310) + (expr13 * expr1 * 1 * (2 / 5 : Real)
      * expr311) + (expr1 * expr1 * 1 * (2 / 5 : Real) * expr312) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr313) +
      (expr13 * expr13 * 1 * (-1 / 2 : Real) * expr314) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr315) + (expr1 *
      expr1 * 1 * (2 / 5 : Real) * expr316) + (expr13 * expr1 * 1 * (2 / 5 : Real) * expr317) + (expr1 * expr1 * 1 * (2
      / 5 : Real) * expr318))
    dg_volume_integral_momz_8 := ((expr1 * expr1 * expr413 * (2 / 5 : Real) * expr310) + (expr13 * expr1 * 0 * (2 / 5 :
      Real) * expr311) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr312) + (expr1 * expr13 * expr413 * (-1 / 2 :
      Real) * expr313) + (expr13 * expr13 * 0 * (-1 / 2 : Real) * expr314) + (expr1 * expr13 * expr414 * (-1 / 2 : Real)
      * expr315) + (expr1 * expr1 * expr413 * (2 / 5 : Real) * expr316) + (expr13 * expr1 * 0 * (2 / 5 : Real) *
      expr317) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr318))
    dg_volume_integral_Bx_0 := 0
    dg_volume_integral_Bx_1 := expr322
    dg_volume_integral_Bx_2 := (expr415 + expr416 + expr417 + (expr1 * expr13 * expr413 * 1 * 0) + expr418 + (expr1 *
      expr13 * expr414 * 1 * 0) + expr415 + expr416 + expr417)
    dg_volume_integral_Bx_3 := 0
    dg_volume_integral_Bx_4 := (expr419 + (expr13 * expr1 * 1 * expr4 * 0) + expr419 + expr420 + expr421 + expr420 +
      expr422 + (expr13 * expr1 * 1 * expr3 * 0) + expr422)
    dg_volume_integral_Bx_5 := ((expr1 * expr1 * expr413 * expr4 * 0) + (expr13 * expr1 * 0 * expr4 * 0) + (expr1 *
      expr1 * expr414 * expr4 * 0) + (expr1 * expr13 * expr413 * 0 * 0) + expr423 + (expr1 * expr13 * expr414 * 0 * 0) +
      (expr1 * expr1 * expr413 * expr3 * 0) + (expr13 * expr1 * 0 * expr3 * 0) + (expr1 * expr1 * expr414 * expr3 * 0))
    dg_volume_integral_Bx_6 := 0
    dg_volume_integral_Bx_7 := (expr424 + expr425 + expr424 + expr426 + (expr13 * expr13 * 1 * (-1 / 2 : Real) * 0) +
      expr426 + expr424 + expr425 + expr424)
    dg_volume_integral_Bx_8 := (expr427 + expr428 + expr429 + (expr1 * expr13 * expr413 * (-1 / 2 : Real) * 0) + (expr13
      * expr13 * 0 * (-1 / 2 : Real) * 0) + (expr1 * expr13 * expr414 * (-1 / 2 : Real) * 0) + expr427 + expr428 +
      expr429)
    dg_volume_integral_By_0 := 0
    dg_volume_integral_By_1 := ((expr1 * expr1 * 1 * 1 * expr327) + (expr13 * expr1 * 1 * 1 * expr332) + (expr1 * expr1
      * 1 * 1 * expr337) + (expr1 * expr13 * 1 * 1 * expr342) + (expr13 * expr13 * 1 * 1 * expr347) + (expr1 * expr13 *
      1 * 1 * expr352) + (expr1 * expr1 * 1 * 1 * expr357) + (expr13 * expr1 * 1 * 1 * expr362) + (expr1 * expr1 * 1 * 1
      * expr367))
    dg_volume_integral_By_2 := ((expr1 * expr1 * expr413 * 1 * expr327) + (expr13 * expr1 * 0 * 1 * expr332) + (expr1 *
      expr1 * expr414 * 1 * expr337) + (expr1 * expr13 * expr413 * 1 * expr342) + (expr13 * expr13 * 0 * 1 * expr347) +
      (expr1 * expr13 * expr414 * 1 * expr352) + (expr1 * expr1 * expr413 * 1 * expr357) + (expr13 * expr1 * 0 * 1 *
      expr362) + (expr1 * expr1 * expr414 * 1 * expr367))
    dg_volume_integral_By_3 := 0
    dg_volume_integral_By_4 := ((expr1 * expr1 * 1 * expr4 * expr327) + (expr13 * expr1 * 1 * expr4 * expr332) + (expr1
      * expr1 * 1 * expr4 * expr337) + (expr1 * expr13 * 1 * 0 * expr342) + (expr13 * expr13 * 1 * 0 * expr347) + (expr1
      * expr13 * 1 * 0 * expr352) + (expr1 * expr1 * 1 * expr3 * expr357) + (expr13 * expr1 * 1 * expr3 * expr362) +
      (expr1 * expr1 * 1 * expr3 * expr367))
    dg_volume_integral_By_5 := ((expr1 * expr1 * expr413 * expr4 * expr327) + (expr13 * expr1 * 0 * expr4 * expr332) +
      (expr1 * expr1 * expr414 * expr4 * expr337) + (expr1 * expr13 * expr413 * 0 * expr342) + (expr13 * expr13 * 0 * 0
      * expr347) + (expr1 * expr13 * expr414 * 0 * expr352) + (expr1 * expr1 * expr413 * expr3 * expr357) + (expr13 *
      expr1 * 0 * expr3 * expr362) + (expr1 * expr1 * expr414 * expr3 * expr367))
    dg_volume_integral_By_6 := 0
    dg_volume_integral_By_7 := ((expr1 * expr1 * 1 * (2 / 5 : Real) * expr327) + (expr13 * expr1 * 1 * (2 / 5 : Real) *
      expr332) + (expr1 * expr1 * 1 * (2 / 5 : Real) * expr337) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr342) +
      (expr13 * expr13 * 1 * (-1 / 2 : Real) * expr347) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr352) + (expr1 *
      expr1 * 1 * (2 / 5 : Real) * expr357) + (expr13 * expr1 * 1 * (2 / 5 : Real) * expr362) + (expr1 * expr1 * 1 * (2
      / 5 : Real) * expr367))
    dg_volume_integral_By_8 := ((expr1 * expr1 * expr413 * (2 / 5 : Real) * expr327) + (expr13 * expr1 * 0 * (2 / 5 :
      Real) * expr332) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr337) + (expr1 * expr13 * expr413 * (-1 / 2 :
      Real) * expr342) + (expr13 * expr13 * 0 * (-1 / 2 : Real) * expr347) + (expr1 * expr13 * expr414 * (-1 / 2 : Real)
      * expr352) + (expr1 * expr1 * expr413 * (2 / 5 : Real) * expr357) + (expr13 * expr1 * 0 * (2 / 5 : Real) *
      expr362) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr367))
    dg_volume_integral_Bz_0 := 0
    dg_volume_integral_Bz_1 := ((expr1 * expr1 * 1 * 1 * expr369) + (expr13 * expr1 * 1 * 1 * expr371) + (expr1 * expr1
      * 1 * 1 * expr373) + (expr1 * expr13 * 1 * 1 * expr375) + (expr13 * expr13 * 1 * 1 * expr377) + (expr1 * expr13 *
      1 * 1 * expr379) + (expr1 * expr1 * 1 * 1 * expr381) + (expr13 * expr1 * 1 * 1 * expr383) + (expr1 * expr1 * 1 * 1
      * expr385))
    dg_volume_integral_Bz_2 := ((expr1 * expr1 * expr413 * 1 * expr369) + (expr13 * expr1 * 0 * 1 * expr371) + (expr1 *
      expr1 * expr414 * 1 * expr373) + (expr1 * expr13 * expr413 * 1 * expr375) + (expr13 * expr13 * 0 * 1 * expr377) +
      (expr1 * expr13 * expr414 * 1 * expr379) + (expr1 * expr1 * expr413 * 1 * expr381) + (expr13 * expr1 * 0 * 1 *
      expr383) + (expr1 * expr1 * expr414 * 1 * expr385))
    dg_volume_integral_Bz_3 := 0
    dg_volume_integral_Bz_4 := ((expr1 * expr1 * 1 * expr4 * expr369) + (expr13 * expr1 * 1 * expr4 * expr371) + (expr1
      * expr1 * 1 * expr4 * expr373) + (expr1 * expr13 * 1 * 0 * expr375) + (expr13 * expr13 * 1 * 0 * expr377) + (expr1
      * expr13 * 1 * 0 * expr379) + (expr1 * expr1 * 1 * expr3 * expr381) + (expr13 * expr1 * 1 * expr3 * expr383) +
      (expr1 * expr1 * 1 * expr3 * expr385))
    dg_volume_integral_Bz_5 := ((expr1 * expr1 * expr413 * expr4 * expr369) + (expr13 * expr1 * 0 * expr4 * expr371) +
      (expr1 * expr1 * expr414 * expr4 * expr373) + (expr1 * expr13 * expr413 * 0 * expr375) + (expr13 * expr13 * 0 * 0
      * expr377) + (expr1 * expr13 * expr414 * 0 * expr379) + (expr1 * expr1 * expr413 * expr3 * expr381) + (expr13 *
      expr1 * 0 * expr3 * expr383) + (expr1 * expr1 * expr414 * expr3 * expr385))
    dg_volume_integral_Bz_6 := 0
    dg_volume_integral_Bz_7 := ((expr1 * expr1 * 1 * (2 / 5 : Real) * expr369) + (expr13 * expr1 * 1 * (2 / 5 : Real) *
      expr371) + (expr1 * expr1 * 1 * (2 / 5 : Real) * expr373) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr375) +
      (expr13 * expr13 * 1 * (-1 / 2 : Real) * expr377) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr379) + (expr1 *
      expr1 * 1 * (2 / 5 : Real) * expr381) + (expr13 * expr1 * 1 * (2 / 5 : Real) * expr383) + (expr1 * expr1 * 1 * (2
      / 5 : Real) * expr385))
    dg_volume_integral_Bz_8 := ((expr1 * expr1 * expr413 * (2 / 5 : Real) * expr369) + (expr13 * expr1 * 0 * (2 / 5 :
      Real) * expr371) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr373) + (expr1 * expr13 * expr413 * (-1 / 2 :
      Real) * expr375) + (expr13 * expr13 * 0 * (-1 / 2 : Real) * expr377) + (expr1 * expr13 * expr414 * (-1 / 2 : Real)
      * expr379) + (expr1 * expr1 * expr413 * (2 / 5 : Real) * expr381) + (expr13 * expr1 * 0 * (2 / 5 : Real) *
      expr383) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr385))
    dg_volume_integral_energy_0 := 0
    dg_volume_integral_energy_1 := ((expr1 * expr1 * 1 * 1 * expr388) + (expr13 * expr1 * 1 * 1 * expr391) + (expr1 *
      expr1 * 1 * 1 * expr394) + (expr1 * expr13 * 1 * 1 * expr397) + (expr13 * expr13 * 1 * 1 * expr400) + (expr1 *
      expr13 * 1 * 1 * expr403) + (expr1 * expr1 * 1 * 1 * expr406) + (expr13 * expr1 * 1 * 1 * expr409) + (expr1 *
      expr1 * 1 * 1 * expr412))
    dg_volume_integral_energy_2 := ((expr1 * expr1 * expr413 * 1 * expr388) + (expr13 * expr1 * 0 * 1 * expr391) +
      (expr1 * expr1 * expr414 * 1 * expr394) + (expr1 * expr13 * expr413 * 1 * expr397) + (expr13 * expr13 * 0 * 1 *
      expr400) + (expr1 * expr13 * expr414 * 1 * expr403) + (expr1 * expr1 * expr413 * 1 * expr406) + (expr13 * expr1 *
      0 * 1 * expr409) + (expr1 * expr1 * expr414 * 1 * expr412))
    dg_volume_integral_energy_3 := 0
    dg_volume_integral_energy_4 := ((expr1 * expr1 * 1 * expr4 * expr388) + (expr13 * expr1 * 1 * expr4 * expr391) +
      (expr1 * expr1 * 1 * expr4 * expr394) + (expr1 * expr13 * 1 * 0 * expr397) + (expr13 * expr13 * 1 * 0 * expr400) +
      (expr1 * expr13 * 1 * 0 * expr403) + (expr1 * expr1 * 1 * expr3 * expr406) + (expr13 * expr1 * 1 * expr3 *
      expr409) + (expr1 * expr1 * 1 * expr3 * expr412))
    dg_volume_integral_energy_5 := ((expr1 * expr1 * expr413 * expr4 * expr388) + (expr13 * expr1 * 0 * expr4 * expr391)
      + (expr1 * expr1 * expr414 * expr4 * expr394) + (expr1 * expr13 * expr413 * 0 * expr397) + (expr13 * expr13 * 0 *
      0 * expr400) + (expr1 * expr13 * expr414 * 0 * expr403) + (expr1 * expr1 * expr413 * expr3 * expr406) + (expr13 *
      expr1 * 0 * expr3 * expr409) + (expr1 * expr1 * expr414 * expr3 * expr412))
    dg_volume_integral_energy_6 := 0
    dg_volume_integral_energy_7 := ((expr1 * expr1 * 1 * (2 / 5 : Real) * expr388) + (expr13 * expr1 * 1 * (2 / 5 :
      Real) * expr391) + (expr1 * expr1 * 1 * (2 / 5 : Real) * expr394) + (expr1 * expr13 * 1 * (-1 / 2 : Real) *
      expr397) + (expr13 * expr13 * 1 * (-1 / 2 : Real) * expr400) + (expr1 * expr13 * 1 * (-1 / 2 : Real) * expr403) +
      (expr1 * expr1 * 1 * (2 / 5 : Real) * expr406) + (expr13 * expr1 * 1 * (2 / 5 : Real) * expr409) + (expr1 * expr1
      * 1 * (2 / 5 : Real) * expr412))
    dg_volume_integral_energy_8 := ((expr1 * expr1 * expr413 * (2 / 5 : Real) * expr388) + (expr13 * expr1 * 0 * (2 / 5
      : Real) * expr391) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr394) + (expr1 * expr13 * expr413 * (-1 / 2 :
      Real) * expr397) + (expr13 * expr13 * 0 * (-1 / 2 : Real) * expr400) + (expr1 * expr13 * expr414 * (-1 / 2 : Real)
      * expr403) + (expr1 * expr1 * expr413 * (2 / 5 : Real) * expr406) + (expr13 * expr1 * 0 * (2 / 5 : Real) *
      expr409) + (expr1 * expr1 * expr414 * (2 / 5 : Real) * expr412))
  }

noncomputable def yVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let y := C.y
  let rho_0 := U_DG.dg_state_rho_0
  let rho_1 := U_DG.dg_state_rho_1
  let rho_2 := U_DG.dg_state_rho_2
  let rho_3 := U_DG.dg_state_rho_3
  let rho_4 := U_DG.dg_state_rho_4
  let rho_5 := U_DG.dg_state_rho_5
  let rho_6 := U_DG.dg_state_rho_6
  let rho_7 := U_DG.dg_state_rho_7
  let rho_8 := U_DG.dg_state_rho_8
  let momx_0 := U_DG.dg_state_momx_0
  let momx_1 := U_DG.dg_state_momx_1
  let momx_2 := U_DG.dg_state_momx_2
  let momx_3 := U_DG.dg_state_momx_3
  let momx_4 := U_DG.dg_state_momx_4
  let momx_5 := U_DG.dg_state_momx_5
  let momx_6 := U_DG.dg_state_momx_6
  let momx_7 := U_DG.dg_state_momx_7
  let momx_8 := U_DG.dg_state_momx_8
  let momy_0 := U_DG.dg_state_momy_0
  let momy_1 := U_DG.dg_state_momy_1
  let momy_2 := U_DG.dg_state_momy_2
  let momy_3 := U_DG.dg_state_momy_3
  let momy_4 := U_DG.dg_state_momy_4
  let momy_5 := U_DG.dg_state_momy_5
  let momy_6 := U_DG.dg_state_momy_6
  let momy_7 := U_DG.dg_state_momy_7
  let momy_8 := U_DG.dg_state_momy_8
  let momz_0 := U_DG.dg_state_momz_0
  let momz_1 := U_DG.dg_state_momz_1
  let momz_2 := U_DG.dg_state_momz_2
  let momz_3 := U_DG.dg_state_momz_3
  let momz_4 := U_DG.dg_state_momz_4
  let momz_5 := U_DG.dg_state_momz_5
  let momz_6 := U_DG.dg_state_momz_6
  let momz_7 := U_DG.dg_state_momz_7
  let momz_8 := U_DG.dg_state_momz_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let energy_0 := U_DG.dg_state_energy_0
  let energy_1 := U_DG.dg_state_energy_1
  let energy_2 := U_DG.dg_state_energy_2
  let energy_3 := U_DG.dg_state_energy_3
  let energy_4 := U_DG.dg_state_energy_4
  let energy_5 := U_DG.dg_state_energy_5
  let energy_6 := U_DG.dg_state_energy_6
  let energy_7 := U_DG.dg_state_energy_7
  let energy_8 := U_DG.dg_state_energy_8
  let gas_gamma := P.gas_gamma
  let expr1 := (5 / 9)
  let expr2 := (1 * 1 * momx_0)
  let expr3 := (Real.sqrt (3 / 5))
  let expr4 := (-(expr3))
  let expr5 := (expr4 * 1 * momx_1)
  let expr6 := ((2 / 5 : Real) * 1 * momx_2)
  let expr7 := (1 * expr4 * momx_3)
  let expr8 := ((2 / 5 : Real) * expr4 * momx_5)
  let expr9 := (1 * (2 / 5 : Real) * momx_6)
  let expr10 := (expr4 * (2 / 5 : Real) * momx_7)
  let expr11 := ((2 / 5 : Real) * (2 / 5 : Real) * momx_8)
  let expr12 := (expr2 + expr5 + expr6 + expr7 + (expr4 * expr4 * momx_4) + expr8 + expr9 + expr10 + expr11)
  let expr13 := (8 / 9)
  let expr14 := (0 * 1 * momx_1)
  let expr15 := ((-1 / 2 : Real) * 1 * momx_2)
  let expr16 := (0 * (2 / 5 : Real) * momx_7)
  let expr17 := ((-1 / 2 : Real) * (2 / 5 : Real) * momx_8)
  let expr18 := (expr2 + expr14 + expr15 + expr7 + (0 * expr4 * momx_4) + ((-1 / 2 : Real) * expr4 * momx_5) + expr9 +
    expr16 + expr17)
  let expr19 := (expr3 * 1 * momx_1)
  let expr20 := (expr3 * (2 / 5 : Real) * momx_7)
  let expr21 := (expr2 + expr19 + expr6 + expr7 + (expr3 * expr4 * momx_4) + expr8 + expr9 + expr20 + expr11)
  let expr22 := (1 * 0 * momx_3)
  let expr23 := ((2 / 5 : Real) * 0 * momx_5)
  let expr24 := (1 * (-1 / 2 : Real) * momx_6)
  let expr25 := ((2 / 5 : Real) * (-1 / 2 : Real) * momx_8)
  let expr26 := (expr2 + expr5 + expr6 + expr22 + (expr4 * 0 * momx_4) + expr23 + expr24 + (expr4 * (-1 / 2 : Real) *
    momx_7) + expr25)
  let expr27 := (expr2 + expr14 + expr15 + expr22 + (0 * 0 * momx_4) + ((-1 / 2 : Real) * 0 * momx_5) + expr24 + (0 *
    (-1 / 2 : Real) * momx_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * momx_8))
  let expr28 := (expr2 + expr19 + expr6 + expr22 + (expr3 * 0 * momx_4) + expr23 + expr24 + (expr3 * (-1 / 2 : Real) *
    momx_7) + expr25)
  let expr29 := (1 * expr3 * momx_3)
  let expr30 := ((2 / 5 : Real) * expr3 * momx_5)
  let expr31 := (expr2 + expr5 + expr6 + expr29 + (expr4 * expr3 * momx_4) + expr30 + expr9 + expr10 + expr11)
  let expr32 := (expr2 + expr14 + expr15 + expr29 + (0 * expr3 * momx_4) + ((-1 / 2 : Real) * expr3 * momx_5) + expr9 +
    expr16 + expr17)
  let expr33 := (expr2 + expr19 + expr6 + expr29 + (expr3 * expr3 * momx_4) + expr30 + expr9 + expr20 + expr11)
  let expr34 := (1 * 1 * rho_0)
  let expr35 := (expr4 * 1 * rho_1)
  let expr36 := ((2 / 5 : Real) * 1 * rho_2)
  let expr37 := (1 * expr4 * rho_3)
  let expr38 := ((2 / 5 : Real) * expr4 * rho_5)
  let expr39 := (1 * (2 / 5 : Real) * rho_6)
  let expr40 := (expr4 * (2 / 5 : Real) * rho_7)
  let expr41 := ((2 / 5 : Real) * (2 / 5 : Real) * rho_8)
  let expr42 := (expr34 + expr35 + expr36 + expr37 + (expr4 * expr4 * rho_4) + expr38 + expr39 + expr40 + expr41)
  let expr43 := ((expr12 * expr12) / expr42)
  let expr44 := (gas_gamma - 1)
  let expr45 := (1 * 1 * energy_0)
  let expr46 := (expr4 * 1 * energy_1)
  let expr47 := ((2 / 5 : Real) * 1 * energy_2)
  let expr48 := (1 * expr4 * energy_3)
  let expr49 := ((2 / 5 : Real) * expr4 * energy_5)
  let expr50 := (1 * (2 / 5 : Real) * energy_6)
  let expr51 := (expr4 * (2 / 5 : Real) * energy_7)
  let expr52 := ((2 / 5 : Real) * (2 / 5 : Real) * energy_8)
  let expr53 := (expr45 + expr46 + expr47 + expr48 + (expr4 * expr4 * energy_4) + expr49 + expr50 + expr51 + expr52)
  let expr54 := (1 * 1 * momy_0)
  let expr55 := (expr4 * 1 * momy_1)
  let expr56 := ((2 / 5 : Real) * 1 * momy_2)
  let expr57 := (1 * expr4 * momy_3)
  let expr58 := ((2 / 5 : Real) * expr4 * momy_5)
  let expr59 := (1 * (2 / 5 : Real) * momy_6)
  let expr60 := (expr4 * (2 / 5 : Real) * momy_7)
  let expr61 := ((2 / 5 : Real) * (2 / 5 : Real) * momy_8)
  let expr62 := (expr54 + expr55 + expr56 + expr57 + (expr4 * expr4 * momy_4) + expr58 + expr59 + expr60 + expr61)
  let expr63 := ((expr62 * expr62) / expr42)
  let expr64 := (1 * 1 * momz_0)
  let expr65 := (expr4 * 1 * momz_1)
  let expr66 := ((2 / 5 : Real) * 1 * momz_2)
  let expr67 := (1 * expr4 * momz_3)
  let expr68 := ((2 / 5 : Real) * expr4 * momz_5)
  let expr69 := (1 * (2 / 5 : Real) * momz_6)
  let expr70 := (expr4 * (2 / 5 : Real) * momz_7)
  let expr71 := ((2 / 5 : Real) * (2 / 5 : Real) * momz_8)
  let expr72 := (expr64 + expr65 + expr66 + expr67 + (expr4 * expr4 * momz_4) + expr68 + expr69 + expr70 + expr71)
  let expr73 := (1 * 1 * Bx_0)
  let expr74 := (expr4 * 1 * Bx_1)
  let expr75 := ((2 / 5 : Real) * 1 * Bx_2)
  let expr76 := (1 * expr4 * Bx_3)
  let expr77 := ((2 / 5 : Real) * expr4 * Bx_5)
  let expr78 := (1 * (2 / 5 : Real) * Bx_6)
  let expr79 := (expr4 * (2 / 5 : Real) * Bx_7)
  let expr80 := ((2 / 5 : Real) * (2 / 5 : Real) * Bx_8)
  let expr81 := (expr73 + expr74 + expr75 + expr76 + (expr4 * expr4 * Bx_4) + expr77 + expr78 + expr79 + expr80)
  let expr82 := (expr81 * expr81)
  let expr83 := (1 * 1 * By_0)
  let expr84 := (expr4 * 1 * By_1)
  let expr85 := ((2 / 5 : Real) * 1 * By_2)
  let expr86 := (1 * expr4 * By_3)
  let expr87 := ((2 / 5 : Real) * expr4 * By_5)
  let expr88 := (1 * (2 / 5 : Real) * By_6)
  let expr89 := (expr4 * (2 / 5 : Real) * By_7)
  let expr90 := ((2 / 5 : Real) * (2 / 5 : Real) * By_8)
  let expr91 := (expr83 + expr84 + expr85 + expr86 + (expr4 * expr4 * By_4) + expr87 + expr88 + expr89 + expr90)
  let expr92 := (expr91 * expr91)
  let expr93 := (1 * 1 * Bz_0)
  let expr94 := (expr4 * 1 * Bz_1)
  let expr95 := ((2 / 5 : Real) * 1 * Bz_2)
  let expr96 := (1 * expr4 * Bz_3)
  let expr97 := ((2 / 5 : Real) * expr4 * Bz_5)
  let expr98 := (1 * (2 / 5 : Real) * Bz_6)
  let expr99 := (expr4 * (2 / 5 : Real) * Bz_7)
  let expr100 := ((2 / 5 : Real) * (2 / 5 : Real) * Bz_8)
  let expr101 := (expr93 + expr94 + expr95 + expr96 + (expr4 * expr4 * Bz_4) + expr97 + expr98 + expr99 + expr100)
  let expr102 := ((1 / 2 : Real) * (expr82 + expr92 + (expr101 * expr101)))
  let expr103 := ((expr44 * (expr53 - (((1 / 2 : Real) * (expr43 + expr63 + ((expr72 * expr72) / expr42))) + expr102)))
    + expr102)
  let expr104 := ((expr43 + expr103) - expr82)
  let expr105 := (0 * 1 * rho_1)
  let expr106 := ((-1 / 2 : Real) * 1 * rho_2)
  let expr107 := (0 * (2 / 5 : Real) * rho_7)
  let expr108 := ((-1 / 2 : Real) * (2 / 5 : Real) * rho_8)
  let expr109 := (expr34 + expr105 + expr106 + expr37 + (0 * expr4 * rho_4) + ((-1 / 2 : Real) * expr4 * rho_5) + expr39
    + expr107 + expr108)
  let expr110 := ((expr18 * expr18) / expr109)
  let expr111 := (0 * 1 * energy_1)
  let expr112 := ((-1 / 2 : Real) * 1 * energy_2)
  let expr113 := (0 * (2 / 5 : Real) * energy_7)
  let expr114 := ((-1 / 2 : Real) * (2 / 5 : Real) * energy_8)
  let expr115 := (expr45 + expr111 + expr112 + expr48 + (0 * expr4 * energy_4) + ((-1 / 2 : Real) * expr4 * energy_5) +
    expr50 + expr113 + expr114)
  let expr116 := (0 * 1 * momy_1)
  let expr117 := ((-1 / 2 : Real) * 1 * momy_2)
  let expr118 := (0 * (2 / 5 : Real) * momy_7)
  let expr119 := ((-1 / 2 : Real) * (2 / 5 : Real) * momy_8)
  let expr120 := (expr54 + expr116 + expr117 + expr57 + (0 * expr4 * momy_4) + ((-1 / 2 : Real) * expr4 * momy_5) +
    expr59 + expr118 + expr119)
  let expr121 := ((expr120 * expr120) / expr109)
  let expr122 := (0 * 1 * momz_1)
  let expr123 := ((-1 / 2 : Real) * 1 * momz_2)
  let expr124 := (0 * (2 / 5 : Real) * momz_7)
  let expr125 := ((-1 / 2 : Real) * (2 / 5 : Real) * momz_8)
  let expr126 := (expr64 + expr122 + expr123 + expr67 + (0 * expr4 * momz_4) + ((-1 / 2 : Real) * expr4 * momz_5) +
    expr69 + expr124 + expr125)
  let expr127 := (0 * 1 * Bx_1)
  let expr128 := ((-1 / 2 : Real) * 1 * Bx_2)
  let expr129 := (0 * (2 / 5 : Real) * Bx_7)
  let expr130 := ((-1 / 2 : Real) * (2 / 5 : Real) * Bx_8)
  let expr131 := (expr73 + expr127 + expr128 + expr76 + (0 * expr4 * Bx_4) + ((-1 / 2 : Real) * expr4 * Bx_5) + expr78 +
    expr129 + expr130)
  let expr132 := (expr131 * expr131)
  let expr133 := (0 * 1 * By_1)
  let expr134 := ((-1 / 2 : Real) * 1 * By_2)
  let expr135 := (0 * (2 / 5 : Real) * By_7)
  let expr136 := ((-1 / 2 : Real) * (2 / 5 : Real) * By_8)
  let expr137 := (expr83 + expr133 + expr134 + expr86 + (0 * expr4 * By_4) + ((-1 / 2 : Real) * expr4 * By_5) + expr88 +
    expr135 + expr136)
  let expr138 := (expr137 * expr137)
  let expr139 := (0 * 1 * Bz_1)
  let expr140 := ((-1 / 2 : Real) * 1 * Bz_2)
  let expr141 := (0 * (2 / 5 : Real) * Bz_7)
  let expr142 := ((-1 / 2 : Real) * (2 / 5 : Real) * Bz_8)
  let expr143 := (expr93 + expr139 + expr140 + expr96 + (0 * expr4 * Bz_4) + ((-1 / 2 : Real) * expr4 * Bz_5) + expr98 +
    expr141 + expr142)
  let expr144 := ((1 / 2 : Real) * (expr132 + expr138 + (expr143 * expr143)))
  let expr145 := ((expr44 * (expr115 - (((1 / 2 : Real) * (expr110 + expr121 + ((expr126 * expr126) / expr109))) +
    expr144))) + expr144)
  let expr146 := ((expr110 + expr145) - expr132)
  let expr147 := (expr3 * 1 * rho_1)
  let expr148 := (expr3 * (2 / 5 : Real) * rho_7)
  let expr149 := (expr34 + expr147 + expr36 + expr37 + (expr3 * expr4 * rho_4) + expr38 + expr39 + expr148 + expr41)
  let expr150 := ((expr21 * expr21) / expr149)
  let expr151 := (expr3 * 1 * energy_1)
  let expr152 := (expr3 * (2 / 5 : Real) * energy_7)
  let expr153 := (expr45 + expr151 + expr47 + expr48 + (expr3 * expr4 * energy_4) + expr49 + expr50 + expr152 + expr52)
  let expr154 := (expr3 * 1 * momy_1)
  let expr155 := (expr3 * (2 / 5 : Real) * momy_7)
  let expr156 := (expr54 + expr154 + expr56 + expr57 + (expr3 * expr4 * momy_4) + expr58 + expr59 + expr155 + expr61)
  let expr157 := ((expr156 * expr156) / expr149)
  let expr158 := (expr3 * 1 * momz_1)
  let expr159 := (expr3 * (2 / 5 : Real) * momz_7)
  let expr160 := (expr64 + expr158 + expr66 + expr67 + (expr3 * expr4 * momz_4) + expr68 + expr69 + expr159 + expr71)
  let expr161 := (expr3 * 1 * Bx_1)
  let expr162 := (expr3 * (2 / 5 : Real) * Bx_7)
  let expr163 := (expr73 + expr161 + expr75 + expr76 + (expr3 * expr4 * Bx_4) + expr77 + expr78 + expr162 + expr80)
  let expr164 := (expr163 * expr163)
  let expr165 := (expr3 * 1 * By_1)
  let expr166 := (expr3 * (2 / 5 : Real) * By_7)
  let expr167 := (expr83 + expr165 + expr85 + expr86 + (expr3 * expr4 * By_4) + expr87 + expr88 + expr166 + expr90)
  let expr168 := (expr167 * expr167)
  let expr169 := (expr3 * 1 * Bz_1)
  let expr170 := (expr3 * (2 / 5 : Real) * Bz_7)
  let expr171 := (expr93 + expr169 + expr95 + expr96 + (expr3 * expr4 * Bz_4) + expr97 + expr98 + expr170 + expr100)
  let expr172 := ((1 / 2 : Real) * (expr164 + expr168 + (expr171 * expr171)))
  let expr173 := ((expr44 * (expr153 - (((1 / 2 : Real) * (expr150 + expr157 + ((expr160 * expr160) / expr149))) +
    expr172))) + expr172)
  let expr174 := ((expr150 + expr173) - expr164)
  let expr175 := (1 * 0 * rho_3)
  let expr176 := ((2 / 5 : Real) * 0 * rho_5)
  let expr177 := (1 * (-1 / 2 : Real) * rho_6)
  let expr178 := ((2 / 5 : Real) * (-1 / 2 : Real) * rho_8)
  let expr179 := (expr34 + expr35 + expr36 + expr175 + (expr4 * 0 * rho_4) + expr176 + expr177 + (expr4 * (-1 / 2 :
    Real) * rho_7) + expr178)
  let expr180 := ((expr26 * expr26) / expr179)
  let expr181 := (1 * 0 * energy_3)
  let expr182 := ((2 / 5 : Real) * 0 * energy_5)
  let expr183 := (1 * (-1 / 2 : Real) * energy_6)
  let expr184 := ((2 / 5 : Real) * (-1 / 2 : Real) * energy_8)
  let expr185 := (expr45 + expr46 + expr47 + expr181 + (expr4 * 0 * energy_4) + expr182 + expr183 + (expr4 * (-1 / 2 :
    Real) * energy_7) + expr184)
  let expr186 := (1 * 0 * momy_3)
  let expr187 := ((2 / 5 : Real) * 0 * momy_5)
  let expr188 := (1 * (-1 / 2 : Real) * momy_6)
  let expr189 := ((2 / 5 : Real) * (-1 / 2 : Real) * momy_8)
  let expr190 := (expr54 + expr55 + expr56 + expr186 + (expr4 * 0 * momy_4) + expr187 + expr188 + (expr4 * (-1 / 2 :
    Real) * momy_7) + expr189)
  let expr191 := ((expr190 * expr190) / expr179)
  let expr192 := (1 * 0 * momz_3)
  let expr193 := ((2 / 5 : Real) * 0 * momz_5)
  let expr194 := (1 * (-1 / 2 : Real) * momz_6)
  let expr195 := ((2 / 5 : Real) * (-1 / 2 : Real) * momz_8)
  let expr196 := (expr64 + expr65 + expr66 + expr192 + (expr4 * 0 * momz_4) + expr193 + expr194 + (expr4 * (-1 / 2 :
    Real) * momz_7) + expr195)
  let expr197 := (1 * 0 * Bx_3)
  let expr198 := ((2 / 5 : Real) * 0 * Bx_5)
  let expr199 := (1 * (-1 / 2 : Real) * Bx_6)
  let expr200 := ((2 / 5 : Real) * (-1 / 2 : Real) * Bx_8)
  let expr201 := (expr73 + expr74 + expr75 + expr197 + (expr4 * 0 * Bx_4) + expr198 + expr199 + (expr4 * (-1 / 2 : Real)
    * Bx_7) + expr200)
  let expr202 := (expr201 * expr201)
  let expr203 := (1 * 0 * By_3)
  let expr204 := ((2 / 5 : Real) * 0 * By_5)
  let expr205 := (1 * (-1 / 2 : Real) * By_6)
  let expr206 := ((2 / 5 : Real) * (-1 / 2 : Real) * By_8)
  let expr207 := (expr83 + expr84 + expr85 + expr203 + (expr4 * 0 * By_4) + expr204 + expr205 + (expr4 * (-1 / 2 : Real)
    * By_7) + expr206)
  let expr208 := (expr207 * expr207)
  let expr209 := (1 * 0 * Bz_3)
  let expr210 := ((2 / 5 : Real) * 0 * Bz_5)
  let expr211 := (1 * (-1 / 2 : Real) * Bz_6)
  let expr212 := ((2 / 5 : Real) * (-1 / 2 : Real) * Bz_8)
  let expr213 := (expr93 + expr94 + expr95 + expr209 + (expr4 * 0 * Bz_4) + expr210 + expr211 + (expr4 * (-1 / 2 : Real)
    * Bz_7) + expr212)
  let expr214 := ((1 / 2 : Real) * (expr202 + expr208 + (expr213 * expr213)))
  let expr215 := ((expr44 * (expr185 - (((1 / 2 : Real) * (expr180 + expr191 + ((expr196 * expr196) / expr179))) +
    expr214))) + expr214)
  let expr216 := ((expr180 + expr215) - expr202)
  let expr217 := (expr34 + expr105 + expr106 + expr175 + (0 * 0 * rho_4) + ((-1 / 2 : Real) * 0 * rho_5) + expr177 + (0
    * (-1 / 2 : Real) * rho_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * rho_8))
  let expr218 := ((expr27 * expr27) / expr217)
  let expr219 := (expr45 + expr111 + expr112 + expr181 + (0 * 0 * energy_4) + ((-1 / 2 : Real) * 0 * energy_5) + expr183
    + (0 * (-1 / 2 : Real) * energy_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * energy_8))
  let expr220 := (expr54 + expr116 + expr117 + expr186 + (0 * 0 * momy_4) + ((-1 / 2 : Real) * 0 * momy_5) + expr188 +
    (0 * (-1 / 2 : Real) * momy_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * momy_8))
  let expr221 := ((expr220 * expr220) / expr217)
  let expr222 := (expr64 + expr122 + expr123 + expr192 + (0 * 0 * momz_4) + ((-1 / 2 : Real) * 0 * momz_5) + expr194 +
    (0 * (-1 / 2 : Real) * momz_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * momz_8))
  let expr223 := (expr73 + expr127 + expr128 + expr197 + (0 * 0 * Bx_4) + ((-1 / 2 : Real) * 0 * Bx_5) + expr199 + (0 *
    (-1 / 2 : Real) * Bx_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * Bx_8))
  let expr224 := (expr223 * expr223)
  let expr225 := (expr83 + expr133 + expr134 + expr203 + (0 * 0 * By_4) + ((-1 / 2 : Real) * 0 * By_5) + expr205 + (0 *
    (-1 / 2 : Real) * By_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * By_8))
  let expr226 := (expr225 * expr225)
  let expr227 := (expr93 + expr139 + expr140 + expr209 + (0 * 0 * Bz_4) + ((-1 / 2 : Real) * 0 * Bz_5) + expr211 + (0 *
    (-1 / 2 : Real) * Bz_7) + ((-1 / 2 : Real) * (-1 / 2 : Real) * Bz_8))
  let expr228 := ((1 / 2 : Real) * (expr224 + expr226 + (expr227 * expr227)))
  let expr229 := ((expr44 * (expr219 - (((1 / 2 : Real) * (expr218 + expr221 + ((expr222 * expr222) / expr217))) +
    expr228))) + expr228)
  let expr230 := ((expr218 + expr229) - expr224)
  let expr231 := (expr34 + expr147 + expr36 + expr175 + (expr3 * 0 * rho_4) + expr176 + expr177 + (expr3 * (-1 / 2 :
    Real) * rho_7) + expr178)
  let expr232 := ((expr28 * expr28) / expr231)
  let expr233 := (expr45 + expr151 + expr47 + expr181 + (expr3 * 0 * energy_4) + expr182 + expr183 + (expr3 * (-1 / 2 :
    Real) * energy_7) + expr184)
  let expr234 := (expr54 + expr154 + expr56 + expr186 + (expr3 * 0 * momy_4) + expr187 + expr188 + (expr3 * (-1 / 2 :
    Real) * momy_7) + expr189)
  let expr235 := ((expr234 * expr234) / expr231)
  let expr236 := (expr64 + expr158 + expr66 + expr192 + (expr3 * 0 * momz_4) + expr193 + expr194 + (expr3 * (-1 / 2 :
    Real) * momz_7) + expr195)
  let expr237 := (expr73 + expr161 + expr75 + expr197 + (expr3 * 0 * Bx_4) + expr198 + expr199 + (expr3 * (-1 / 2 :
    Real) * Bx_7) + expr200)
  let expr238 := (expr237 * expr237)
  let expr239 := (expr83 + expr165 + expr85 + expr203 + (expr3 * 0 * By_4) + expr204 + expr205 + (expr3 * (-1 / 2 :
    Real) * By_7) + expr206)
  let expr240 := (expr239 * expr239)
  let expr241 := (expr93 + expr169 + expr95 + expr209 + (expr3 * 0 * Bz_4) + expr210 + expr211 + (expr3 * (-1 / 2 :
    Real) * Bz_7) + expr212)
  let expr242 := ((1 / 2 : Real) * (expr238 + expr240 + (expr241 * expr241)))
  let expr243 := ((expr44 * (expr233 - (((1 / 2 : Real) * (expr232 + expr235 + ((expr236 * expr236) / expr231))) +
    expr242))) + expr242)
  let expr244 := ((expr232 + expr243) - expr238)
  let expr245 := (1 * expr3 * rho_3)
  let expr246 := ((2 / 5 : Real) * expr3 * rho_5)
  let expr247 := (expr34 + expr35 + expr36 + expr245 + (expr4 * expr3 * rho_4) + expr246 + expr39 + expr40 + expr41)
  let expr248 := ((expr31 * expr31) / expr247)
  let expr249 := (1 * expr3 * energy_3)
  let expr250 := ((2 / 5 : Real) * expr3 * energy_5)
  let expr251 := (expr45 + expr46 + expr47 + expr249 + (expr4 * expr3 * energy_4) + expr250 + expr50 + expr51 + expr52)
  let expr252 := (1 * expr3 * momy_3)
  let expr253 := ((2 / 5 : Real) * expr3 * momy_5)
  let expr254 := (expr54 + expr55 + expr56 + expr252 + (expr4 * expr3 * momy_4) + expr253 + expr59 + expr60 + expr61)
  let expr255 := ((expr254 * expr254) / expr247)
  let expr256 := (1 * expr3 * momz_3)
  let expr257 := ((2 / 5 : Real) * expr3 * momz_5)
  let expr258 := (expr64 + expr65 + expr66 + expr256 + (expr4 * expr3 * momz_4) + expr257 + expr69 + expr70 + expr71)
  let expr259 := (1 * expr3 * Bx_3)
  let expr260 := ((2 / 5 : Real) * expr3 * Bx_5)
  let expr261 := (expr73 + expr74 + expr75 + expr259 + (expr4 * expr3 * Bx_4) + expr260 + expr78 + expr79 + expr80)
  let expr262 := (expr261 * expr261)
  let expr263 := (1 * expr3 * By_3)
  let expr264 := ((2 / 5 : Real) * expr3 * By_5)
  let expr265 := (expr83 + expr84 + expr85 + expr263 + (expr4 * expr3 * By_4) + expr264 + expr88 + expr89 + expr90)
  let expr266 := (expr265 * expr265)
  let expr267 := (1 * expr3 * Bz_3)
  let expr268 := ((2 / 5 : Real) * expr3 * Bz_5)
  let expr269 := (expr93 + expr94 + expr95 + expr267 + (expr4 * expr3 * Bz_4) + expr268 + expr98 + expr99 + expr100)
  let expr270 := ((1 / 2 : Real) * (expr262 + expr266 + (expr269 * expr269)))
  let expr271 := ((expr44 * (expr251 - (((1 / 2 : Real) * (expr248 + expr255 + ((expr258 * expr258) / expr247))) +
    expr270))) + expr270)
  let expr272 := ((expr248 + expr271) - expr262)
  let expr273 := (expr34 + expr105 + expr106 + expr245 + (0 * expr3 * rho_4) + ((-1 / 2 : Real) * expr3 * rho_5) +
    expr39 + expr107 + expr108)
  let expr274 := ((expr32 * expr32) / expr273)
  let expr275 := (expr45 + expr111 + expr112 + expr249 + (0 * expr3 * energy_4) + ((-1 / 2 : Real) * expr3 * energy_5) +
    expr50 + expr113 + expr114)
  let expr276 := (expr54 + expr116 + expr117 + expr252 + (0 * expr3 * momy_4) + ((-1 / 2 : Real) * expr3 * momy_5) +
    expr59 + expr118 + expr119)
  let expr277 := ((expr276 * expr276) / expr273)
  let expr278 := (expr64 + expr122 + expr123 + expr256 + (0 * expr3 * momz_4) + ((-1 / 2 : Real) * expr3 * momz_5) +
    expr69 + expr124 + expr125)
  let expr279 := (expr73 + expr127 + expr128 + expr259 + (0 * expr3 * Bx_4) + ((-1 / 2 : Real) * expr3 * Bx_5) + expr78
    + expr129 + expr130)
  let expr280 := (expr279 * expr279)
  let expr281 := (expr83 + expr133 + expr134 + expr263 + (0 * expr3 * By_4) + ((-1 / 2 : Real) * expr3 * By_5) + expr88
    + expr135 + expr136)
  let expr282 := (expr281 * expr281)
  let expr283 := (expr93 + expr139 + expr140 + expr267 + (0 * expr3 * Bz_4) + ((-1 / 2 : Real) * expr3 * Bz_5) + expr98
    + expr141 + expr142)
  let expr284 := ((1 / 2 : Real) * (expr280 + expr282 + (expr283 * expr283)))
  let expr285 := ((expr44 * (expr275 - (((1 / 2 : Real) * (expr274 + expr277 + ((expr278 * expr278) / expr273))) +
    expr284))) + expr284)
  let expr286 := ((expr274 + expr285) - expr280)
  let expr287 := (expr34 + expr147 + expr36 + expr245 + (expr3 * expr3 * rho_4) + expr246 + expr39 + expr148 + expr41)
  let expr288 := ((expr33 * expr33) / expr287)
  let expr289 := (expr45 + expr151 + expr47 + expr249 + (expr3 * expr3 * energy_4) + expr250 + expr50 + expr152 +
    expr52)
  let expr290 := (expr54 + expr154 + expr56 + expr252 + (expr3 * expr3 * momy_4) + expr253 + expr59 + expr155 + expr61)
  let expr291 := ((expr290 * expr290) / expr287)
  let expr292 := (expr64 + expr158 + expr66 + expr256 + (expr3 * expr3 * momz_4) + expr257 + expr69 + expr159 + expr71)
  let expr293 := (expr73 + expr161 + expr75 + expr259 + (expr3 * expr3 * Bx_4) + expr260 + expr78 + expr162 + expr80)
  let expr294 := (expr293 * expr293)
  let expr295 := (expr83 + expr165 + expr85 + expr263 + (expr3 * expr3 * By_4) + expr264 + expr88 + expr166 + expr90)
  let expr296 := (expr295 * expr295)
  let expr297 := (expr93 + expr169 + expr95 + expr267 + (expr3 * expr3 * Bz_4) + expr268 + expr98 + expr170 + expr100)
  let expr298 := ((1 / 2 : Real) * (expr294 + expr296 + (expr297 * expr297)))
  let expr299 := ((expr44 * (expr289 - (((1 / 2 : Real) * (expr288 + expr291 + ((expr292 * expr292) / expr287))) +
    expr298))) + expr298)
  let expr300 := ((expr288 + expr299) - expr294)
  let expr301 := (((expr12 * expr62) / expr42) - (expr81 * expr91))
  let expr302 := (((expr18 * expr120) / expr109) - (expr131 * expr137))
  let expr303 := (((expr21 * expr156) / expr149) - (expr163 * expr167))
  let expr304 := (((expr26 * expr190) / expr179) - (expr201 * expr207))
  let expr305 := (((expr27 * expr220) / expr217) - (expr223 * expr225))
  let expr306 := (((expr28 * expr234) / expr231) - (expr237 * expr239))
  let expr307 := (((expr31 * expr254) / expr247) - (expr261 * expr265))
  let expr308 := (((expr32 * expr276) / expr273) - (expr279 * expr281))
  let expr309 := (((expr33 * expr290) / expr287) - (expr293 * expr295))
  let expr310 := (((expr12 * expr72) / expr42) - (expr81 * expr101))
  let expr311 := (((expr18 * expr126) / expr109) - (expr131 * expr143))
  let expr312 := (((expr21 * expr160) / expr149) - (expr163 * expr171))
  let expr313 := (((expr26 * expr196) / expr179) - (expr201 * expr213))
  let expr314 := (((expr27 * expr222) / expr217) - (expr223 * expr227))
  let expr315 := (((expr28 * expr236) / expr231) - (expr237 * expr241))
  let expr316 := (((expr31 * expr258) / expr247) - (expr261 * expr269))
  let expr317 := (((expr32 * expr278) / expr273) - (expr279 * expr283))
  let expr318 := (((expr33 * expr292) / expr287) - (expr293 * expr297))
  let expr319 := (expr1 * expr1 * 1 * 1 * 0)
  let expr320 := (expr13 * expr1 * 1 * 1 * 0)
  let expr321 := (expr1 * expr13 * 1 * 1 * 0)
  let expr322 := (expr319 + expr320 + expr319 + expr321 + (expr13 * expr13 * 1 * 1 * 0) + expr321 + expr319 + expr320 +
    expr319)
  let expr323 := (expr12 / expr42)
  let expr324 := (expr91 * expr323)
  let expr325 := (expr62 / expr42)
  let expr326 := (expr81 * expr325)
  let expr327 := (expr324 - expr326)
  let expr328 := (expr18 / expr109)
  let expr329 := (expr137 * expr328)
  let expr330 := (expr120 / expr109)
  let expr331 := (expr131 * expr330)
  let expr332 := (expr329 - expr331)
  let expr333 := (expr21 / expr149)
  let expr334 := (expr167 * expr333)
  let expr335 := (expr156 / expr149)
  let expr336 := (expr163 * expr335)
  let expr337 := (expr334 - expr336)
  let expr338 := (expr26 / expr179)
  let expr339 := (expr207 * expr338)
  let expr340 := (expr190 / expr179)
  let expr341 := (expr201 * expr340)
  let expr342 := (expr339 - expr341)
  let expr343 := (expr27 / expr217)
  let expr344 := (expr225 * expr343)
  let expr345 := (expr220 / expr217)
  let expr346 := (expr223 * expr345)
  let expr347 := (expr344 - expr346)
  let expr348 := (expr28 / expr231)
  let expr349 := (expr239 * expr348)
  let expr350 := (expr234 / expr231)
  let expr351 := (expr237 * expr350)
  let expr352 := (expr349 - expr351)
  let expr353 := (expr31 / expr247)
  let expr354 := (expr265 * expr353)
  let expr355 := (expr254 / expr247)
  let expr356 := (expr261 * expr355)
  let expr357 := (expr354 - expr356)
  let expr358 := (expr32 / expr273)
  let expr359 := (expr281 * expr358)
  let expr360 := (expr276 / expr273)
  let expr361 := (expr279 * expr360)
  let expr362 := (expr359 - expr361)
  let expr363 := (expr33 / expr287)
  let expr364 := (expr295 * expr363)
  let expr365 := (expr290 / expr287)
  let expr366 := (expr293 * expr365)
  let expr367 := (expr364 - expr366)
  let expr368 := (expr72 / expr42)
  let expr369 := ((expr101 * expr323) - (expr81 * expr368))
  let expr370 := (expr126 / expr109)
  let expr371 := ((expr143 * expr328) - (expr131 * expr370))
  let expr372 := (expr160 / expr149)
  let expr373 := ((expr171 * expr333) - (expr163 * expr372))
  let expr374 := (expr196 / expr179)
  let expr375 := ((expr213 * expr338) - (expr201 * expr374))
  let expr376 := (expr222 / expr217)
  let expr377 := ((expr227 * expr343) - (expr223 * expr376))
  let expr378 := (expr236 / expr231)
  let expr379 := ((expr241 * expr348) - (expr237 * expr378))
  let expr380 := (expr258 / expr247)
  let expr381 := ((expr269 * expr353) - (expr261 * expr380))
  let expr382 := (expr278 / expr273)
  let expr383 := ((expr283 * expr358) - (expr279 * expr382))
  let expr384 := (expr292 / expr287)
  let expr385 := ((expr297 * expr363) - (expr293 * expr384))
  let expr386 := (expr53 + expr103)
  let expr387 := ((expr81 * expr323) + (expr91 * expr325) + (expr101 * expr368))
  let expr388 := ((expr386 * expr323) - (expr81 * expr387))
  let expr389 := (expr115 + expr145)
  let expr390 := ((expr131 * expr328) + (expr137 * expr330) + (expr143 * expr370))
  let expr391 := ((expr389 * expr328) - (expr131 * expr390))
  let expr392 := (expr153 + expr173)
  let expr393 := ((expr163 * expr333) + (expr167 * expr335) + (expr171 * expr372))
  let expr394 := ((expr392 * expr333) - (expr163 * expr393))
  let expr395 := (expr185 + expr215)
  let expr396 := ((expr201 * expr338) + (expr207 * expr340) + (expr213 * expr374))
  let expr397 := ((expr395 * expr338) - (expr201 * expr396))
  let expr398 := (expr219 + expr229)
  let expr399 := ((expr223 * expr343) + (expr225 * expr345) + (expr227 * expr376))
  let expr400 := ((expr398 * expr343) - (expr223 * expr399))
  let expr401 := (expr233 + expr243)
  let expr402 := ((expr237 * expr348) + (expr239 * expr350) + (expr241 * expr378))
  let expr403 := ((expr401 * expr348) - (expr237 * expr402))
  let expr404 := (expr251 + expr271)
  let expr405 := ((expr261 * expr353) + (expr265 * expr355) + (expr269 * expr380))
  let expr406 := ((expr404 * expr353) - (expr261 * expr405))
  let expr407 := (expr275 + expr285)
  let expr408 := ((expr279 * expr358) + (expr281 * expr360) + (expr283 * expr382))
  let expr409 := ((expr407 * expr358) - (expr279 * expr408))
  let expr410 := (expr289 + expr299)
  let expr411 := ((expr293 * expr363) + (expr295 * expr365) + (expr297 * expr384))
  let expr412 := ((expr410 * expr363) - (expr293 * expr411))
  let expr413 := (-3 * expr3)
  let expr414 := (3 * expr3)
  let expr415 := (expr1 * expr1 * expr413 * 1 * 0)
  let expr416 := (expr13 * expr1 * 0 * 1 * 0)
  let expr417 := (expr1 * expr1 * expr414 * 1 * 0)
  let expr418 := (expr13 * expr13 * 0 * 1 * 0)
  let expr419 := (expr1 * expr1 * 1 * expr4 * 0)
  let expr420 := (expr1 * expr13 * 1 * 0 * 0)
  let expr421 := (expr13 * expr13 * 1 * 0 * 0)
  let expr422 := (expr1 * expr1 * 1 * expr3 * 0)
  let expr423 := (expr13 * expr13 * 0 * 0 * 0)
  let expr424 := (expr1 * expr1 * 1 * (2 / 5 : Real) * 0)
  let expr425 := (expr13 * expr1 * 1 * (2 / 5 : Real) * 0)
  let expr426 := (expr1 * expr13 * 1 * (-1 / 2 : Real) * 0)
  let expr427 := (expr1 * expr1 * expr413 * (2 / 5 : Real) * 0)
  let expr428 := (expr13 * expr1 * 0 * (2 / 5 : Real) * 0)
  let expr429 := (expr1 * expr1 * expr414 * (2 / 5 : Real) * 0)
  let expr430 := (((expr62 * expr12) / expr42) - (expr91 * expr81))
  let expr431 := (((expr120 * expr18) / expr109) - (expr137 * expr131))
  let expr432 := (((expr156 * expr21) / expr149) - (expr167 * expr163))
  let expr433 := (((expr190 * expr26) / expr179) - (expr207 * expr201))
  let expr434 := (((expr220 * expr27) / expr217) - (expr225 * expr223))
  let expr435 := (((expr234 * expr28) / expr231) - (expr239 * expr237))
  let expr436 := (((expr254 * expr31) / expr247) - (expr265 * expr261))
  let expr437 := (((expr276 * expr32) / expr273) - (expr281 * expr279))
  let expr438 := (((expr290 * expr33) / expr287) - (expr295 * expr293))
  let expr439 := ((expr63 + expr103) - expr92)
  let expr440 := ((expr121 + expr145) - expr138)
  let expr441 := ((expr157 + expr173) - expr168)
  let expr442 := ((expr191 + expr215) - expr208)
  let expr443 := ((expr221 + expr229) - expr226)
  let expr444 := ((expr235 + expr243) - expr240)
  let expr445 := ((expr255 + expr271) - expr266)
  let expr446 := ((expr277 + expr285) - expr282)
  let expr447 := ((expr291 + expr299) - expr296)
  let expr448 := (((expr62 * expr72) / expr42) - (expr91 * expr101))
  let expr449 := (((expr120 * expr126) / expr109) - (expr137 * expr143))
  let expr450 := (((expr156 * expr160) / expr149) - (expr167 * expr171))
  let expr451 := (((expr190 * expr196) / expr179) - (expr207 * expr213))
  let expr452 := (((expr220 * expr222) / expr217) - (expr225 * expr227))
  let expr453 := (((expr234 * expr236) / expr231) - (expr239 * expr241))
  let expr454 := (((expr254 * expr258) / expr247) - (expr265 * expr269))
  let expr455 := (((expr276 * expr278) / expr273) - (expr281 * expr283))
  let expr456 := (((expr290 * expr292) / expr287) - (expr295 * expr297))
  let expr457 := (expr326 - expr324)
  let expr458 := (expr331 - expr329)
  let expr459 := (expr336 - expr334)
  let expr460 := (expr341 - expr339)
  let expr461 := (expr346 - expr344)
  let expr462 := (expr351 - expr349)
  let expr463 := (expr356 - expr354)
  let expr464 := (expr361 - expr359)
  let expr465 := (expr366 - expr364)
  let expr466 := ((expr101 * expr325) - (expr91 * expr368))
  let expr467 := ((expr143 * expr330) - (expr137 * expr370))
  let expr468 := ((expr171 * expr335) - (expr167 * expr372))
  let expr469 := ((expr213 * expr340) - (expr207 * expr374))
  let expr470 := ((expr227 * expr345) - (expr225 * expr376))
  let expr471 := ((expr241 * expr350) - (expr239 * expr378))
  let expr472 := ((expr269 * expr355) - (expr265 * expr380))
  let expr473 := ((expr283 * expr360) - (expr281 * expr382))
  let expr474 := ((expr297 * expr365) - (expr295 * expr384))
  let expr475 := ((expr386 * expr325) - (expr91 * expr387))
  let expr476 := ((expr389 * expr330) - (expr137 * expr390))
  let expr477 := ((expr392 * expr335) - (expr167 * expr393))
  let expr478 := ((expr395 * expr340) - (expr207 * expr396))
  let expr479 := ((expr398 * expr345) - (expr225 * expr399))
  let expr480 := ((expr401 * expr350) - (expr239 * expr402))
  let expr481 := ((expr404 * expr355) - (expr265 * expr405))
  let expr482 := ((expr407 * expr360) - (expr281 * expr408))
  let expr483 := ((expr410 * expr365) - (expr295 * expr411))
  let expr484 := (expr1 * expr1 * expr4 * 1 * 0)
  let expr485 := (expr1 * expr1 * expr3 * 1 * 0)
  let expr486 := (expr1 * expr1 * (2 / 5 : Real) * 1 * 0)
  let expr487 := (expr13 * expr1 * (-1 / 2 : Real) * 1 * 0)
  let expr488 := (expr1 * expr13 * (2 / 5 : Real) * 1 * 0)
  let expr489 := (expr1 * expr1 * 1 * expr413 * 0)
  let expr490 := (expr1 * expr1 * 1 * expr414 * 0)
  let expr491 := (expr1 * expr1 * (2 / 5 : Real) * expr413 * 0)
  let expr492 := (expr1 * expr13 * (2 / 5 : Real) * 0 * 0)
  let expr493 := (expr1 * expr1 * (2 / 5 : Real) * expr414 * 0)
  {
    dg_volume_integral_rho_0 := 0
    dg_volume_integral_rho_1 := 0
    dg_volume_integral_rho_2 := 0
    dg_volume_integral_rho_3 := ((expr1 * expr1 * 1 * 1 * expr62) + (expr13 * expr1 * 1 * 1 * expr120) + (expr1 * expr1
      * 1 * 1 * expr156) + (expr1 * expr13 * 1 * 1 * expr190) + (expr13 * expr13 * 1 * 1 * expr220) + (expr1 * expr13 *
      1 * 1 * expr234) + (expr1 * expr1 * 1 * 1 * expr254) + (expr13 * expr1 * 1 * 1 * expr276) + (expr1 * expr1 * 1 * 1
      * expr290))
    dg_volume_integral_rho_4 := ((expr1 * expr1 * expr4 * 1 * expr62) + (expr13 * expr1 * 0 * 1 * expr120) + (expr1 *
      expr1 * expr3 * 1 * expr156) + (expr1 * expr13 * expr4 * 1 * expr190) + (expr13 * expr13 * 0 * 1 * expr220) +
      (expr1 * expr13 * expr3 * 1 * expr234) + (expr1 * expr1 * expr4 * 1 * expr254) + (expr13 * expr1 * 0 * 1 *
      expr276) + (expr1 * expr1 * expr3 * 1 * expr290))
    dg_volume_integral_rho_5 := ((expr1 * expr1 * (2 / 5 : Real) * 1 * expr62) + (expr13 * expr1 * (-1 / 2 : Real) * 1 *
      expr120) + (expr1 * expr1 * (2 / 5 : Real) * 1 * expr156) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr190) +
      (expr13 * expr13 * (-1 / 2 : Real) * 1 * expr220) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr234) + (expr1 *
      expr1 * (2 / 5 : Real) * 1 * expr254) + (expr13 * expr1 * (-1 / 2 : Real) * 1 * expr276) + (expr1 * expr1 * (2 / 5
      : Real) * 1 * expr290))
    dg_volume_integral_rho_6 := ((expr1 * expr1 * 1 * expr413 * expr62) + (expr13 * expr1 * 1 * expr413 * expr120) +
      (expr1 * expr1 * 1 * expr413 * expr156) + (expr1 * expr13 * 1 * 0 * expr190) + (expr13 * expr13 * 1 * 0 * expr220)
      + (expr1 * expr13 * 1 * 0 * expr234) + (expr1 * expr1 * 1 * expr414 * expr254) + (expr13 * expr1 * 1 * expr414 *
      expr276) + (expr1 * expr1 * 1 * expr414 * expr290))
    dg_volume_integral_rho_7 := ((expr1 * expr1 * expr4 * expr413 * expr62) + (expr13 * expr1 * 0 * expr413 * expr120) +
      (expr1 * expr1 * expr3 * expr413 * expr156) + (expr1 * expr13 * expr4 * 0 * expr190) + (expr13 * expr13 * 0 * 0 *
      expr220) + (expr1 * expr13 * expr3 * 0 * expr234) + (expr1 * expr1 * expr4 * expr414 * expr254) + (expr13 * expr1
      * 0 * expr414 * expr276) + (expr1 * expr1 * expr3 * expr414 * expr290))
    dg_volume_integral_rho_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr413 * expr62) + (expr13 * expr1 * (-1 / 2 : Real)
      * expr413 * expr120) + (expr1 * expr1 * (2 / 5 : Real) * expr413 * expr156) + (expr1 * expr13 * (2 / 5 : Real) * 0
      * expr190) + (expr13 * expr13 * (-1 / 2 : Real) * 0 * expr220) + (expr1 * expr13 * (2 / 5 : Real) * 0 * expr234) +
      (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr254) + (expr13 * expr1 * (-1 / 2 : Real) * expr414 * expr276) +
      (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr290))
    dg_volume_integral_momx_0 := 0
    dg_volume_integral_momx_1 := 0
    dg_volume_integral_momx_2 := 0
    dg_volume_integral_momx_3 := ((expr1 * expr1 * 1 * 1 * expr430) + (expr13 * expr1 * 1 * 1 * expr431) + (expr1 *
      expr1 * 1 * 1 * expr432) + (expr1 * expr13 * 1 * 1 * expr433) + (expr13 * expr13 * 1 * 1 * expr434) + (expr1 *
      expr13 * 1 * 1 * expr435) + (expr1 * expr1 * 1 * 1 * expr436) + (expr13 * expr1 * 1 * 1 * expr437) + (expr1 *
      expr1 * 1 * 1 * expr438))
    dg_volume_integral_momx_4 := ((expr1 * expr1 * expr4 * 1 * expr430) + (expr13 * expr1 * 0 * 1 * expr431) + (expr1 *
      expr1 * expr3 * 1 * expr432) + (expr1 * expr13 * expr4 * 1 * expr433) + (expr13 * expr13 * 0 * 1 * expr434) +
      (expr1 * expr13 * expr3 * 1 * expr435) + (expr1 * expr1 * expr4 * 1 * expr436) + (expr13 * expr1 * 0 * 1 *
      expr437) + (expr1 * expr1 * expr3 * 1 * expr438))
    dg_volume_integral_momx_5 := ((expr1 * expr1 * (2 / 5 : Real) * 1 * expr430) + (expr13 * expr1 * (-1 / 2 : Real) * 1
      * expr431) + (expr1 * expr1 * (2 / 5 : Real) * 1 * expr432) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr433) +
      (expr13 * expr13 * (-1 / 2 : Real) * 1 * expr434) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr435) + (expr1 *
      expr1 * (2 / 5 : Real) * 1 * expr436) + (expr13 * expr1 * (-1 / 2 : Real) * 1 * expr437) + (expr1 * expr1 * (2 / 5
      : Real) * 1 * expr438))
    dg_volume_integral_momx_6 := ((expr1 * expr1 * 1 * expr413 * expr430) + (expr13 * expr1 * 1 * expr413 * expr431) +
      (expr1 * expr1 * 1 * expr413 * expr432) + (expr1 * expr13 * 1 * 0 * expr433) + (expr13 * expr13 * 1 * 0 * expr434)
      + (expr1 * expr13 * 1 * 0 * expr435) + (expr1 * expr1 * 1 * expr414 * expr436) + (expr13 * expr1 * 1 * expr414 *
      expr437) + (expr1 * expr1 * 1 * expr414 * expr438))
    dg_volume_integral_momx_7 := ((expr1 * expr1 * expr4 * expr413 * expr430) + (expr13 * expr1 * 0 * expr413 * expr431)
      + (expr1 * expr1 * expr3 * expr413 * expr432) + (expr1 * expr13 * expr4 * 0 * expr433) + (expr13 * expr13 * 0 * 0
      * expr434) + (expr1 * expr13 * expr3 * 0 * expr435) + (expr1 * expr1 * expr4 * expr414 * expr436) + (expr13 *
      expr1 * 0 * expr414 * expr437) + (expr1 * expr1 * expr3 * expr414 * expr438))
    dg_volume_integral_momx_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr413 * expr430) + (expr13 * expr1 * (-1 / 2 :
      Real) * expr413 * expr431) + (expr1 * expr1 * (2 / 5 : Real) * expr413 * expr432) + (expr1 * expr13 * (2 / 5 :
      Real) * 0 * expr433) + (expr13 * expr13 * (-1 / 2 : Real) * 0 * expr434) + (expr1 * expr13 * (2 / 5 : Real) * 0 *
      expr435) + (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr436) + (expr13 * expr1 * (-1 / 2 : Real) * expr414 *
      expr437) + (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr438))
    dg_volume_integral_momy_0 := 0
    dg_volume_integral_momy_1 := 0
    dg_volume_integral_momy_2 := 0
    dg_volume_integral_momy_3 := ((expr1 * expr1 * 1 * 1 * expr439) + (expr13 * expr1 * 1 * 1 * expr440) + (expr1 *
      expr1 * 1 * 1 * expr441) + (expr1 * expr13 * 1 * 1 * expr442) + (expr13 * expr13 * 1 * 1 * expr443) + (expr1 *
      expr13 * 1 * 1 * expr444) + (expr1 * expr1 * 1 * 1 * expr445) + (expr13 * expr1 * 1 * 1 * expr446) + (expr1 *
      expr1 * 1 * 1 * expr447))
    dg_volume_integral_momy_4 := ((expr1 * expr1 * expr4 * 1 * expr439) + (expr13 * expr1 * 0 * 1 * expr440) + (expr1 *
      expr1 * expr3 * 1 * expr441) + (expr1 * expr13 * expr4 * 1 * expr442) + (expr13 * expr13 * 0 * 1 * expr443) +
      (expr1 * expr13 * expr3 * 1 * expr444) + (expr1 * expr1 * expr4 * 1 * expr445) + (expr13 * expr1 * 0 * 1 *
      expr446) + (expr1 * expr1 * expr3 * 1 * expr447))
    dg_volume_integral_momy_5 := ((expr1 * expr1 * (2 / 5 : Real) * 1 * expr439) + (expr13 * expr1 * (-1 / 2 : Real) * 1
      * expr440) + (expr1 * expr1 * (2 / 5 : Real) * 1 * expr441) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr442) +
      (expr13 * expr13 * (-1 / 2 : Real) * 1 * expr443) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr444) + (expr1 *
      expr1 * (2 / 5 : Real) * 1 * expr445) + (expr13 * expr1 * (-1 / 2 : Real) * 1 * expr446) + (expr1 * expr1 * (2 / 5
      : Real) * 1 * expr447))
    dg_volume_integral_momy_6 := ((expr1 * expr1 * 1 * expr413 * expr439) + (expr13 * expr1 * 1 * expr413 * expr440) +
      (expr1 * expr1 * 1 * expr413 * expr441) + (expr1 * expr13 * 1 * 0 * expr442) + (expr13 * expr13 * 1 * 0 * expr443)
      + (expr1 * expr13 * 1 * 0 * expr444) + (expr1 * expr1 * 1 * expr414 * expr445) + (expr13 * expr1 * 1 * expr414 *
      expr446) + (expr1 * expr1 * 1 * expr414 * expr447))
    dg_volume_integral_momy_7 := ((expr1 * expr1 * expr4 * expr413 * expr439) + (expr13 * expr1 * 0 * expr413 * expr440)
      + (expr1 * expr1 * expr3 * expr413 * expr441) + (expr1 * expr13 * expr4 * 0 * expr442) + (expr13 * expr13 * 0 * 0
      * expr443) + (expr1 * expr13 * expr3 * 0 * expr444) + (expr1 * expr1 * expr4 * expr414 * expr445) + (expr13 *
      expr1 * 0 * expr414 * expr446) + (expr1 * expr1 * expr3 * expr414 * expr447))
    dg_volume_integral_momy_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr413 * expr439) + (expr13 * expr1 * (-1 / 2 :
      Real) * expr413 * expr440) + (expr1 * expr1 * (2 / 5 : Real) * expr413 * expr441) + (expr1 * expr13 * (2 / 5 :
      Real) * 0 * expr442) + (expr13 * expr13 * (-1 / 2 : Real) * 0 * expr443) + (expr1 * expr13 * (2 / 5 : Real) * 0 *
      expr444) + (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr445) + (expr13 * expr1 * (-1 / 2 : Real) * expr414 *
      expr446) + (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr447))
    dg_volume_integral_momz_0 := 0
    dg_volume_integral_momz_1 := 0
    dg_volume_integral_momz_2 := 0
    dg_volume_integral_momz_3 := ((expr1 * expr1 * 1 * 1 * expr448) + (expr13 * expr1 * 1 * 1 * expr449) + (expr1 *
      expr1 * 1 * 1 * expr450) + (expr1 * expr13 * 1 * 1 * expr451) + (expr13 * expr13 * 1 * 1 * expr452) + (expr1 *
      expr13 * 1 * 1 * expr453) + (expr1 * expr1 * 1 * 1 * expr454) + (expr13 * expr1 * 1 * 1 * expr455) + (expr1 *
      expr1 * 1 * 1 * expr456))
    dg_volume_integral_momz_4 := ((expr1 * expr1 * expr4 * 1 * expr448) + (expr13 * expr1 * 0 * 1 * expr449) + (expr1 *
      expr1 * expr3 * 1 * expr450) + (expr1 * expr13 * expr4 * 1 * expr451) + (expr13 * expr13 * 0 * 1 * expr452) +
      (expr1 * expr13 * expr3 * 1 * expr453) + (expr1 * expr1 * expr4 * 1 * expr454) + (expr13 * expr1 * 0 * 1 *
      expr455) + (expr1 * expr1 * expr3 * 1 * expr456))
    dg_volume_integral_momz_5 := ((expr1 * expr1 * (2 / 5 : Real) * 1 * expr448) + (expr13 * expr1 * (-1 / 2 : Real) * 1
      * expr449) + (expr1 * expr1 * (2 / 5 : Real) * 1 * expr450) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr451) +
      (expr13 * expr13 * (-1 / 2 : Real) * 1 * expr452) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr453) + (expr1 *
      expr1 * (2 / 5 : Real) * 1 * expr454) + (expr13 * expr1 * (-1 / 2 : Real) * 1 * expr455) + (expr1 * expr1 * (2 / 5
      : Real) * 1 * expr456))
    dg_volume_integral_momz_6 := ((expr1 * expr1 * 1 * expr413 * expr448) + (expr13 * expr1 * 1 * expr413 * expr449) +
      (expr1 * expr1 * 1 * expr413 * expr450) + (expr1 * expr13 * 1 * 0 * expr451) + (expr13 * expr13 * 1 * 0 * expr452)
      + (expr1 * expr13 * 1 * 0 * expr453) + (expr1 * expr1 * 1 * expr414 * expr454) + (expr13 * expr1 * 1 * expr414 *
      expr455) + (expr1 * expr1 * 1 * expr414 * expr456))
    dg_volume_integral_momz_7 := ((expr1 * expr1 * expr4 * expr413 * expr448) + (expr13 * expr1 * 0 * expr413 * expr449)
      + (expr1 * expr1 * expr3 * expr413 * expr450) + (expr1 * expr13 * expr4 * 0 * expr451) + (expr13 * expr13 * 0 * 0
      * expr452) + (expr1 * expr13 * expr3 * 0 * expr453) + (expr1 * expr1 * expr4 * expr414 * expr454) + (expr13 *
      expr1 * 0 * expr414 * expr455) + (expr1 * expr1 * expr3 * expr414 * expr456))
    dg_volume_integral_momz_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr413 * expr448) + (expr13 * expr1 * (-1 / 2 :
      Real) * expr413 * expr449) + (expr1 * expr1 * (2 / 5 : Real) * expr413 * expr450) + (expr1 * expr13 * (2 / 5 :
      Real) * 0 * expr451) + (expr13 * expr13 * (-1 / 2 : Real) * 0 * expr452) + (expr1 * expr13 * (2 / 5 : Real) * 0 *
      expr453) + (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr454) + (expr13 * expr1 * (-1 / 2 : Real) * expr414 *
      expr455) + (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr456))
    dg_volume_integral_Bx_0 := 0
    dg_volume_integral_Bx_1 := 0
    dg_volume_integral_Bx_2 := 0
    dg_volume_integral_Bx_3 := ((expr1 * expr1 * 1 * 1 * expr457) + (expr13 * expr1 * 1 * 1 * expr458) + (expr1 * expr1
      * 1 * 1 * expr459) + (expr1 * expr13 * 1 * 1 * expr460) + (expr13 * expr13 * 1 * 1 * expr461) + (expr1 * expr13 *
      1 * 1 * expr462) + (expr1 * expr1 * 1 * 1 * expr463) + (expr13 * expr1 * 1 * 1 * expr464) + (expr1 * expr1 * 1 * 1
      * expr465))
    dg_volume_integral_Bx_4 := ((expr1 * expr1 * expr4 * 1 * expr457) + (expr13 * expr1 * 0 * 1 * expr458) + (expr1 *
      expr1 * expr3 * 1 * expr459) + (expr1 * expr13 * expr4 * 1 * expr460) + (expr13 * expr13 * 0 * 1 * expr461) +
      (expr1 * expr13 * expr3 * 1 * expr462) + (expr1 * expr1 * expr4 * 1 * expr463) + (expr13 * expr1 * 0 * 1 *
      expr464) + (expr1 * expr1 * expr3 * 1 * expr465))
    dg_volume_integral_Bx_5 := ((expr1 * expr1 * (2 / 5 : Real) * 1 * expr457) + (expr13 * expr1 * (-1 / 2 : Real) * 1 *
      expr458) + (expr1 * expr1 * (2 / 5 : Real) * 1 * expr459) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr460) +
      (expr13 * expr13 * (-1 / 2 : Real) * 1 * expr461) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr462) + (expr1 *
      expr1 * (2 / 5 : Real) * 1 * expr463) + (expr13 * expr1 * (-1 / 2 : Real) * 1 * expr464) + (expr1 * expr1 * (2 / 5
      : Real) * 1 * expr465))
    dg_volume_integral_Bx_6 := ((expr1 * expr1 * 1 * expr413 * expr457) + (expr13 * expr1 * 1 * expr413 * expr458) +
      (expr1 * expr1 * 1 * expr413 * expr459) + (expr1 * expr13 * 1 * 0 * expr460) + (expr13 * expr13 * 1 * 0 * expr461)
      + (expr1 * expr13 * 1 * 0 * expr462) + (expr1 * expr1 * 1 * expr414 * expr463) + (expr13 * expr1 * 1 * expr414 *
      expr464) + (expr1 * expr1 * 1 * expr414 * expr465))
    dg_volume_integral_Bx_7 := ((expr1 * expr1 * expr4 * expr413 * expr457) + (expr13 * expr1 * 0 * expr413 * expr458) +
      (expr1 * expr1 * expr3 * expr413 * expr459) + (expr1 * expr13 * expr4 * 0 * expr460) + (expr13 * expr13 * 0 * 0 *
      expr461) + (expr1 * expr13 * expr3 * 0 * expr462) + (expr1 * expr1 * expr4 * expr414 * expr463) + (expr13 * expr1
      * 0 * expr414 * expr464) + (expr1 * expr1 * expr3 * expr414 * expr465))
    dg_volume_integral_Bx_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr413 * expr457) + (expr13 * expr1 * (-1 / 2 : Real)
      * expr413 * expr458) + (expr1 * expr1 * (2 / 5 : Real) * expr413 * expr459) + (expr1 * expr13 * (2 / 5 : Real) * 0
      * expr460) + (expr13 * expr13 * (-1 / 2 : Real) * 0 * expr461) + (expr1 * expr13 * (2 / 5 : Real) * 0 * expr462) +
      (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr463) + (expr13 * expr1 * (-1 / 2 : Real) * expr414 * expr464) +
      (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr465))
    dg_volume_integral_By_0 := 0
    dg_volume_integral_By_1 := 0
    dg_volume_integral_By_2 := 0
    dg_volume_integral_By_3 := expr322
    dg_volume_integral_By_4 := (expr484 + expr416 + expr485 + (expr1 * expr13 * expr4 * 1 * 0) + expr418 + (expr1 *
      expr13 * expr3 * 1 * 0) + expr484 + expr416 + expr485)
    dg_volume_integral_By_5 := (expr486 + expr487 + expr486 + expr488 + (expr13 * expr13 * (-1 / 2 : Real) * 1 * 0) +
      expr488 + expr486 + expr487 + expr486)
    dg_volume_integral_By_6 := (expr489 + (expr13 * expr1 * 1 * expr413 * 0) + expr489 + expr420 + expr421 + expr420 +
      expr490 + (expr13 * expr1 * 1 * expr414 * 0) + expr490)
    dg_volume_integral_By_7 := ((expr1 * expr1 * expr4 * expr413 * 0) + (expr13 * expr1 * 0 * expr413 * 0) + (expr1 *
      expr1 * expr3 * expr413 * 0) + (expr1 * expr13 * expr4 * 0 * 0) + expr423 + (expr1 * expr13 * expr3 * 0 * 0) +
      (expr1 * expr1 * expr4 * expr414 * 0) + (expr13 * expr1 * 0 * expr414 * 0) + (expr1 * expr1 * expr3 * expr414 *
      0))
    dg_volume_integral_By_8 := (expr491 + (expr13 * expr1 * (-1 / 2 : Real) * expr413 * 0) + expr491 + expr492 + (expr13
      * expr13 * (-1 / 2 : Real) * 0 * 0) + expr492 + expr493 + (expr13 * expr1 * (-1 / 2 : Real) * expr414 * 0) +
      expr493)
    dg_volume_integral_Bz_0 := 0
    dg_volume_integral_Bz_1 := 0
    dg_volume_integral_Bz_2 := 0
    dg_volume_integral_Bz_3 := ((expr1 * expr1 * 1 * 1 * expr466) + (expr13 * expr1 * 1 * 1 * expr467) + (expr1 * expr1
      * 1 * 1 * expr468) + (expr1 * expr13 * 1 * 1 * expr469) + (expr13 * expr13 * 1 * 1 * expr470) + (expr1 * expr13 *
      1 * 1 * expr471) + (expr1 * expr1 * 1 * 1 * expr472) + (expr13 * expr1 * 1 * 1 * expr473) + (expr1 * expr1 * 1 * 1
      * expr474))
    dg_volume_integral_Bz_4 := ((expr1 * expr1 * expr4 * 1 * expr466) + (expr13 * expr1 * 0 * 1 * expr467) + (expr1 *
      expr1 * expr3 * 1 * expr468) + (expr1 * expr13 * expr4 * 1 * expr469) + (expr13 * expr13 * 0 * 1 * expr470) +
      (expr1 * expr13 * expr3 * 1 * expr471) + (expr1 * expr1 * expr4 * 1 * expr472) + (expr13 * expr1 * 0 * 1 *
      expr473) + (expr1 * expr1 * expr3 * 1 * expr474))
    dg_volume_integral_Bz_5 := ((expr1 * expr1 * (2 / 5 : Real) * 1 * expr466) + (expr13 * expr1 * (-1 / 2 : Real) * 1 *
      expr467) + (expr1 * expr1 * (2 / 5 : Real) * 1 * expr468) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr469) +
      (expr13 * expr13 * (-1 / 2 : Real) * 1 * expr470) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr471) + (expr1 *
      expr1 * (2 / 5 : Real) * 1 * expr472) + (expr13 * expr1 * (-1 / 2 : Real) * 1 * expr473) + (expr1 * expr1 * (2 / 5
      : Real) * 1 * expr474))
    dg_volume_integral_Bz_6 := ((expr1 * expr1 * 1 * expr413 * expr466) + (expr13 * expr1 * 1 * expr413 * expr467) +
      (expr1 * expr1 * 1 * expr413 * expr468) + (expr1 * expr13 * 1 * 0 * expr469) + (expr13 * expr13 * 1 * 0 * expr470)
      + (expr1 * expr13 * 1 * 0 * expr471) + (expr1 * expr1 * 1 * expr414 * expr472) + (expr13 * expr1 * 1 * expr414 *
      expr473) + (expr1 * expr1 * 1 * expr414 * expr474))
    dg_volume_integral_Bz_7 := ((expr1 * expr1 * expr4 * expr413 * expr466) + (expr13 * expr1 * 0 * expr413 * expr467) +
      (expr1 * expr1 * expr3 * expr413 * expr468) + (expr1 * expr13 * expr4 * 0 * expr469) + (expr13 * expr13 * 0 * 0 *
      expr470) + (expr1 * expr13 * expr3 * 0 * expr471) + (expr1 * expr1 * expr4 * expr414 * expr472) + (expr13 * expr1
      * 0 * expr414 * expr473) + (expr1 * expr1 * expr3 * expr414 * expr474))
    dg_volume_integral_Bz_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr413 * expr466) + (expr13 * expr1 * (-1 / 2 : Real)
      * expr413 * expr467) + (expr1 * expr1 * (2 / 5 : Real) * expr413 * expr468) + (expr1 * expr13 * (2 / 5 : Real) * 0
      * expr469) + (expr13 * expr13 * (-1 / 2 : Real) * 0 * expr470) + (expr1 * expr13 * (2 / 5 : Real) * 0 * expr471) +
      (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr472) + (expr13 * expr1 * (-1 / 2 : Real) * expr414 * expr473) +
      (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr474))
    dg_volume_integral_energy_0 := 0
    dg_volume_integral_energy_1 := 0
    dg_volume_integral_energy_2 := 0
    dg_volume_integral_energy_3 := ((expr1 * expr1 * 1 * 1 * expr475) + (expr13 * expr1 * 1 * 1 * expr476) + (expr1 *
      expr1 * 1 * 1 * expr477) + (expr1 * expr13 * 1 * 1 * expr478) + (expr13 * expr13 * 1 * 1 * expr479) + (expr1 *
      expr13 * 1 * 1 * expr480) + (expr1 * expr1 * 1 * 1 * expr481) + (expr13 * expr1 * 1 * 1 * expr482) + (expr1 *
      expr1 * 1 * 1 * expr483))
    dg_volume_integral_energy_4 := ((expr1 * expr1 * expr4 * 1 * expr475) + (expr13 * expr1 * 0 * 1 * expr476) + (expr1
      * expr1 * expr3 * 1 * expr477) + (expr1 * expr13 * expr4 * 1 * expr478) + (expr13 * expr13 * 0 * 1 * expr479) +
      (expr1 * expr13 * expr3 * 1 * expr480) + (expr1 * expr1 * expr4 * 1 * expr481) + (expr13 * expr1 * 0 * 1 *
      expr482) + (expr1 * expr1 * expr3 * 1 * expr483))
    dg_volume_integral_energy_5 := ((expr1 * expr1 * (2 / 5 : Real) * 1 * expr475) + (expr13 * expr1 * (-1 / 2 : Real) *
      1 * expr476) + (expr1 * expr1 * (2 / 5 : Real) * 1 * expr477) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr478) +
      (expr13 * expr13 * (-1 / 2 : Real) * 1 * expr479) + (expr1 * expr13 * (2 / 5 : Real) * 1 * expr480) + (expr1 *
      expr1 * (2 / 5 : Real) * 1 * expr481) + (expr13 * expr1 * (-1 / 2 : Real) * 1 * expr482) + (expr1 * expr1 * (2 / 5
      : Real) * 1 * expr483))
    dg_volume_integral_energy_6 := ((expr1 * expr1 * 1 * expr413 * expr475) + (expr13 * expr1 * 1 * expr413 * expr476) +
      (expr1 * expr1 * 1 * expr413 * expr477) + (expr1 * expr13 * 1 * 0 * expr478) + (expr13 * expr13 * 1 * 0 * expr479)
      + (expr1 * expr13 * 1 * 0 * expr480) + (expr1 * expr1 * 1 * expr414 * expr481) + (expr13 * expr1 * 1 * expr414 *
      expr482) + (expr1 * expr1 * 1 * expr414 * expr483))
    dg_volume_integral_energy_7 := ((expr1 * expr1 * expr4 * expr413 * expr475) + (expr13 * expr1 * 0 * expr413 *
      expr476) + (expr1 * expr1 * expr3 * expr413 * expr477) + (expr1 * expr13 * expr4 * 0 * expr478) + (expr13 * expr13
      * 0 * 0 * expr479) + (expr1 * expr13 * expr3 * 0 * expr480) + (expr1 * expr1 * expr4 * expr414 * expr481) +
      (expr13 * expr1 * 0 * expr414 * expr482) + (expr1 * expr1 * expr3 * expr414 * expr483))
    dg_volume_integral_energy_8 := ((expr1 * expr1 * (2 / 5 : Real) * expr413 * expr475) + (expr13 * expr1 * (-1 / 2 :
      Real) * expr413 * expr476) + (expr1 * expr1 * (2 / 5 : Real) * expr413 * expr477) + (expr1 * expr13 * (2 / 5 :
      Real) * 0 * expr478) + (expr13 * expr13 * (-1 / 2 : Real) * 0 * expr479) + (expr1 * expr13 * (2 / 5 : Real) * 0 *
      expr480) + (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr481) + (expr13 * expr1 * (-1 / 2 : Real) * expr414 *
      expr482) + (expr1 * expr1 * (2 / 5 : Real) * expr414 * expr483))
  }

noncomputable def volumeIntegrals (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral2D :=
  {
    xVolumeIntegral := xVolumeIntegralExprs C P U_DG
    yVolumeIntegral := yVolumeIntegralExprs C P U_DG
  }

theorem xVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_rho_0 := U.rho
        dg_state_rho_1 := 0
        dg_state_rho_2 := 0
        dg_state_rho_3 := 0
        dg_state_rho_4 := 0
        dg_state_rho_5 := 0
        dg_state_rho_6 := 0
        dg_state_rho_7 := 0
        dg_state_rho_8 := 0
        dg_state_momx_0 := U.momx
        dg_state_momx_1 := 0
        dg_state_momx_2 := 0
        dg_state_momx_3 := 0
        dg_state_momx_4 := 0
        dg_state_momx_5 := 0
        dg_state_momx_6 := 0
        dg_state_momx_7 := 0
        dg_state_momx_8 := 0
        dg_state_momy_0 := U.momy
        dg_state_momy_1 := 0
        dg_state_momy_2 := 0
        dg_state_momy_3 := 0
        dg_state_momy_4 := 0
        dg_state_momy_5 := 0
        dg_state_momy_6 := 0
        dg_state_momy_7 := 0
        dg_state_momy_8 := 0
        dg_state_momz_0 := U.momz
        dg_state_momz_1 := 0
        dg_state_momz_2 := 0
        dg_state_momz_3 := 0
        dg_state_momz_4 := 0
        dg_state_momz_5 := 0
        dg_state_momz_6 := 0
        dg_state_momz_7 := 0
        dg_state_momz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_energy_0 := U.energy
        dg_state_energy_1 := 0
        dg_state_energy_2 := 0
        dg_state_energy_3 := 0
        dg_state_energy_4 := 0
        dg_state_energy_5 := 0
        dg_state_energy_6 := 0
        dg_state_energy_7 := 0
        dg_state_energy_8 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_rho_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_momx_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_momy_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_momz_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_By_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_energy_0) = 0 := by
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp

theorem yVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_rho_0 := U.rho
        dg_state_rho_1 := 0
        dg_state_rho_2 := 0
        dg_state_rho_3 := 0
        dg_state_rho_4 := 0
        dg_state_rho_5 := 0
        dg_state_rho_6 := 0
        dg_state_rho_7 := 0
        dg_state_rho_8 := 0
        dg_state_momx_0 := U.momx
        dg_state_momx_1 := 0
        dg_state_momx_2 := 0
        dg_state_momx_3 := 0
        dg_state_momx_4 := 0
        dg_state_momx_5 := 0
        dg_state_momx_6 := 0
        dg_state_momx_7 := 0
        dg_state_momx_8 := 0
        dg_state_momy_0 := U.momy
        dg_state_momy_1 := 0
        dg_state_momy_2 := 0
        dg_state_momy_3 := 0
        dg_state_momy_4 := 0
        dg_state_momy_5 := 0
        dg_state_momy_6 := 0
        dg_state_momy_7 := 0
        dg_state_momy_8 := 0
        dg_state_momz_0 := U.momz
        dg_state_momz_1 := 0
        dg_state_momz_2 := 0
        dg_state_momz_3 := 0
        dg_state_momz_4 := 0
        dg_state_momz_5 := 0
        dg_state_momz_6 := 0
        dg_state_momz_7 := 0
        dg_state_momz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_energy_0 := U.energy
        dg_state_energy_1 := 0
        dg_state_energy_2 := 0
        dg_state_energy_3 := 0
        dg_state_energy_4 := 0
        dg_state_energy_5 := 0
        dg_state_energy_6 := 0
        dg_state_energy_7 := 0
        dg_state_energy_8 := 0
      }
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_rho_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_momx_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_momy_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_momz_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_By_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_energy_0) = 0 := by
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp

theorem xVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_rho_0 := U.rho
        dg_state_rho_1 := 0
        dg_state_rho_2 := 0
        dg_state_rho_3 := 0
        dg_state_rho_4 := 0
        dg_state_rho_5 := 0
        dg_state_rho_6 := 0
        dg_state_rho_7 := 0
        dg_state_rho_8 := 0
        dg_state_momx_0 := U.momx
        dg_state_momx_1 := 0
        dg_state_momx_2 := 0
        dg_state_momx_3 := 0
        dg_state_momx_4 := 0
        dg_state_momx_5 := 0
        dg_state_momx_6 := 0
        dg_state_momx_7 := 0
        dg_state_momx_8 := 0
        dg_state_momy_0 := U.momy
        dg_state_momy_1 := 0
        dg_state_momy_2 := 0
        dg_state_momy_3 := 0
        dg_state_momy_4 := 0
        dg_state_momy_5 := 0
        dg_state_momy_6 := 0
        dg_state_momy_7 := 0
        dg_state_momy_8 := 0
        dg_state_momz_0 := U.momz
        dg_state_momz_1 := 0
        dg_state_momz_2 := 0
        dg_state_momz_3 := 0
        dg_state_momz_4 := 0
        dg_state_momz_5 := 0
        dg_state_momz_6 := 0
        dg_state_momz_7 := 0
        dg_state_momz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_energy_0 := U.energy
        dg_state_energy_1 := 0
        dg_state_energy_2 := 0
        dg_state_energy_3 := 0
        dg_state_energy_4 := 0
        dg_state_energy_5 := 0
        dg_state_energy_6 := 0
        dg_state_energy_7 := 0
        dg_state_energy_8 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_rho_1) = 4 * (xFluxExprs C P U).flux_rho ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_momx_1) = 4 * (xFluxExprs C P U).flux_momx ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_momy_1) = 4 * (xFluxExprs C P U).flux_momy ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_momz_1) = 4 * (xFluxExprs C P U).flux_momz ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_1) = 4 * (xFluxExprs C P U).flux_Bx ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_By_1) = 4 * (xFluxExprs C P U).flux_By ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_1) = 4 * (xFluxExprs C P U).flux_Bz ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_energy_1) = 4 * (xFluxExprs C P U).flux_energy := by
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp

theorem yVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_rho_0 := U.rho
        dg_state_rho_1 := 0
        dg_state_rho_2 := 0
        dg_state_rho_3 := 0
        dg_state_rho_4 := 0
        dg_state_rho_5 := 0
        dg_state_rho_6 := 0
        dg_state_rho_7 := 0
        dg_state_rho_8 := 0
        dg_state_momx_0 := U.momx
        dg_state_momx_1 := 0
        dg_state_momx_2 := 0
        dg_state_momx_3 := 0
        dg_state_momx_4 := 0
        dg_state_momx_5 := 0
        dg_state_momx_6 := 0
        dg_state_momx_7 := 0
        dg_state_momx_8 := 0
        dg_state_momy_0 := U.momy
        dg_state_momy_1 := 0
        dg_state_momy_2 := 0
        dg_state_momy_3 := 0
        dg_state_momy_4 := 0
        dg_state_momy_5 := 0
        dg_state_momy_6 := 0
        dg_state_momy_7 := 0
        dg_state_momy_8 := 0
        dg_state_momz_0 := U.momz
        dg_state_momz_1 := 0
        dg_state_momz_2 := 0
        dg_state_momz_3 := 0
        dg_state_momz_4 := 0
        dg_state_momz_5 := 0
        dg_state_momz_6 := 0
        dg_state_momz_7 := 0
        dg_state_momz_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_energy_0 := U.energy
        dg_state_energy_1 := 0
        dg_state_energy_2 := 0
        dg_state_energy_3 := 0
        dg_state_energy_4 := 0
        dg_state_energy_5 := 0
        dg_state_energy_6 := 0
        dg_state_energy_7 := 0
        dg_state_energy_8 := 0
      }
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_rho_3) = 4 * (yFluxExprs C P U).flux_rho ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_momx_3) = 4 * (yFluxExprs C P U).flux_momx ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_momy_3) = 4 * (yFluxExprs C P U).flux_momy ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_momz_3) = 4 * (yFluxExprs C P U).flux_momz ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_3) = 4 * (yFluxExprs C P U).flux_Bx ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_By_3) = 4 * (yFluxExprs C P U).flux_By ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_3) = 4 * (yFluxExprs C P U).flux_Bz ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_energy_3) = 4 * (yFluxExprs C P U).flux_energy := by
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp

end ideal_mhd_2d_p2_modal_dg_ideal_mhd

  namespace ideal_mhd_2d_ssp_rk3

open ideal_mhd_2d

structure Stage where
  stage_rho : Real
  stage_momx : Real
  stage_momy : Real
  stage_momz : Real
  stage_Bx : Real
  stage_By : Real
  stage_Bz : Real
  stage_energy : Real

structure StageFamily where
  stage1 : Stage
  stage2 : Stage
  stage3 : Stage

structure Stages2D where
  xStageFamily : StageFamily
  yStageFamily : StageFamily
  sourceStageFamily : StageFamily

noncomputable def xStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let rho0 := U0.rho
  let rho1 := U1.rho
  let rho2 := U2.rho
  let momx0 := U0.momx
  let momx1 := U1.momx
  let momx2 := U2.momx
  let momy0 := U0.momy
  let momy1 := U1.momy
  let momy2 := U2.momy
  let momz0 := U0.momz
  let momz1 := U1.momz
  let momz2 := U2.momz
  let Bx0 := U0.Bx
  let Bx1 := U1.Bx
  let Bx2 := U2.Bx
  let By0 := U0.By
  let By1 := U1.By
  let By2 := U2.By
  let Bz0 := U0.Bz
  let Bz1 := U1.Bz
  let Bz2 := U2.Bz
  let energy0 := U0.energy
  let energy1 := U1.energy
  let energy2 := U2.energy
  let rho0_rhs := U0_RHS.rho
  let rho1_rhs := U1_RHS.rho
  let rho2_rhs := U2_RHS.rho
  let momx0_rhs := U0_RHS.momx
  let momx1_rhs := U1_RHS.momx
  let momx2_rhs := U2_RHS.momx
  let momy0_rhs := U0_RHS.momy
  let momy1_rhs := U1_RHS.momy
  let momy2_rhs := U2_RHS.momy
  let momz0_rhs := U0_RHS.momz
  let momz1_rhs := U1_RHS.momz
  let momz2_rhs := U2_RHS.momz
  let Bx0_rhs := U0_RHS.Bx
  let Bx1_rhs := U1_RHS.Bx
  let Bx2_rhs := U2_RHS.Bx
  let By0_rhs := U0_RHS.By
  let By1_rhs := U1_RHS.By
  let By2_rhs := U2_RHS.By
  let Bz0_rhs := U0_RHS.Bz
  let Bz1_rhs := U1_RHS.Bz
  let Bz2_rhs := U2_RHS.Bz
  let energy0_rhs := U0_RHS.energy
  let energy1_rhs := U1_RHS.energy
  let energy2_rhs := U2_RHS.energy
  let gas_gamma := P.gas_gamma
  {
    stage1 :=
      {
        stage_rho := (rho0 + (dt * rho0_rhs))
        stage_momx := (momx0 + (dt * momx0_rhs))
        stage_momy := (momy0 + (dt * momy0_rhs))
        stage_momz := (momz0 + (dt * momz0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
        stage_energy := (energy0 + (dt * energy0_rhs))
      }
    stage2 :=
      {
        stage_rho := (((3 / 4 : Real) * rho0) + ((1 / 4 : Real) * (rho1 + (dt * rho1_rhs))))
        stage_momx := (((3 / 4 : Real) * momx0) + ((1 / 4 : Real) * (momx1 + (dt * momx1_rhs))))
        stage_momy := (((3 / 4 : Real) * momy0) + ((1 / 4 : Real) * (momy1 + (dt * momy1_rhs))))
        stage_momz := (((3 / 4 : Real) * momz0) + ((1 / 4 : Real) * (momz1 + (dt * momz1_rhs))))
        stage_Bx := (((3 / 4 : Real) * Bx0) + ((1 / 4 : Real) * (Bx1 + (dt * Bx1_rhs))))
        stage_By := (((3 / 4 : Real) * By0) + ((1 / 4 : Real) * (By1 + (dt * By1_rhs))))
        stage_Bz := (((3 / 4 : Real) * Bz0) + ((1 / 4 : Real) * (Bz1 + (dt * Bz1_rhs))))
        stage_energy := (((3 / 4 : Real) * energy0) + ((1 / 4 : Real) * (energy1 + (dt * energy1_rhs))))
      }
    stage3 :=
      {
        stage_rho := (((1 / 3) * rho0) + ((2 / 3) * (rho2 + (dt * rho2_rhs))))
        stage_momx := (((1 / 3) * momx0) + ((2 / 3) * (momx2 + (dt * momx2_rhs))))
        stage_momy := (((1 / 3) * momy0) + ((2 / 3) * (momy2 + (dt * momy2_rhs))))
        stage_momz := (((1 / 3) * momz0) + ((2 / 3) * (momz2 + (dt * momz2_rhs))))
        stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))))
        stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))))
        stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))))
        stage_energy := (((1 / 3) * energy0) + ((2 / 3) * (energy2 + (dt * energy2_rhs))))
      }
  }

noncomputable def yStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let rho0 := U0.rho
  let rho1 := U1.rho
  let rho2 := U2.rho
  let momx0 := U0.momx
  let momx1 := U1.momx
  let momx2 := U2.momx
  let momy0 := U0.momy
  let momy1 := U1.momy
  let momy2 := U2.momy
  let momz0 := U0.momz
  let momz1 := U1.momz
  let momz2 := U2.momz
  let Bx0 := U0.Bx
  let Bx1 := U1.Bx
  let Bx2 := U2.Bx
  let By0 := U0.By
  let By1 := U1.By
  let By2 := U2.By
  let Bz0 := U0.Bz
  let Bz1 := U1.Bz
  let Bz2 := U2.Bz
  let energy0 := U0.energy
  let energy1 := U1.energy
  let energy2 := U2.energy
  let rho0_rhs := U0_RHS.rho
  let rho1_rhs := U1_RHS.rho
  let rho2_rhs := U2_RHS.rho
  let momx0_rhs := U0_RHS.momx
  let momx1_rhs := U1_RHS.momx
  let momx2_rhs := U2_RHS.momx
  let momy0_rhs := U0_RHS.momy
  let momy1_rhs := U1_RHS.momy
  let momy2_rhs := U2_RHS.momy
  let momz0_rhs := U0_RHS.momz
  let momz1_rhs := U1_RHS.momz
  let momz2_rhs := U2_RHS.momz
  let Bx0_rhs := U0_RHS.Bx
  let Bx1_rhs := U1_RHS.Bx
  let Bx2_rhs := U2_RHS.Bx
  let By0_rhs := U0_RHS.By
  let By1_rhs := U1_RHS.By
  let By2_rhs := U2_RHS.By
  let Bz0_rhs := U0_RHS.Bz
  let Bz1_rhs := U1_RHS.Bz
  let Bz2_rhs := U2_RHS.Bz
  let energy0_rhs := U0_RHS.energy
  let energy1_rhs := U1_RHS.energy
  let energy2_rhs := U2_RHS.energy
  let gas_gamma := P.gas_gamma
  {
    stage1 :=
      {
        stage_rho := (rho0 + (dt * rho0_rhs))
        stage_momx := (momx0 + (dt * momx0_rhs))
        stage_momy := (momy0 + (dt * momy0_rhs))
        stage_momz := (momz0 + (dt * momz0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
        stage_energy := (energy0 + (dt * energy0_rhs))
      }
    stage2 :=
      {
        stage_rho := (((3 / 4 : Real) * rho0) + ((1 / 4 : Real) * (rho1 + (dt * rho1_rhs))))
        stage_momx := (((3 / 4 : Real) * momx0) + ((1 / 4 : Real) * (momx1 + (dt * momx1_rhs))))
        stage_momy := (((3 / 4 : Real) * momy0) + ((1 / 4 : Real) * (momy1 + (dt * momy1_rhs))))
        stage_momz := (((3 / 4 : Real) * momz0) + ((1 / 4 : Real) * (momz1 + (dt * momz1_rhs))))
        stage_Bx := (((3 / 4 : Real) * Bx0) + ((1 / 4 : Real) * (Bx1 + (dt * Bx1_rhs))))
        stage_By := (((3 / 4 : Real) * By0) + ((1 / 4 : Real) * (By1 + (dt * By1_rhs))))
        stage_Bz := (((3 / 4 : Real) * Bz0) + ((1 / 4 : Real) * (Bz1 + (dt * Bz1_rhs))))
        stage_energy := (((3 / 4 : Real) * energy0) + ((1 / 4 : Real) * (energy1 + (dt * energy1_rhs))))
      }
    stage3 :=
      {
        stage_rho := (((1 / 3) * rho0) + ((2 / 3) * (rho2 + (dt * rho2_rhs))))
        stage_momx := (((1 / 3) * momx0) + ((2 / 3) * (momx2 + (dt * momx2_rhs))))
        stage_momy := (((1 / 3) * momy0) + ((2 / 3) * (momy2 + (dt * momy2_rhs))))
        stage_momz := (((1 / 3) * momz0) + ((2 / 3) * (momz2 + (dt * momz2_rhs))))
        stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))))
        stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))))
        stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))))
        stage_energy := (((1 / 3) * energy0) + ((2 / 3) * (energy2 + (dt * energy2_rhs))))
      }
  }

noncomputable def sourceStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let rho0 := U0.rho
  let rho1 := U1.rho
  let rho2 := U2.rho
  let momx0 := U0.momx
  let momx1 := U1.momx
  let momx2 := U2.momx
  let momy0 := U0.momy
  let momy1 := U1.momy
  let momy2 := U2.momy
  let momz0 := U0.momz
  let momz1 := U1.momz
  let momz2 := U2.momz
  let Bx0 := U0.Bx
  let Bx1 := U1.Bx
  let Bx2 := U2.Bx
  let By0 := U0.By
  let By1 := U1.By
  let By2 := U2.By
  let Bz0 := U0.Bz
  let Bz1 := U1.Bz
  let Bz2 := U2.Bz
  let energy0 := U0.energy
  let energy1 := U1.energy
  let energy2 := U2.energy
  let rho0_rhs := U0_RHS.rho
  let rho1_rhs := U1_RHS.rho
  let rho2_rhs := U2_RHS.rho
  let momx0_rhs := U0_RHS.momx
  let momx1_rhs := U1_RHS.momx
  let momx2_rhs := U2_RHS.momx
  let momy0_rhs := U0_RHS.momy
  let momy1_rhs := U1_RHS.momy
  let momy2_rhs := U2_RHS.momy
  let momz0_rhs := U0_RHS.momz
  let momz1_rhs := U1_RHS.momz
  let momz2_rhs := U2_RHS.momz
  let Bx0_rhs := U0_RHS.Bx
  let Bx1_rhs := U1_RHS.Bx
  let Bx2_rhs := U2_RHS.Bx
  let By0_rhs := U0_RHS.By
  let By1_rhs := U1_RHS.By
  let By2_rhs := U2_RHS.By
  let Bz0_rhs := U0_RHS.Bz
  let Bz1_rhs := U1_RHS.Bz
  let Bz2_rhs := U2_RHS.Bz
  let energy0_rhs := U0_RHS.energy
  let energy1_rhs := U1_RHS.energy
  let energy2_rhs := U2_RHS.energy
  let gas_gamma := P.gas_gamma
  {
    stage1 :=
      {
        stage_rho := (rho0 + (dt * rho0_rhs))
        stage_momx := (momx0 + (dt * momx0_rhs))
        stage_momy := (momy0 + (dt * momy0_rhs))
        stage_momz := (momz0 + (dt * momz0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
        stage_energy := (energy0 + (dt * energy0_rhs))
      }
    stage2 :=
      {
        stage_rho := (((3 / 4 : Real) * rho0) + ((1 / 4 : Real) * (rho1 + (dt * rho1_rhs))))
        stage_momx := (((3 / 4 : Real) * momx0) + ((1 / 4 : Real) * (momx1 + (dt * momx1_rhs))))
        stage_momy := (((3 / 4 : Real) * momy0) + ((1 / 4 : Real) * (momy1 + (dt * momy1_rhs))))
        stage_momz := (((3 / 4 : Real) * momz0) + ((1 / 4 : Real) * (momz1 + (dt * momz1_rhs))))
        stage_Bx := (((3 / 4 : Real) * Bx0) + ((1 / 4 : Real) * (Bx1 + (dt * Bx1_rhs))))
        stage_By := (((3 / 4 : Real) * By0) + ((1 / 4 : Real) * (By1 + (dt * By1_rhs))))
        stage_Bz := (((3 / 4 : Real) * Bz0) + ((1 / 4 : Real) * (Bz1 + (dt * Bz1_rhs))))
        stage_energy := (((3 / 4 : Real) * energy0) + ((1 / 4 : Real) * (energy1 + (dt * energy1_rhs))))
      }
    stage3 :=
      {
        stage_rho := (((1 / 3) * rho0) + ((2 / 3) * (rho2 + (dt * rho2_rhs))))
        stage_momx := (((1 / 3) * momx0) + ((2 / 3) * (momx2 + (dt * momx2_rhs))))
        stage_momy := (((1 / 3) * momy0) + ((2 / 3) * (momy2 + (dt * momy2_rhs))))
        stage_momz := (((1 / 3) * momz0) + ((2 / 3) * (momz2 + (dt * momz2_rhs))))
        stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))))
        stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))))
        stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))))
        stage_energy := (((1 / 3) * energy0) + ((2 / 3) * (energy2 + (dt * energy2_rhs))))
      }
  }

noncomputable def stages (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates) (U0 : State) (U1 : State) (U2 : State)
    (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : Stages2D :=
  {
    xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
  }

theorem xStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_rho) = U.rho ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_rho) = U.rho ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_rho) = U.rho ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_momx) = U.momx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_momx) = U.momx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_momx) = U.momx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_momy) = U.momy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_momy) = U.momy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_momy) = U.momy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_momz) = U.momz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_momz) = U.momz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_momz) = U.momz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_energy) = U.energy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_energy) = U.energy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_energy) = U.energy := by
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  . simp [xStageFamilyExprs] <;> ring_nf

theorem yStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_rho) = U.rho ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_rho) = U.rho ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_rho) = U.rho ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_momx) = U.momx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_momx) = U.momx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_momx) = U.momx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_momy) = U.momy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_momy) = U.momy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_momy) = U.momy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_momz) = U.momz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_momz) = U.momz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_momz) = U.momz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_energy) = U.energy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_energy) = U.energy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_energy) = U.energy := by
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  . simp [yStageFamilyExprs] <;> ring_nf

theorem sourceStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_rho) = U.rho ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_rho) = U.rho ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_rho) = U.rho ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_momx) = U.momx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_momx) = U.momx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_momx) = U.momx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_momy) = U.momy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_momy) = U.momy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_momy) = U.momy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_momz) = U.momz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_momz) = U.momz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_momz) = U.momz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_energy) = U.energy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_energy) = U.energy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_energy) = U.energy := by
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

theorem xStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        rho := 0
        momx := 0
        momy := 0
        momz := 0
        Bx := 0
        By := 0
        Bz := 0
        energy := 0
      }
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_rho) = U.rho ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_rho) = U.rho ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_rho) = U.rho ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_momx) = U.momx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_momx) = U.momx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_momx) = U.momx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_momy) = U.momy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_momy) = U.momy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_momy) = U.momy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_momz) = U.momz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_momz) = U.momz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_momz) = U.momz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_energy) = U.energy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_energy) = U.energy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_energy) = U.energy := by
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  . simp [xStageFamilyExprs] <;> ring_nf

theorem yStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        rho := 0
        momx := 0
        momy := 0
        momz := 0
        Bx := 0
        By := 0
        Bz := 0
        energy := 0
      }
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_rho) = U.rho ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_rho) = U.rho ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_rho) = U.rho ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_momx) = U.momx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_momx) = U.momx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_momx) = U.momx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_momy) = U.momy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_momy) = U.momy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_momy) = U.momy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_momz) = U.momz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_momz) = U.momz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_momz) = U.momz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_energy) = U.energy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_energy) = U.energy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_energy) = U.energy := by
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  . simp [yStageFamilyExprs] <;> ring_nf

theorem sourceStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        rho := 0
        momx := 0
        momy := 0
        momz := 0
        Bx := 0
        By := 0
        Bz := 0
        energy := 0
      }
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_rho) = U.rho ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_rho) = U.rho ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_rho) = U.rho ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_momx) = U.momx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_momx) = U.momx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_momx) = U.momx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_momy) = U.momy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_momy) = U.momy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_momy) = U.momy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_momz) = U.momz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_momz) = U.momz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_momz) = U.momz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_energy) = U.energy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_energy) = U.energy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_energy) = U.energy := by
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

end ideal_mhd_2d_ssp_rk3