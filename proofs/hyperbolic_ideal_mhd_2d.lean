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

namespace hyperbolic_ideal_mhd_2d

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
  psi : Real

structure Parameters where
  gas_gamma : Real
  ch : Real
  cp : Real

structure Flux where
  flux_rho : Real
  flux_momx : Real
  flux_momy : Real
  flux_momz : Real
  flux_Bx : Real
  flux_By : Real
  flux_Bz : Real
  flux_energy : Real
  flux_psi : Real

structure Fluxes2D where
  xFlux : Flux
  yFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi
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
  let expr14 := (ch * ch)
  {
    flux_rho := momx
    flux_momx := ((expr1 + expr6) - expr3)
    flux_momy := (((momx * momy) / rho) - (Bx * By))
    flux_momz := (((momx * momz) / rho) - (Bx * Bz))
    flux_Bx := psi
    flux_By := (expr8 - expr10)
    flux_Bz := ((Bz * expr7) - (Bx * expr11))
    flux_energy := ((expr12 * expr7) - (Bx * expr13))
    flux_psi := (expr14 * Bx)
  }

noncomputable def yFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi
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
  let expr14 := (ch * ch)
  {
    flux_rho := momy
    flux_momx := (((momy * momx) / rho) - (By * Bx))
    flux_momy := ((expr2 + expr6) - expr4)
    flux_momz := (((momy * momz) / rho) - (By * Bz))
    flux_Bx := (expr10 - expr8)
    flux_By := psi
    flux_Bz := ((Bz * expr9) - (By * expr11))
    flux_energy := ((expr12 * expr9) - (By * expr13))
    flux_psi := (expr14 * By)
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
  mu9 : Real

structure WaveSpeedEstimate2D where
  xWaveSpeed : WaveSpeed
  yWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi
  let expr1 := (-(ch))
  let expr2 := (momx / rho)
  let expr3 := (Bx * Bx)
  let expr4 := (By * By)
  let expr5 := (expr3 + expr4 + (Bz * Bz))
  let expr6 := ((Real.sqrt expr5) / (Real.sqrt rho))
  let expr7 := (expr6 * expr6)
  let expr8 := (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * expr5))))) / rho))
  let expr9 := (expr8 * expr8)
  let expr10 := (expr7 + expr9)
  let expr11 := (expr10 * expr10)
  let expr12 := (Real.sqrt (expr3 / rho))
  let expr13 := (Real.sqrt (expr11 - (4 * expr12 * expr12 * expr8 * expr8)))
  let expr14 := (Real.sqrt ((1 / 2 : Real) * (expr7 + expr9 + expr13)))
  let expr15 := (Real.sqrt ((1 / 2 : Real) * (expr10 - expr13)))
  let expr16 := (momy / rho)
  let expr17 := (Real.sqrt (expr4 / rho))
  let expr18 := (Real.sqrt (expr11 - (4 * expr17 * expr17 * expr8 * expr8)))
  let expr19 := (Real.sqrt ((1 / 2 : Real) * (expr7 + expr9 + expr18)))
  let expr20 := (Real.sqrt ((1 / 2 : Real) * (expr10 - expr18)))
  {
    mu1 := expr1
    mu2 := (expr2 - expr14)
    mu3 := (expr2 - expr15)
    mu4 := (expr2 - expr12)
    mu5 := expr2
    mu6 := (expr2 + expr12)
    mu7 := (expr2 + expr15)
    mu8 := (expr2 + expr14)
    mu9 := ch
  }

noncomputable def yWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi
  let expr1 := (-(ch))
  let expr2 := (momx / rho)
  let expr3 := (Bx * Bx)
  let expr4 := (By * By)
  let expr5 := (expr3 + expr4 + (Bz * Bz))
  let expr6 := ((Real.sqrt expr5) / (Real.sqrt rho))
  let expr7 := (expr6 * expr6)
  let expr8 := (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * expr5))))) / rho))
  let expr9 := (expr8 * expr8)
  let expr10 := (expr7 + expr9)
  let expr11 := (expr10 * expr10)
  let expr12 := (Real.sqrt (expr3 / rho))
  let expr13 := (Real.sqrt (expr11 - (4 * expr12 * expr12 * expr8 * expr8)))
  let expr14 := (Real.sqrt ((1 / 2 : Real) * (expr7 + expr9 + expr13)))
  let expr15 := (Real.sqrt ((1 / 2 : Real) * (expr10 - expr13)))
  let expr16 := (momy / rho)
  let expr17 := (Real.sqrt (expr4 / rho))
  let expr18 := (Real.sqrt (expr11 - (4 * expr17 * expr17 * expr8 * expr8)))
  let expr19 := (Real.sqrt ((1 / 2 : Real) * (expr7 + expr9 + expr18)))
  let expr20 := (Real.sqrt ((1 / 2 : Real) * (expr10 - expr18)))
  {
    mu1 := expr1
    mu2 := (expr16 - expr19)
    mu3 := (expr16 - expr20)
    mu4 := (expr16 - expr17)
    mu5 := expr16
    mu6 := (expr16 + expr17)
    mu7 := (expr16 + expr20)
    mu8 := (expr16 + expr19)
    mu9 := ch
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
  d_psi : Real

structure FluxJacobian where
  flux_rho : StateGradient
  flux_momx : StateGradient
  flux_momy : StateGradient
  flux_momz : StateGradient
  flux_Bx : StateGradient
  flux_By : StateGradient
  flux_Bz : StateGradient
  flux_energy : StateGradient
  flux_psi : StateGradient

structure FluxJacobians2D where
  xFluxJacobian : FluxJacobian
  yFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi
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
  let expr21 := (expr8 + expr8)
  let expr22 := ((expr4 * (1 - expr21)) + expr8)
  let expr23 := ((expr4 * (-1 * expr21)) + expr8)
  let expr24 := ((rho * momx) / expr2)
  let expr25 := (-1 * Bx)
  let expr26 := ((-1 * momx) / expr2)
  let expr27 := ((-1 * momy) / expr2)
  let expr28 := (rho / expr2)
  let expr29 := (By * expr28)
  let expr30 := (Bx * expr28)
  let expr31 := (-1 * expr30)
  let expr32 := (momy / rho)
  let expr33 := (momx / rho)
  let expr34 := ((-1 * momz) / expr2)
  let expr35 := (Bz * expr28)
  let expr36 := (momz / rho)
  let expr37 := ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz)))
  let expr38 := (energy + ((expr4 * (energy - (((1 / 2 : Real) * ((expr1 / rho) + (expr5 / rho) + (expr6 / rho))) +
    expr37))) + expr37))
  let expr39 := (Bx * expr7)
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
        d_psi := 0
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
        d_energy := expr22
        d_psi := expr23
      }
    flux_momy :=
      {
        d_rho := ((-1 * (momx * momy)) / expr2)
        d_momx := ((rho * momy) / expr2)
        d_momy := expr24
        d_momz := 0
        d_Bx := (-1 * By)
        d_By := expr25
        d_Bz := 0
        d_energy := 0
        d_psi := 0
      }
    flux_momz :=
      {
        d_rho := ((-1 * (momx * momz)) / expr2)
        d_momx := ((rho * momz) / expr2)
        d_momy := 0
        d_momz := expr24
        d_Bx := (-1 * Bz)
        d_By := 0
        d_Bz := expr25
        d_energy := 0
        d_psi := 0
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
        d_psi := 1
      }
    flux_By :=
      {
        d_rho := ((By * expr26) - (Bx * expr27))
        d_momx := expr29
        d_momy := expr31
        d_momz := 0
        d_Bx := (-1 * expr32)
        d_By := expr33
        d_Bz := 0
        d_energy := 0
        d_psi := 0
      }
    flux_Bz :=
      {
        d_rho := ((Bz * expr26) - (Bx * expr34))
        d_momx := expr35
        d_momy := 0
        d_momz := expr31
        d_Bx := (-1 * expr36)
        d_By := 0
        d_Bz := expr33
        d_energy := 0
        d_psi := 0
      }
    flux_energy :=
      {
        d_rho := (((expr9 * expr33) + (expr38 * expr26)) - (Bx * ((Bx * expr26) + (By * expr27) + (Bz * expr34))))
        d_momx := (((expr11 * expr33) + (expr38 * expr28)) - (Bx * (expr30 + 0 + 0)))
        d_momy := ((expr12 * expr33) - (Bx * (0 + expr29 + 0)))
        d_momz := ((expr13 * expr33) - (Bx * (0 + 0 + expr35)))
        d_Bx := ((expr16 * expr33) - (((Bx * expr33) + (By * expr32) + (Bz * expr36)) + (Bx * (expr33 + 0 + 0))))
        d_By := ((expr18 * expr33) - (Bx * (0 + expr32 + 0)))
        d_Bz := ((expr20 * expr33) - (Bx * (0 + 0 + expr36)))
        d_energy := (((1 + expr22) * expr33) - expr39)
        d_psi := ((expr23 * expr33) - expr39)
      }
    flux_psi :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 0
        d_momz := 0
        d_Bx := (ch * ch)
        d_By := 0
        d_Bz := 0
        d_energy := 0
        d_psi := 0
      }
  }

noncomputable def yFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi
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
  let expr23 := (expr10 + expr10)
  let expr24 := ((expr6 * (1 - expr23)) + expr10)
  let expr25 := ((expr6 * (-1 * expr23)) + expr10)
  let expr26 := ((-1 * momy) / expr1)
  let expr27 := ((-1 * momx) / expr1)
  let expr28 := (rho / expr1)
  let expr29 := (By * expr28)
  let expr30 := (-1 * expr29)
  let expr31 := (Bx * expr28)
  let expr32 := (momy / rho)
  let expr33 := (momx / rho)
  let expr34 := ((-1 * momz) / expr1)
  let expr35 := (Bz * expr28)
  let expr36 := (momz / rho)
  let expr37 := ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz)))
  let expr38 := (energy + ((expr6 * (energy - (((1 / 2 : Real) * ((expr7 / rho) + (expr4 / rho) + (expr8 / rho))) +
    expr37))) + expr37))
  let expr39 := (By * expr9)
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
        d_psi := 0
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
        d_psi := 0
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
        d_energy := expr24
        d_psi := expr25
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
        d_psi := 0
      }
    flux_Bx :=
      {
        d_rho := ((Bx * expr26) - (By * expr27))
        d_momx := expr30
        d_momy := expr31
        d_momz := 0
        d_Bx := expr32
        d_By := (-1 * expr33)
        d_Bz := 0
        d_energy := 0
        d_psi := 0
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
        d_psi := 1
      }
    flux_Bz :=
      {
        d_rho := ((Bz * expr26) - (By * expr34))
        d_momx := 0
        d_momy := expr35
        d_momz := expr30
        d_Bx := 0
        d_By := (-1 * expr36)
        d_Bz := expr32
        d_energy := 0
        d_psi := 0
      }
    flux_energy :=
      {
        d_rho := (((expr11 * expr32) + (expr38 * expr26)) - (By * ((Bx * expr27) + (By * expr26) + (Bz * expr34))))
        d_momx := ((expr12 * expr32) - (By * (expr31 + 0 + 0)))
        d_momy := (((expr14 * expr32) + (expr38 * expr28)) - (By * (0 + expr29 + 0)))
        d_momz := ((expr15 * expr32) - (By * (0 + 0 + expr35)))
        d_Bx := ((expr17 * expr32) - (By * (expr33 + 0 + 0)))
        d_By := ((expr20 * expr32) - (((Bx * expr33) + (By * expr32) + (Bz * expr36)) + (By * (0 + expr32 + 0))))
        d_Bz := ((expr22 * expr32) - (By * (0 + 0 + expr36)))
        d_energy := (((1 + expr24) * expr32) - expr39)
        d_psi := ((expr25 * expr32) - expr39)
      }
    flux_psi :=
      {
        d_rho := 0
        d_momx := 0
        d_momy := 0
        d_momz := 0
        d_Bx := 0
        d_By := (ch * ch)
        d_Bz := 0
        d_energy := 0
        d_psi := 0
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
  lambda9 : Real

structure FluxJacobianEigendecomposition2D where
  xFluxJacobianEigen : FluxJacobianEigen
  yFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi
  let expr1 := (-(ch))
  let expr2 := (momx / rho)
  let expr3 := (Bx * Bx)
  let expr4 := (By * By)
  let expr5 := (expr3 + expr4 + (Bz * Bz))
  let expr6 := ((Real.sqrt expr5) / (Real.sqrt rho))
  let expr7 := (expr6 * expr6)
  let expr8 := (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * expr5))))) / rho))
  let expr9 := (expr8 * expr8)
  let expr10 := (expr7 + expr9)
  let expr11 := (expr10 * expr10)
  let expr12 := (Real.sqrt (expr3 / rho))
  let expr13 := (Real.sqrt (expr11 - (4 * expr12 * expr12 * expr8 * expr8)))
  let expr14 := (Real.sqrt ((1 / 2 : Real) * (expr7 + expr9 + expr13)))
  let expr15 := (Real.sqrt ((1 / 2 : Real) * (expr10 - expr13)))
  let expr16 := (momy / rho)
  let expr17 := (Real.sqrt (expr4 / rho))
  let expr18 := (Real.sqrt (expr11 - (4 * expr17 * expr17 * expr8 * expr8)))
  let expr19 := (Real.sqrt ((1 / 2 : Real) * (expr7 + expr9 + expr18)))
  let expr20 := (Real.sqrt ((1 / 2 : Real) * (expr10 - expr18)))
  {
    lambda1 := expr1
    lambda2 := (expr2 - expr14)
    lambda3 := (expr2 - expr15)
    lambda4 := (expr2 - expr12)
    lambda5 := expr2
    lambda6 := (expr2 + expr12)
    lambda7 := (expr2 + expr15)
    lambda8 := (expr2 + expr14)
    lambda9 := ch
  }

noncomputable def yFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi
  let expr1 := (-(ch))
  let expr2 := (momx / rho)
  let expr3 := (Bx * Bx)
  let expr4 := (By * By)
  let expr5 := (expr3 + expr4 + (Bz * Bz))
  let expr6 := ((Real.sqrt expr5) / (Real.sqrt rho))
  let expr7 := (expr6 * expr6)
  let expr8 := (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * expr5))))) / rho))
  let expr9 := (expr8 * expr8)
  let expr10 := (expr7 + expr9)
  let expr11 := (expr10 * expr10)
  let expr12 := (Real.sqrt (expr3 / rho))
  let expr13 := (Real.sqrt (expr11 - (4 * expr12 * expr12 * expr8 * expr8)))
  let expr14 := (Real.sqrt ((1 / 2 : Real) * (expr7 + expr9 + expr13)))
  let expr15 := (Real.sqrt ((1 / 2 : Real) * (expr10 - expr13)))
  let expr16 := (momy / rho)
  let expr17 := (Real.sqrt (expr4 / rho))
  let expr18 := (Real.sqrt (expr11 - (4 * expr17 * expr17 * expr8 * expr8)))
  let expr19 := (Real.sqrt ((1 / 2 : Real) * (expr7 + expr9 + expr18)))
  let expr20 := (Real.sqrt ((1 / 2 : Real) * (expr10 - expr18)))
  {
    lambda1 := expr1
    lambda2 := (expr16 - expr19)
    lambda3 := (expr16 - expr20)
    lambda4 := (expr16 - expr17)
    lambda5 := expr16
    lambda6 := (expr16 + expr17)
    lambda7 := (expr16 + expr20)
    lambda8 := (expr16 + expr19)
    lambda9 := ch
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
    (∃ r8 : Real, r8 = (xFluxJacobianEigenExprs C P U).lambda8) ∧
    (∃ r9 : Real, r9 = (xFluxJacobianEigenExprs C P U).lambda9) := by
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
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda8, rfl⟩
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda9, rfl⟩

theorem yHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (yFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (yFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (yFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (yFluxJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (yFluxJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (yFluxJacobianEigenExprs C P U).lambda6) ∧
    (∃ r7 : Real, r7 = (yFluxJacobianEigenExprs C P U).lambda7) ∧
    (∃ r8 : Real, r8 = (yFluxJacobianEigenExprs C P U).lambda8) ∧
    (∃ r9 : Real, r9 = (yFluxJacobianEigenExprs C P U).lambda9) := by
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
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda8, rfl⟩
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda9, rfl⟩

theorem xWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (xWaveSpeedExprs C P U).mu1) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (xWaveSpeedExprs C P U).mu2) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (xWaveSpeedExprs C P U).mu3) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (xWaveSpeedExprs C P U).mu4) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (xWaveSpeedExprs C P U).mu5) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (xWaveSpeedExprs C P U).mu6) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda6)) ∧
    ((abs (xWaveSpeedExprs C P U).mu7) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda7)) ∧
    ((abs (xWaveSpeedExprs C P U).mu8) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda8)) ∧
    ((abs (xWaveSpeedExprs C P U).mu9) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda9)) := by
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
    ((abs (yWaveSpeedExprs C P U).mu8) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda8)) ∧
    ((abs (yWaveSpeedExprs C P U).mu9) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda9)) := by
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
  psi_x : Real
  rho_y : Real
  momx_y : Real
  momy_y : Real
  momz_y : Real
  Bx_y : Real
  By_y : Real
  Bz_y : Real
  energy_y : Real
  psi_y : Real

structure DiffusiveFlux where
  diffusive_flux_rho : Real
  diffusive_flux_momx : Real
  diffusive_flux_momy : Real
  diffusive_flux_momz : Real
  diffusive_flux_Bx : Real
  diffusive_flux_By : Real
  diffusive_flux_Bz : Real
  diffusive_flux_energy : Real
  diffusive_flux_psi : Real

structure DiffusiveFluxes2D where
  xDiffusiveFlux : DiffusiveFlux
  yDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi
  let rho_x := DU.rho_x
  let momx_x := DU.momx_x
  let momy_x := DU.momy_x
  let momz_x := DU.momz_x
  let Bx_x := DU.Bx_x
  let By_x := DU.By_x
  let Bz_x := DU.Bz_x
  let energy_x := DU.energy_x
  let psi_x := DU.psi_x
  let rho_y := DU.rho_y
  let momx_y := DU.momx_y
  let momy_y := DU.momy_y
  let momz_y := DU.momz_y
  let Bx_y := DU.Bx_y
  let By_y := DU.By_y
  let Bz_y := DU.Bz_y
  let energy_y := DU.energy_y
  let psi_y := DU.psi_y

  {
    diffusive_flux_rho := 0
    diffusive_flux_momx := 0
    diffusive_flux_momy := 0
    diffusive_flux_momz := 0
    diffusive_flux_Bx := 0
    diffusive_flux_By := 0
    diffusive_flux_Bz := 0
    diffusive_flux_energy := 0
    diffusive_flux_psi := 0
  }

noncomputable def yDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi
  let rho_x := DU.rho_x
  let momx_x := DU.momx_x
  let momy_x := DU.momy_x
  let momz_x := DU.momz_x
  let Bx_x := DU.Bx_x
  let By_x := DU.By_x
  let Bz_x := DU.Bz_x
  let energy_x := DU.energy_x
  let psi_x := DU.psi_x
  let rho_y := DU.rho_y
  let momx_y := DU.momx_y
  let momy_y := DU.momy_y
  let momz_y := DU.momz_y
  let Bx_y := DU.Bx_y
  let By_y := DU.By_y
  let Bz_y := DU.Bz_y
  let energy_y := DU.energy_y
  let psi_y := DU.psi_y

  {
    diffusive_flux_rho := 0
    diffusive_flux_momx := 0
    diffusive_flux_momy := 0
    diffusive_flux_momz := 0
    diffusive_flux_Bx := 0
    diffusive_flux_By := 0
    diffusive_flux_Bz := 0
    diffusive_flux_energy := 0
    diffusive_flux_psi := 0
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
        psi_x := 0
        rho_y := 0
        momx_y := 0
        momy_y := 0
        momz_y := 0
        Bx_y := 0
        By_y := 0
        Bz_y := 0
        energy_y := 0
        psi_y := 0
      }
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_rho) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_momx) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_momy) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_momz) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_energy) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_psi) = 0 := by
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
        psi_x := 0
        rho_y := 0
        momx_y := 0
        momy_y := 0
        momz_y := 0
        Bx_y := 0
        By_y := 0
        Bz_y := 0
        energy_y := 0
        psi_y := 0
      }
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_rho) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_momx) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_momy) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_momz) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_energy) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_psi) = 0 := by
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
  source_psi : Real

noncomputable def SourceExprs (C : Coordinates) (P : Parameters) (U : State) : Source :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi

  {
    source_rho := 0
    source_momx := 0
    source_momy := 0
    source_momz := 0
    source_Bx := 0
    source_By := 0
    source_Bz := 0
    source_energy := 0
    source_psi := (-((((ch * ch) / (cp * cp)) * psi)))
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
  mu9 : Real

noncomputable def SourceSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : SourceSpeed :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi

  {
    mu1 := 0
    mu2 := 0
    mu3 := 0
    mu4 := 0
    mu5 := 0
    mu6 := 0
    mu7 := 0
    mu8 := 0
    mu9 := (-(((ch * ch) / (cp * cp))))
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
  source_psi : StateGradient

noncomputable def SourceJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobian :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi
  let expr1 := (-(0))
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
        d_psi := 0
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
        d_psi := 0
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
        d_psi := 0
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
        d_psi := 0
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
        d_psi := 0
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
        d_psi := 0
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
        d_psi := 0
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
        d_psi := 0
      }
    source_psi :=
      {
        d_rho := expr1
        d_momx := expr1
        d_momy := expr1
        d_momz := expr1
        d_Bx := expr1
        d_By := expr1
        d_Bz := expr1
        d_energy := expr1
        d_psi := (-(((ch * ch) / (cp * cp))))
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
  lambda9 : Real

noncomputable def SourceJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobianEigen :=
  let x := C.x
  let y := C.y
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  let rho := U.rho
  let momx := U.momx
  let momy := U.momy
  let momz := U.momz
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let energy := U.energy
  let psi := U.psi

  {
    lambda1 := 0
    lambda2 := 0
    lambda3 := 0
    lambda4 := 0
    lambda5 := 0
    lambda6 := 0
    lambda7 := 0
    lambda8 := 0
    lambda9 := (-(((ch * ch) / (cp * cp))))
  }

theorem SourceHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (SourceJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (SourceJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (SourceJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (SourceJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (SourceJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (SourceJacobianEigenExprs C P U).lambda6) ∧
    (∃ r7 : Real, r7 = (SourceJacobianEigenExprs C P U).lambda7) ∧
    (∃ r8 : Real, r8 = (SourceJacobianEigenExprs C P U).lambda8) ∧
    (∃ r9 : Real, r9 = (SourceJacobianEigenExprs C P U).lambda9) := by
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
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda7, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda8, rfl⟩
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda9, rfl⟩

theorem SourceStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (SourceSpeedExprs C P U).mu1) ≥ (abs (SourceJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (SourceSpeedExprs C P U).mu2) ≥ (abs (SourceJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (SourceSpeedExprs C P U).mu3) ≥ (abs (SourceJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (SourceSpeedExprs C P U).mu4) ≥ (abs (SourceJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (SourceSpeedExprs C P U).mu5) ≥ (abs (SourceJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (SourceSpeedExprs C P U).mu6) ≥ (abs (SourceJacobianEigenExprs C P U).lambda6)) ∧
    ((abs (SourceSpeedExprs C P U).mu7) ≥ (abs (SourceJacobianEigenExprs C P U).lambda7)) ∧
    ((abs (SourceSpeedExprs C P U).mu8) ≥ (abs (SourceJacobianEigenExprs C P U).lambda8)) ∧
    ((abs (SourceSpeedExprs C P U).mu9) ≥ (abs (SourceJacobianEigenExprs C P U).lambda9)) := by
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
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf

end hyperbolic_ideal_mhd_2d

namespace hyperbolic_ideal_mhd_2d_hll

open hyperbolic_ideal_mhd_2d

structure Wave where
  wave_rho : Real
  wave_momx : Real
  wave_momy : Real
  wave_momz : Real
  wave_Bx : Real
  wave_By : Real
  wave_Bz : Real
  wave_energy : Real
  wave_psi : Real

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
  let psi_L := UL.psi
  let psi_R := UR.psi
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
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
  let expr54 := (psi_R - psi_L)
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
  let expr77 := ((1 / 2 : Real) * expr54)
  let expr78 := (ch * ch)
  let expr79 := ((((1 / 2 : Real) * (expr38 * expr54)) - ((expr78 * Bx_R) - (expr78 * Bx_L))) / expr40)
  let expr80 := (Real.sqrt (expr5 / rho_L))
  let expr81 := (Real.sqrt ((1 / 2 : Real) * (expr8 + expr15 + (Real.sqrt (expr17 - (4 * expr80 * expr80 * expr14 *
    expr14))))))
  let expr82 := (Real.sqrt (expr22 / rho_R))
  let expr83 := (Real.sqrt ((1 / 2 : Real) * (expr25 + expr31 + (Real.sqrt (expr33 - (4 * expr82 * expr82 * expr30 *
    expr30))))))
  let expr84 := (min (expr62 - expr81) (expr59 - expr83))
  let expr85 := (max (expr62 + expr81) (expr59 + expr83))
  let expr86 := (expr84 + expr85)
  let expr87 := (expr85 - expr84)
  let expr88 := ((((1 / 2 : Real) * (expr86 * expr1)) - expr46) / expr87)
  let expr89 := ((((1 / 2 : Real) * (expr86 * expr39)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L *
    momx_L) / rho_L) - (By_L * Bx_L)))) / expr87)
  let expr90 := ((((1 / 2 : Real) * (expr86 * expr46)) - (((expr27 + expr43) - expr22) - ((expr11 + expr44) - expr5))) /
    expr87)
  let expr91 := ((((1 / 2 : Real) * (expr86 * expr49)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L *
    momz_L) / rho_L) - (By_L * Bz_L)))) / expr87)
  let expr92 := ((((1 / 2 : Real) * (expr86 * expr52)) - ((expr60 - expr58) - (expr63 - expr61))) / expr87)
  let expr93 := ((((1 / 2 : Real) * (expr86 * expr56)) - expr54) / expr87)
  let expr94 := ((((1 / 2 : Real) * (expr86 * expr65)) - (((Bz_R * expr59) - (By_R * expr67)) - ((Bz_L * expr62) - (By_L
    * expr68)))) / expr87)
  let expr95 := ((((1 / 2 : Real) * (expr86 * expr70)) - (((expr72 * expr59) - (By_R * expr73)) - ((expr74 * expr62) -
    (By_L * expr75)))) / expr87)
  let expr96 := ((((1 / 2 : Real) * (expr86 * expr54)) - ((expr78 * By_R) - (expr78 * By_L))) / expr87)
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
        wave_psi := (expr77 + expr79)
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
        wave_psi := (expr77 - expr79)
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
  let psi_L := UL.psi
  let psi_R := UR.psi
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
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
  let expr54 := (psi_R - psi_L)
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
  let expr77 := ((1 / 2 : Real) * expr54)
  let expr78 := (ch * ch)
  let expr79 := ((((1 / 2 : Real) * (expr38 * expr54)) - ((expr78 * Bx_R) - (expr78 * Bx_L))) / expr40)
  let expr80 := (Real.sqrt (expr5 / rho_L))
  let expr81 := (Real.sqrt ((1 / 2 : Real) * (expr8 + expr15 + (Real.sqrt (expr17 - (4 * expr80 * expr80 * expr14 *
    expr14))))))
  let expr82 := (Real.sqrt (expr22 / rho_R))
  let expr83 := (Real.sqrt ((1 / 2 : Real) * (expr25 + expr31 + (Real.sqrt (expr33 - (4 * expr82 * expr82 * expr30 *
    expr30))))))
  let expr84 := (min (expr62 - expr81) (expr59 - expr83))
  let expr85 := (max (expr62 + expr81) (expr59 + expr83))
  let expr86 := (expr84 + expr85)
  let expr87 := (expr85 - expr84)
  let expr88 := ((((1 / 2 : Real) * (expr86 * expr1)) - expr46) / expr87)
  let expr89 := ((((1 / 2 : Real) * (expr86 * expr39)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L *
    momx_L) / rho_L) - (By_L * Bx_L)))) / expr87)
  let expr90 := ((((1 / 2 : Real) * (expr86 * expr46)) - (((expr27 + expr43) - expr22) - ((expr11 + expr44) - expr5))) /
    expr87)
  let expr91 := ((((1 / 2 : Real) * (expr86 * expr49)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L *
    momz_L) / rho_L) - (By_L * Bz_L)))) / expr87)
  let expr92 := ((((1 / 2 : Real) * (expr86 * expr52)) - ((expr60 - expr58) - (expr63 - expr61))) / expr87)
  let expr93 := ((((1 / 2 : Real) * (expr86 * expr56)) - expr54) / expr87)
  let expr94 := ((((1 / 2 : Real) * (expr86 * expr65)) - (((Bz_R * expr59) - (By_R * expr67)) - ((Bz_L * expr62) - (By_L
    * expr68)))) / expr87)
  let expr95 := ((((1 / 2 : Real) * (expr86 * expr70)) - (((expr72 * expr59) - (By_R * expr73)) - ((expr74 * expr62) -
    (By_L * expr75)))) / expr87)
  let expr96 := ((((1 / 2 : Real) * (expr86 * expr54)) - ((expr78 * By_R) - (expr78 * By_L))) / expr87)
  {
    wave1 :=
      {
        wave_rho := (expr2 + expr88)
        wave_momx := (expr42 + expr89)
        wave_momy := (expr47 + expr90)
        wave_momz := (expr50 + expr91)
        wave_Bx := (expr53 + expr92)
        wave_By := (expr57 + expr93)
        wave_Bz := (expr66 + expr94)
        wave_energy := (expr71 + expr95)
        wave_psi := (expr77 + expr96)
      }
    wave2 :=
      {
        wave_rho := (expr2 - expr88)
        wave_momx := (expr42 - expr89)
        wave_momy := (expr47 - expr90)
        wave_momz := (expr50 - expr91)
        wave_Bx := (expr53 - expr92)
        wave_By := (expr57 - expr93)
        wave_Bz := (expr66 - expr94)
        wave_energy := (expr71 - expr95)
        wave_psi := (expr77 - expr96)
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
    ((xWaveFamilyExprs C C U U P).wave2.wave_energy) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_psi) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_psi) = 0 := by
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
    ((yWaveFamilyExprs C C U U P).wave2.wave_energy) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_psi) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_psi) = 0 := by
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
  jump_psi : Real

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
  let psi_L := UL.psi
  let psi_R := UR.psi
  {
    jump_rho := rho_R - rho_L
    jump_momx := momx_R - momx_L
    jump_momy := momy_R - momy_L
    jump_momz := momz_R - momz_L
    jump_Bx := Bx_R - Bx_L
    jump_By := By_R - By_L
    jump_Bz := Bz_R - Bz_L
    jump_energy := energy_R - energy_L
    jump_psi := psi_R - psi_L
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
  let psi_L := UL.psi
  let psi_R := UR.psi
  {
    jump_rho := rho_R - rho_L
    jump_momx := momx_R - momx_L
    jump_momy := momy_R - momy_L
    jump_momz := momz_R - momz_L
    jump_Bx := Bx_R - Bx_L
    jump_By := By_R - By_L
    jump_Bz := Bz_R - Bz_L
    jump_energy := energy_R - energy_L
    jump_psi := psi_R - psi_L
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
  wave_sum_psi : Real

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
    wave_sum_psi := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi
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
    wave_sum_psi := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_psi + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_psi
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
    ((xStateJumpExprs UL UR).jump_energy = (xWaveSumExprs CL CR UL UR P).wave_sum_energy) ∧
    ((xStateJumpExprs UL UR).jump_psi = (xWaveSumExprs CL CR UL UR P).wave_sum_psi) := by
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
    ((yStateJumpExprs UL UR).jump_energy = (yWaveSumExprs CL CR UL UR P).wave_sum_energy) ∧
    ((yStateJumpExprs UL UR).jump_psi = (yWaveSumExprs CL CR UL UR P).wave_sum_psi) := by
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
  let psi_L := UL.psi
  let psi_R := UR.psi
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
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
  let psi_L := UL.psi
  let psi_R := UR.psi
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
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
  fluctuation_psi : Real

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

    fluctuation_psi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_psi := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_psi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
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

    fluctuation_psi := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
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
    ((xLeftFluctuationExprs C C U U P).fluctuation_energy) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_psi) = 0 := by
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
    ((yLeftFluctuationExprs C C U U P).fluctuation_energy) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_psi) = 0 := by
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
    ((xRightFluctuationExprs C C U U P).fluctuation_energy) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_psi) = 0 := by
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
    ((yRightFluctuationExprs C C U U P).fluctuation_energy) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_psi) = 0 := by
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
  flux_jump_psi : Real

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
    flux_jump_psi := (xFluxExprs CR P UR).flux_psi - (xFluxExprs CL P UL).flux_psi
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
    flux_jump_psi := (yFluxExprs CR P UR).flux_psi - (yFluxExprs CL P UL).flux_psi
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
  fluctuation_sum_psi : Real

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
    fluctuation_sum_psi := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_psi + (xRightFluctuationExprs CL CR UL UR P).fluctuation_psi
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
    fluctuation_sum_psi := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_psi + (yRightFluctuationExprs CL CR UL UR P).fluctuation_psi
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
      let psi_L := UL.psi
      let psi_R := UR.psi
      let gas_gamma := P.gas_gamma
      let ch := P.ch
      let cp := P.cp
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
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_energy = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_energy) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_psi = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi) := by 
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
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_energy
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_energy * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_energy * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_energy _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_energy :=
                  (fluctuationSum _ _).symm
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_psi
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_psi _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi :=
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
      let psi_L := UL.psi
      let psi_R := UR.psi
      let gas_gamma := P.gas_gamma
      let ch := P.ch
      let cp := P.cp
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
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_energy = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_energy) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_psi = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi) := by 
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
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_energy
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_energy * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_energy * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_energy _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_energy :=
                  (fluctuationSum _ _).symm
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_psi
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_psi _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi :=
                  (fluctuationSum _ _).symm

end hyperbolic_ideal_mhd_2d_hll

namespace hyperbolic_ideal_mhd_2d_minmod

open hyperbolic_ideal_mhd_2d

structure Reconstruction where
  reconstruction_rho : Real
  reconstruction_momx : Real
  reconstruction_momy : Real
  reconstruction_momz : Real
  reconstruction_Bx : Real
  reconstruction_By : Real
  reconstruction_Bz : Real
  reconstruction_energy : Real
  reconstruction_psi : Real

structure Reconstruction2D where
  xReconstruction : Reconstruction
  yReconstruction : Reconstruction

noncomputable def xLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let rho_L := UL.rho
  let rho := U.rho
  let rho_R := UR.rho
  let momx_L := UL.momx
  let momx := U.momx
  let momx_R := UR.momx
  let momy_L := UL.momy
  let momy := U.momy
  let momy_R := UR.momy
  let momz_L := UL.momz
  let momz := U.momz
  let momz_R := UR.momz
  let Bx_L := UL.Bx
  let Bx := U.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By := U.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz := U.Bz
  let Bz_R := UR.Bz
  let energy_L := UL.energy
  let energy := U.energy
  let energy_R := UR.energy
  let psi_L := UL.psi
  let psi := U.psi
  let psi_R := UR.psi
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  {
    reconstruction_rho := (rho - ((1 / 2 : Real) * ((max 0 (min (rho - rho_L) (rho_R - rho))) + (min 0 (max (rho -
      rho_L) (rho_R - rho))))))
    reconstruction_momx := (momx - ((1 / 2 : Real) * ((max 0 (min (momx - momx_L) (momx_R - momx))) + (min 0 (max (momx
      - momx_L) (momx_R - momx))))))
    reconstruction_momy := (momy - ((1 / 2 : Real) * ((max 0 (min (momy - momy_L) (momy_R - momy))) + (min 0 (max (momy
      - momy_L) (momy_R - momy))))))
    reconstruction_momz := (momz - ((1 / 2 : Real) * ((max 0 (min (momz - momz_L) (momz_R - momz))) + (min 0 (max (momz
      - momz_L) (momz_R - momz))))))
    reconstruction_Bx := (Bx - ((1 / 2 : Real) * ((max 0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0 (max (Bx - Bx_L) (Bx_R
      - Bx))))))
    reconstruction_By := (By - ((1 / 2 : Real) * ((max 0 (min (By - By_L) (By_R - By))) + (min 0 (max (By - By_L) (By_R
      - By))))))
    reconstruction_Bz := (Bz - ((1 / 2 : Real) * ((max 0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0 (max (Bz - Bz_L) (Bz_R
      - Bz))))))
    reconstruction_energy := (energy - ((1 / 2 : Real) * ((max 0 (min (energy - energy_L) (energy_R - energy))) + (min 0
      (max (energy - energy_L) (energy_R - energy))))))
    reconstruction_psi := (psi - ((1 / 2 : Real) * ((max 0 (min (psi - psi_L) (psi_R - psi))) + (min 0 (max (psi -
      psi_L) (psi_R - psi))))))
  }

noncomputable def yLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let rho_L := UL.rho
  let rho := U.rho
  let rho_R := UR.rho
  let momx_L := UL.momx
  let momx := U.momx
  let momx_R := UR.momx
  let momy_L := UL.momy
  let momy := U.momy
  let momy_R := UR.momy
  let momz_L := UL.momz
  let momz := U.momz
  let momz_R := UR.momz
  let Bx_L := UL.Bx
  let Bx := U.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By := U.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz := U.Bz
  let Bz_R := UR.Bz
  let energy_L := UL.energy
  let energy := U.energy
  let energy_R := UR.energy
  let psi_L := UL.psi
  let psi := U.psi
  let psi_R := UR.psi
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  {
    reconstruction_rho := (rho - ((1 / 2 : Real) * ((max 0 (min (rho - rho_L) (rho_R - rho))) + (min 0 (max (rho -
      rho_L) (rho_R - rho))))))
    reconstruction_momx := (momx - ((1 / 2 : Real) * ((max 0 (min (momx - momx_L) (momx_R - momx))) + (min 0 (max (momx
      - momx_L) (momx_R - momx))))))
    reconstruction_momy := (momy - ((1 / 2 : Real) * ((max 0 (min (momy - momy_L) (momy_R - momy))) + (min 0 (max (momy
      - momy_L) (momy_R - momy))))))
    reconstruction_momz := (momz - ((1 / 2 : Real) * ((max 0 (min (momz - momz_L) (momz_R - momz))) + (min 0 (max (momz
      - momz_L) (momz_R - momz))))))
    reconstruction_Bx := (Bx - ((1 / 2 : Real) * ((max 0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0 (max (Bx - Bx_L) (Bx_R
      - Bx))))))
    reconstruction_By := (By - ((1 / 2 : Real) * ((max 0 (min (By - By_L) (By_R - By))) + (min 0 (max (By - By_L) (By_R
      - By))))))
    reconstruction_Bz := (Bz - ((1 / 2 : Real) * ((max 0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0 (max (Bz - Bz_L) (Bz_R
      - Bz))))))
    reconstruction_energy := (energy - ((1 / 2 : Real) * ((max 0 (min (energy - energy_L) (energy_R - energy))) + (min 0
      (max (energy - energy_L) (energy_R - energy))))))
    reconstruction_psi := (psi - ((1 / 2 : Real) * ((max 0 (min (psi - psi_L) (psi_R - psi))) + (min 0 (max (psi -
      psi_L) (psi_R - psi))))))
  }

noncomputable def xRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let rho_L := UL.rho
  let rho := U.rho
  let rho_R := UR.rho
  let momx_L := UL.momx
  let momx := U.momx
  let momx_R := UR.momx
  let momy_L := UL.momy
  let momy := U.momy
  let momy_R := UR.momy
  let momz_L := UL.momz
  let momz := U.momz
  let momz_R := UR.momz
  let Bx_L := UL.Bx
  let Bx := U.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By := U.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz := U.Bz
  let Bz_R := UR.Bz
  let energy_L := UL.energy
  let energy := U.energy
  let energy_R := UR.energy
  let psi_L := UL.psi
  let psi := U.psi
  let psi_R := UR.psi
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  {
    reconstruction_rho := (rho + ((1 / 2 : Real) * ((max 0 (min (rho - rho_L) (rho_R - rho))) + (min 0 (max (rho -
      rho_L) (rho_R - rho))))))
    reconstruction_momx := (momx + ((1 / 2 : Real) * ((max 0 (min (momx - momx_L) (momx_R - momx))) + (min 0 (max (momx
      - momx_L) (momx_R - momx))))))
    reconstruction_momy := (momy + ((1 / 2 : Real) * ((max 0 (min (momy - momy_L) (momy_R - momy))) + (min 0 (max (momy
      - momy_L) (momy_R - momy))))))
    reconstruction_momz := (momz + ((1 / 2 : Real) * ((max 0 (min (momz - momz_L) (momz_R - momz))) + (min 0 (max (momz
      - momz_L) (momz_R - momz))))))
    reconstruction_Bx := (Bx + ((1 / 2 : Real) * ((max 0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0 (max (Bx - Bx_L) (Bx_R
      - Bx))))))
    reconstruction_By := (By + ((1 / 2 : Real) * ((max 0 (min (By - By_L) (By_R - By))) + (min 0 (max (By - By_L) (By_R
      - By))))))
    reconstruction_Bz := (Bz + ((1 / 2 : Real) * ((max 0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0 (max (Bz - Bz_L) (Bz_R
      - Bz))))))
    reconstruction_energy := (energy + ((1 / 2 : Real) * ((max 0 (min (energy - energy_L) (energy_R - energy))) + (min 0
      (max (energy - energy_L) (energy_R - energy))))))
    reconstruction_psi := (psi + ((1 / 2 : Real) * ((max 0 (min (psi - psi_L) (psi_R - psi))) + (min 0 (max (psi -
      psi_L) (psi_R - psi))))))
  }

noncomputable def yRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let rho_L := UL.rho
  let rho := U.rho
  let rho_R := UR.rho
  let momx_L := UL.momx
  let momx := U.momx
  let momx_R := UR.momx
  let momy_L := UL.momy
  let momy := U.momy
  let momy_R := UR.momy
  let momz_L := UL.momz
  let momz := U.momz
  let momz_R := UR.momz
  let Bx_L := UL.Bx
  let Bx := U.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By := U.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz := U.Bz
  let Bz_R := UR.Bz
  let energy_L := UL.energy
  let energy := U.energy
  let energy_R := UR.energy
  let psi_L := UL.psi
  let psi := U.psi
  let psi_R := UR.psi
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
  {
    reconstruction_rho := (rho + ((1 / 2 : Real) * ((max 0 (min (rho - rho_L) (rho_R - rho))) + (min 0 (max (rho -
      rho_L) (rho_R - rho))))))
    reconstruction_momx := (momx + ((1 / 2 : Real) * ((max 0 (min (momx - momx_L) (momx_R - momx))) + (min 0 (max (momx
      - momx_L) (momx_R - momx))))))
    reconstruction_momy := (momy + ((1 / 2 : Real) * ((max 0 (min (momy - momy_L) (momy_R - momy))) + (min 0 (max (momy
      - momy_L) (momy_R - momy))))))
    reconstruction_momz := (momz + ((1 / 2 : Real) * ((max 0 (min (momz - momz_L) (momz_R - momz))) + (min 0 (max (momz
      - momz_L) (momz_R - momz))))))
    reconstruction_Bx := (Bx + ((1 / 2 : Real) * ((max 0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0 (max (Bx - Bx_L) (Bx_R
      - Bx))))))
    reconstruction_By := (By + ((1 / 2 : Real) * ((max 0 (min (By - By_L) (By_R - By))) + (min 0 (max (By - By_L) (By_R
      - By))))))
    reconstruction_Bz := (Bz + ((1 / 2 : Real) * ((max 0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0 (max (Bz - Bz_L) (Bz_R
      - Bz))))))
    reconstruction_energy := (energy + ((1 / 2 : Real) * ((max 0 (min (energy - energy_L) (energy_R - energy))) + (min 0
      (max (energy - energy_L) (energy_R - energy))))))
    reconstruction_psi := (psi + ((1 / 2 : Real) * ((max 0 (min (psi - psi_L) (psi_R - psi))) + (min 0 (max (psi -
      psi_L) (psi_R - psi))))))
  }

noncomputable def leftReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction2D :=
  {
    xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P
    yReconstruction := yLeftReconstructionExprs CL C CR UL U UR P
  }

noncomputable def rightReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction2D :=
  {
    xReconstruction := xRightReconstructionExprs CL C CR UL U UR P
    yReconstruction := yRightReconstructionExprs CL C CR UL U UR P
  }

theorem xLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_rho) = U.rho ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_momx) = U.momx ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_momy) = U.momy ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_momz) = U.momz ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_energy) = U.energy ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_psi) = U.psi := by
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp

theorem yLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_rho) = U.rho ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_momx) = U.momx ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_momy) = U.momy ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_momz) = U.momz ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_energy) = U.energy ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_psi) = U.psi := by
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp

theorem xRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightReconstructionExprs C C C U U U P).reconstruction_rho) = U.rho ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_momx) = U.momx ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_momy) = U.momy ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_momz) = U.momz ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_energy) = U.energy ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_psi) = U.psi := by
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp

theorem yRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightReconstructionExprs C C C U U U P).reconstruction_rho) = U.rho ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_momx) = U.momx ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_momy) = U.momy ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_momz) = U.momz ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_energy) = U.energy ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_psi) = U.psi := by
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp

theorem xLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        rho := U.rho - D
        momx := U.momx - D
        momy := U.momy - D
        momz := U.momz - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
        energy := U.energy - D
        psi := U.psi - D
      }
    let UR : State :=
      {
        rho := U.rho + D
        momx := U.momx + D
        momy := U.momy + D
        momz := U.momz + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
        energy := U.energy + D
        psi := U.psi + D
      }
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_rho) = U.rho - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_momx) = U.momx - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_momy) = U.momy - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_momz) = U.momz - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_energy) = U.energy - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = U.psi - ((1 / 2 : Real) * D) := by
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp

theorem yLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        rho := U.rho - D
        momx := U.momx - D
        momy := U.momy - D
        momz := U.momz - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
        energy := U.energy - D
        psi := U.psi - D
      }
    let UR : State :=
      {
        rho := U.rho + D
        momx := U.momx + D
        momy := U.momy + D
        momz := U.momz + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
        energy := U.energy + D
        psi := U.psi + D
      }
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_rho) = U.rho - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_momx) = U.momx - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_momy) = U.momy - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_momz) = U.momz - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_energy) = U.energy - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = U.psi - ((1 / 2 : Real) * D) := by
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [yLeftReconstructionExprs] <;> ring_nf <;> simp

theorem xRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        rho := U.rho - D
        momx := U.momx - D
        momy := U.momy - D
        momz := U.momz - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
        energy := U.energy - D
        psi := U.psi - D
      }
    let UR : State :=
      {
        rho := U.rho + D
        momx := U.momx + D
        momy := U.momy + D
        momz := U.momz + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
        energy := U.energy + D
        psi := U.psi + D
      }
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_rho) = U.rho + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_momx) = U.momx + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_momy) = U.momy + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_momz) = U.momz + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_energy) = U.energy + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = U.psi + ((1 / 2 : Real) * D) := by
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp

theorem yRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        rho := U.rho - D
        momx := U.momx - D
        momy := U.momy - D
        momz := U.momz - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
        energy := U.energy - D
        psi := U.psi - D
      }
    let UR : State :=
      {
        rho := U.rho + D
        momx := U.momx + D
        momy := U.momy + D
        momz := U.momz + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
        energy := U.energy + D
        psi := U.psi + D
      }
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_rho) = U.rho + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_momx) = U.momx + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_momy) = U.momy + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_momz) = U.momz + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_energy) = U.energy + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = U.psi + ((1 / 2 : Real) * D) := by
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [yRightReconstructionExprs] <;> ring_nf <;> simp

theorem xReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_rho) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_rho) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_momx) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_momx) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_momy) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_momy) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_momz) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_momz) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bx) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_By) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bz) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_energy) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_energy) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_psi) := by
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith

theorem yReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_rho) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_rho) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_momx) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_momx) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_momy) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_momy) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_momz) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_momz) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bx) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_By) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bz) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_energy) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_energy) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_psi) := by
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith

end hyperbolic_ideal_mhd_2d_minmod

namespace hyperbolic_ideal_mhd_2d_ssp_rk3

open hyperbolic_ideal_mhd_2d

structure Stage where
  stage_rho : Real
  stage_momx : Real
  stage_momy : Real
  stage_momz : Real
  stage_Bx : Real
  stage_By : Real
  stage_Bz : Real
  stage_energy : Real
  stage_psi : Real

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
  let psi0 := U0.psi
  let psi1 := U1.psi
  let psi2 := U2.psi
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
  let psi0_rhs := U0_RHS.psi
  let psi1_rhs := U1_RHS.psi
  let psi2_rhs := U2_RHS.psi
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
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
        stage_psi := (psi0 + (dt * psi0_rhs))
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
        stage_psi := (((3 / 4 : Real) * psi0) + ((1 / 4 : Real) * (psi1 + (dt * psi1_rhs))))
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
        stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))))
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
  let psi0 := U0.psi
  let psi1 := U1.psi
  let psi2 := U2.psi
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
  let psi0_rhs := U0_RHS.psi
  let psi1_rhs := U1_RHS.psi
  let psi2_rhs := U2_RHS.psi
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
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
        stage_psi := (psi0 + (dt * psi0_rhs))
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
        stage_psi := (((3 / 4 : Real) * psi0) + ((1 / 4 : Real) * (psi1 + (dt * psi1_rhs))))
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
        stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))))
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
  let psi0 := U0.psi
  let psi1 := U1.psi
  let psi2 := U2.psi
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
  let psi0_rhs := U0_RHS.psi
  let psi1_rhs := U1_RHS.psi
  let psi2_rhs := U2_RHS.psi
  let gas_gamma := P.gas_gamma
  let ch := P.ch
  let cp := P.cp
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
        stage_psi := (psi0 + (dt * psi0_rhs))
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
        stage_psi := (((3 / 4 : Real) * psi0) + ((1 / 4 : Real) * (psi1 + (dt * psi1_rhs))))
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
        stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))))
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
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_energy) = U.energy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_psi) = U.psi := by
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
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_energy) = U.energy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_psi) = U.psi := by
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
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_energy) = U.energy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_psi) = U.psi := by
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
        psi := 0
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
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_energy) = U.energy ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_psi) = U.psi := by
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
        psi := 0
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
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_energy) = U.energy ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_psi) = U.psi := by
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
        psi := 0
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
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_energy) = U.energy ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_psi) = U.psi := by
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
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

end hyperbolic_ideal_mhd_2d_ssp_rk3