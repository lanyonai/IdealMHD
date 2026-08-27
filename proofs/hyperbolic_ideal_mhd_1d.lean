import Mathlib

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option maxHeartbeats 1000000

namespace hyperbolic_ideal_mhd_1d

structure Coordinates where
  x : Real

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
  chi : Real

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

structure Fluxes1D where
  xFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let gas_gamma := P.gas_gamma
  let chi := P.chi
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
    flux_rho := momx
    flux_momx := ((((momx * momx) / rho) + (((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) +
      ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz)))))) + ((1
      / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))) - (Bx * Bx))
    flux_momy := (((momx * momy) / rho) - (Bx * By))
    flux_momz := (((momx * momz) / rho) - (Bx * Bz))
    flux_Bx := psi
    flux_By := ((By * (momx / rho)) - (Bx * (momy / rho)))
    flux_Bz := ((Bz * (momx / rho)) - (Bx * (momz / rho)))
    flux_energy := (((energy + (((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy)
      / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz)))))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))) * (momx / rho)) - (Bx * ((Bx * (momx / rho)) + (By * (momy / rho)) + (Bz *
      (momz / rho)))))
    flux_psi := ((chi * chi) * Bx)
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes1D :=
  {
    xFlux := xFluxExprs C P U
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

structure WaveSpeedEstimate1D where
  xWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let gas_gamma := P.gas_gamma
  let chi := P.chi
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
    mu1 := -(chi)
    mu2 := ((momx / rho) - (Real.sqrt ((1 / 2 : Real) * ((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz *
      Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
      (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) /
      rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))) + (Real.sqrt
      ((((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) -
      ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1)
      * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2
      : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy -
      (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz *
      Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
      (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) /
      rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4 *
      ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt
      ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy -
      (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2
      : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx)
      + (By * By) + (Bz * Bz))))))) / rho)))))))))
    mu3 := ((momx / rho) - (Real.sqrt ((1 / 2 : Real) * (((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz *
      Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
      (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) /
      rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) - (Real.sqrt
      ((((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) -
      ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1)
      * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2
      : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy -
      (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz *
      Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
      (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) /
      rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4 *
      ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt
      ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy -
      (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2
      : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx)
      + (By * By) + (Bz * Bz))))))) / rho)))))))))
    mu4 := ((momx / rho) - ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
    mu5 := (momx / rho)
    mu6 := ((momx / rho) + ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
    mu7 := ((momx / rho) + (Real.sqrt ((1 / 2 : Real) * (((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz *
      Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
      (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) /
      rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) - (Real.sqrt
      ((((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) -
      ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1)
      * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2
      : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy -
      (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz *
      Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
      (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) /
      rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4 *
      ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt
      ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy -
      (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2
      : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx)
      + (By * By) + (Bz * Bz))))))) / rho)))))))))
    mu8 := ((momx / rho) + (Real.sqrt ((1 / 2 : Real) * ((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz *
      Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
      (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) /
      rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))) + (Real.sqrt
      ((((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) -
      ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1)
      * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2
      : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy -
      (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz *
      Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
      (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) /
      rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4 *
      ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt
      ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy -
      (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2
      : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx)
      + (By * By) + (Bz * Bz))))))) / rho)))))))))
    mu9 := chi
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate1D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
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

structure FluxJacobians1D where
  xFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let gas_gamma := P.gas_gamma
  let chi := P.chi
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
    flux_rho :=
      {
        d_rho := 0.0
        d_momx := 1
        d_momy := 0.0
        d_momz := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
        d_energy := 0.0
        d_psi := 0.0
      }
    flux_momx :=
      {
        d_rho := (((-1 * (momx * momx)) / (rho * rho)) + (((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (((-1 * (momx *
          momx)) / (rho * rho)) + ((-1 * (momy * momy)) / (rho * rho)) + ((-1 * (momz * momz)) / (rho * rho)))) + ((1 /
          2 : Real) * (0.0 + 0.0 + 0.0))))) + ((1 / 2 : Real) * (0.0 + 0.0 + 0.0))))
        d_momx := (((rho * (momx + momx)) / (rho * rho)) + (((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (((rho * (momx +
          momx)) / (rho * rho)) + 0.0 + 0.0)) + ((1 / 2 : Real) * (0.0 + 0.0 + 0.0))))) + ((1 / 2 : Real) * (0.0 + 0.0 +
          0.0))))
        d_momy := (((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (0.0 + ((rho * (momy + momy)) / (rho * rho)) + 0.0)) +
          ((1 / 2 : Real) * (0.0 + 0.0 + 0.0))))) + ((1 / 2 : Real) * (0.0 + 0.0 + 0.0)))
        d_momz := (((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (0.0 + 0.0 + ((rho * (momz + momz)) / (rho * rho)))) +
          ((1 / 2 : Real) * (0.0 + 0.0 + 0.0))))) + ((1 / 2 : Real) * (0.0 + 0.0 + 0.0)))
        d_Bx := ((((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (0.0 + 0.0 + 0.0)) + ((1 / 2 : Real) * ((Bx + Bx) + 0.0 +
          0.0))))) + ((1 / 2 : Real) * ((Bx + Bx) + 0.0 + 0.0))) - (Bx + Bx))
        d_By := (((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (0.0 + 0.0 + 0.0)) + ((1 / 2 : Real) * (0.0 + (By + By) +
          0.0))))) + ((1 / 2 : Real) * (0.0 + (By + By) + 0.0)))
        d_Bz := (((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (0.0 + 0.0 + 0.0)) + ((1 / 2 : Real) * (0.0 + 0.0 + (Bz +
          Bz)))))) + ((1 / 2 : Real) * (0.0 + 0.0 + (Bz + Bz))))
        d_energy := (((gas_gamma - 1) * (1 - (((1 / 2 : Real) * (0.0 + 0.0 + 0.0)) + ((1 / 2 : Real) * (0.0 + 0.0 +
          0.0))))) + ((1 / 2 : Real) * (0.0 + 0.0 + 0.0)))
        d_psi := (((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (0.0 + 0.0 + 0.0)) + ((1 / 2 : Real) * (0.0 + 0.0 +
          0.0))))) + ((1 / 2 : Real) * (0.0 + 0.0 + 0.0)))
      }
    flux_momy :=
      {
        d_rho := ((-1 * (momx * momy)) / (rho * rho))
        d_momx := ((rho * momy) / (rho * rho))
        d_momy := ((rho * momx) / (rho * rho))
        d_momz := 0.0
        d_Bx := (-1 * By)
        d_By := (-1 * Bx)
        d_Bz := 0.0
        d_energy := 0.0
        d_psi := 0.0
      }
    flux_momz :=
      {
        d_rho := ((-1 * (momx * momz)) / (rho * rho))
        d_momx := ((rho * momz) / (rho * rho))
        d_momy := 0.0
        d_momz := ((rho * momx) / (rho * rho))
        d_Bx := (-1 * Bz)
        d_By := 0.0
        d_Bz := (-1 * Bx)
        d_energy := 0.0
        d_psi := 0.0
      }
    flux_Bx :=
      {
        d_rho := 0.0
        d_momx := 0.0
        d_momy := 0.0
        d_momz := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
        d_energy := 0.0
        d_psi := 1
      }
    flux_By :=
      {
        d_rho := ((By * ((-1 * momx) / (rho * rho))) - (Bx * ((-1 * momy) / (rho * rho))))
        d_momx := (By * (rho / (rho * rho)))
        d_momy := (-1 * (Bx * (rho / (rho * rho))))
        d_momz := 0.0
        d_Bx := (-1 * (momy / rho))
        d_By := (momx / rho)
        d_Bz := 0.0
        d_energy := 0.0
        d_psi := 0.0
      }
    flux_Bz :=
      {
        d_rho := ((Bz * ((-1 * momx) / (rho * rho))) - (Bx * ((-1 * momz) / (rho * rho))))
        d_momx := (Bz * (rho / (rho * rho)))
        d_momy := 0.0
        d_momz := (-1 * (Bx * (rho / (rho * rho))))
        d_Bx := (-1 * (momz / rho))
        d_By := 0.0
        d_Bz := (momx / rho)
        d_energy := 0.0
        d_psi := 0.0
      }
    flux_energy :=
      {
        d_rho := ((((((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (((-1 * (momx * momx)) / (rho * rho)) + ((-1 * (momy *
          momy)) / (rho * rho)) + ((-1 * (momz * momz)) / (rho * rho)))) + ((1 / 2 : Real) * (0.0 + 0.0 + 0.0))))) + ((1
          / 2 : Real) * (0.0 + 0.0 + 0.0))) * (momx / rho)) + ((energy + (((gas_gamma - 1) * (energy - (((1 / 2 : Real)
          * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) +
          (By * By) + (Bz * Bz)))))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))) * ((-1 * momx) / (rho *
          rho)))) - (Bx * ((Bx * ((-1 * momx) / (rho * rho))) + (By * ((-1 * momy) / (rho * rho))) + (Bz * ((-1 * momz)
          / (rho * rho))))))
        d_momx := ((((((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (((rho * (momx + momx)) / (rho * rho)) + 0.0 + 0.0)) +
          ((1 / 2 : Real) * (0.0 + 0.0 + 0.0))))) + ((1 / 2 : Real) * (0.0 + 0.0 + 0.0))) * (momx / rho)) + ((energy +
          (((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
          momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz)))))) + ((1 / 2 : Real) * ((Bx * Bx) +
          (By * By) + (Bz * Bz))))) * (rho / (rho * rho)))) - (Bx * ((Bx * (rho / (rho * rho))) + 0.0 + 0.0)))
        d_momy := (((((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (0.0 + ((rho * (momy + momy)) / (rho * rho)) + 0.0)) +
          ((1 / 2 : Real) * (0.0 + 0.0 + 0.0))))) + ((1 / 2 : Real) * (0.0 + 0.0 + 0.0))) * (momx / rho)) - (Bx * (0.0 +
          (By * (rho / (rho * rho))) + 0.0)))
        d_momz := (((((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (0.0 + 0.0 + ((rho * (momz + momz)) / (rho * rho)))) +
          ((1 / 2 : Real) * (0.0 + 0.0 + 0.0))))) + ((1 / 2 : Real) * (0.0 + 0.0 + 0.0))) * (momx / rho)) - (Bx * (0.0 +
          0.0 + (Bz * (rho / (rho * rho))))))
        d_Bx := (((((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (0.0 + 0.0 + 0.0)) + ((1 / 2 : Real) * ((Bx + Bx) + 0.0 +
          0.0))))) + ((1 / 2 : Real) * ((Bx + Bx) + 0.0 + 0.0))) * (momx / rho)) - (((Bx * (momx / rho)) + (By * (momy /
          rho)) + (Bz * (momz / rho))) + (Bx * ((momx / rho) + 0.0 + 0.0))))
        d_By := (((((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (0.0 + 0.0 + 0.0)) + ((1 / 2 : Real) * (0.0 + (By + By) +
          0.0))))) + ((1 / 2 : Real) * (0.0 + (By + By) + 0.0))) * (momx / rho)) - (Bx * (0.0 + (momy / rho) + 0.0)))
        d_Bz := (((((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (0.0 + 0.0 + 0.0)) + ((1 / 2 : Real) * (0.0 + 0.0 + (Bz +
          Bz)))))) + ((1 / 2 : Real) * (0.0 + 0.0 + (Bz + Bz)))) * (momx / rho)) - (Bx * (0.0 + 0.0 + (momz / rho))))
        d_energy := (((1 + (((gas_gamma - 1) * (1 - (((1 / 2 : Real) * (0.0 + 0.0 + 0.0)) + ((1 / 2 : Real) * (0.0 + 0.0
          + 0.0))))) + ((1 / 2 : Real) * (0.0 + 0.0 + 0.0)))) * (momx / rho)) - (Bx * (0.0 + 0.0 + 0.0)))
        d_psi := (((((gas_gamma - 1) * (-1 * (((1 / 2 : Real) * (0.0 + 0.0 + 0.0)) + ((1 / 2 : Real) * (0.0 + 0.0 +
          0.0))))) + ((1 / 2 : Real) * (0.0 + 0.0 + 0.0))) * (momx / rho)) - (Bx * (0.0 + 0.0 + 0.0)))
      }
    flux_psi :=
      {
        d_rho := 0.0
        d_momx := 0.0
        d_momy := 0.0
        d_momz := 0.0
        d_Bx := (chi * chi)
        d_By := 0.0
        d_Bz := 0.0
        d_energy := 0.0
        d_psi := 0.0
      }
  }

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians1D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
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

structure FluxJacobianEigendecomposition1D where
  xFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let gas_gamma := P.gas_gamma
  let chi := P.chi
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
    lambda1 := -(chi)
    lambda2 := ((momx / rho) - (Real.sqrt ((1 / 2 : Real) * ((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz *
      Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
      (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) /
      rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))) + (Real.sqrt
      ((((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) -
      ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1)
      * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2
      : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy -
      (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz *
      Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
      (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) /
      rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4 *
      ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt
      ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy -
      (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2
      : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx)
      + (By * By) + (Bz * Bz))))))) / rho)))))))))
    lambda3 := ((momx / rho) - (Real.sqrt ((1 / 2 : Real) * (((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz
      * Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt
      rho)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) +
      ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) /
      rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) -
      (Real.sqrt ((((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx /
      rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho)))) + ((Real.sqrt ((gas_gamma *
      ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) /
      rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma
      - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1
      / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By
      * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) /
      (Real.sqrt rho)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) /
      rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz *
      Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) /
      rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz *
      Bz))))))) / rho))))) - (4 * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) *
      ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * (Real.sqrt ((gas_gamma *
      ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) /
      rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma
      - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1
      / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))))
    lambda4 := ((momx / rho) - ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
    lambda5 := (momx / rho)
    lambda6 := ((momx / rho) + ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
    lambda7 := ((momx / rho) + (Real.sqrt ((1 / 2 : Real) * (((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz
      * Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt
      rho)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) +
      ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) /
      rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) -
      (Real.sqrt ((((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx /
      rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho)))) + ((Real.sqrt ((gas_gamma *
      ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) /
      rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma
      - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1
      / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By
      * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) /
      (Real.sqrt rho)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) /
      rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz *
      Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) /
      rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz *
      Bz))))))) / rho))))) - (4 * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) *
      ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * (Real.sqrt ((gas_gamma *
      ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) /
      rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma
      - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1
      / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))))
    lambda8 := ((momx / rho) + (Real.sqrt ((1 / 2 : Real) * ((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz *
      Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
      (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) /
      rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))) + (Real.sqrt
      ((((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) -
      ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1)
      * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2
      : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy -
      (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz *
      Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy *
      momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
      (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) /
      rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4 *
      ((momx / rho) - ((Real.sqrt ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * ((momx / rho) - ((Real.sqrt
      ((Bx * Bx) + (By * By) + (Bz * Bz))) / (Real.sqrt rho))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy -
      (((1 / 2 : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) *
      ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2
      : Real) * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + ((1 / 2 : Real) * ((Bx * Bx)
      + (By * By) + (Bz * Bz))))))) / rho)))))))))
    lambda9 := chi
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition1D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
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
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]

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

structure DiffusiveFluxes1D where
  xDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let gas_gamma := P.gas_gamma
  let chi := P.chi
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
  {
    diffusive_flux_rho := 0.0
    diffusive_flux_momx := 0.0
    diffusive_flux_momy := 0.0
    diffusive_flux_momz := 0.0
    diffusive_flux_Bx := 0.0
    diffusive_flux_By := 0.0
    diffusive_flux_Bz := 0.0
    diffusive_flux_energy := 0.0
    diffusive_flux_psi := 0.0
  }

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes1D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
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
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  . simp only [xDiffusiveFluxExprs]
    norm_num

end hyperbolic_ideal_mhd_1d

namespace hyperbolic_ideal_mhd_1d_lax_friedrichs

open hyperbolic_ideal_mhd_1d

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

structure Waves1D where
  xWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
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
  let chi := P.chi
  {
    wave1 :=
      {
        wave_rho := ((1 / 2 : Real) * ((rho_R - rho_L) - ((momx_R - momx_L) / (max (max (abs ((momx_L / rho_L) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt
          ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L)
          + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs
          ((momx_L / rho_L) + (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) +
          (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L
          * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
          ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L))))))))))) (max (abs ((momx_R / rho_R) - (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R
          - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
          rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R
          / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R /
          rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs ((momx_R / rho_R) + (Real.sqrt ((1 / 2 :
          Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R)
          - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4
          * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))))))))
        wave_momx := ((1 / 2 : Real) * ((momx_R - momx_L) - ((((((momx_R * momx_R) / rho_R) + (((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + ((1 / 2 : Real) * ((Bx_R
          * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))) - (Bx_R * Bx_R)) - ((((momx_L * momx_L) / rho_L) + (((gas_gamma -
          1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))) - (Bx_L * Bx_L))) / (max (max (abs ((momx_L / rho_L) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt
          ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L)
          + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs
          ((momx_L / rho_L) + (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) +
          (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L
          * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
          ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L))))))))))) (max (abs ((momx_R / rho_R) - (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R
          - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
          rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R
          / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R /
          rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs ((momx_R / rho_R) + (Real.sqrt ((1 / 2 :
          Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R)
          - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4
          * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))))))))
        wave_momy := ((1 / 2 : Real) * ((momy_R - momy_L) - (((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L
          * momy_L) / rho_L) - (Bx_L * By_L))) / (max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 : Real) *
          ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1
          / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt
          ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs
          ((momx_R / rho_R) + (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) +
          (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R
          * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)))))))))))))))
        wave_momz := ((1 / 2 : Real) * ((momz_R - momz_L) - (((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L
          * momz_L) / rho_L) - (Bx_L * Bz_L))) / (max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 : Real) *
          ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1
          / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt
          ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs
          ((momx_R / rho_R) + (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) +
          (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R
          * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)))))))))))))))
        wave_Bx := ((1 / 2 : Real) * ((Bx_R - Bx_L) - ((psi_R - psi_L) / (max (max (abs ((momx_L / rho_L) - (Real.sqrt
          ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
          (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
          (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
          momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L
          - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
          rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt
          ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L)
          + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs
          ((momx_L / rho_L) + (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) +
          (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L
          * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
          ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L))))))))))) (max (abs ((momx_R / rho_R) - (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R
          - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
          rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R
          / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R /
          rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs ((momx_R / rho_R) + (Real.sqrt ((1 / 2 :
          Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R)
          - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4
          * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))))))))
        wave_By := ((1 / 2 : Real) * ((By_R - By_L) - ((((By_R * (momx_R / rho_R)) - (Bx_R * (momy_R / rho_R))) - ((By_L
          * (momx_L / rho_L)) - (Bx_L * (momy_L / rho_L)))) / (max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 :
          Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1
          / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt
          ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs
          ((momx_R / rho_R) + (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) +
          (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R
          * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)))))))))))))))
        wave_Bz := ((1 / 2 : Real) * ((Bz_R - Bz_L) - ((((Bz_R * (momx_R / rho_R)) - (Bx_R * (momz_R / rho_R))) - ((Bz_L
          * (momx_L / rho_L)) - (Bx_L * (momz_L / rho_L)))) / (max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 :
          Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1
          / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt
          ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs
          ((momx_R / rho_R) + (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) +
          (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R
          * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)))))))))))))))
        wave_energy := ((1 / 2 : Real) * ((energy_R - energy_L) - (((((energy_R + (((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))))) * (momx_R / rho_R)) - (Bx_R * ((Bx_R * (momx_R / rho_R)) + (By_R * (momy_R / rho_R))
          + (Bz_R * (momz_R / rho_R))))) - (((energy_L + (((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
          momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))) * (momx_L / rho_L)) - (Bx_L * ((Bx_L * (momx_L / rho_L)) + (By_L * (momy_L / rho_L)) + (Bz_L *
          (momz_L / rho_L)))))) / (max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L)
          + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
          (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
          (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
          momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L
          - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
          rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L
          / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L /
          rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
          momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1 / 2 :
          Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt
          ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs
          ((momx_R / rho_R) + (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) +
          (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R
          * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)))))))))))))))
        wave_psi := ((1 / 2 : Real) * ((psi_R - psi_L) - ((((chi * chi) * Bx_R) - ((chi * chi) * Bx_L)) / (max (max (abs
          ((momx_L / rho_L) - (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) +
          (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L
          * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
          ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L
          * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
          * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L /
          rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L /
          rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
          momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L)
          + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L
          - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
          rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) - (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R)
          - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R
          - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
          rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R
          / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R /
          rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs ((momx_R / rho_R) + (Real.sqrt ((1 / 2 :
          Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R)
          - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4
          * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))))))))
      }
    wave2 :=
      {
        wave_rho := ((1 / 2 : Real) * ((rho_R - rho_L) + ((momx_R - momx_L) / (max (max (abs ((momx_L / rho_L) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt
          ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L)
          + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs
          ((momx_L / rho_L) + (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) +
          (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L
          * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
          ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L))))))))))) (max (abs ((momx_R / rho_R) - (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R
          - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
          rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R
          / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R /
          rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs ((momx_R / rho_R) + (Real.sqrt ((1 / 2 :
          Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R)
          - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4
          * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))))))))
        wave_momx := ((1 / 2 : Real) * ((momx_R - momx_L) + ((((((momx_R * momx_R) / rho_R) + (((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + ((1 / 2 : Real) * ((Bx_R
          * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))) - (Bx_R * Bx_R)) - ((((momx_L * momx_L) / rho_L) + (((gas_gamma -
          1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))) - (Bx_L * Bx_L))) / (max (max (abs ((momx_L / rho_L) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt
          ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L)
          + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs
          ((momx_L / rho_L) + (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) +
          (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L
          * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
          ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L))))))))))) (max (abs ((momx_R / rho_R) - (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R
          - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
          rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R
          / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R /
          rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs ((momx_R / rho_R) + (Real.sqrt ((1 / 2 :
          Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R)
          - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4
          * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))))))))
        wave_momy := ((1 / 2 : Real) * ((momy_R - momy_L) + (((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L
          * momy_L) / rho_L) - (Bx_L * By_L))) / (max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 : Real) *
          ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1
          / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt
          ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs
          ((momx_R / rho_R) + (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) +
          (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R
          * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)))))))))))))))
        wave_momz := ((1 / 2 : Real) * ((momz_R - momz_L) + (((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L
          * momz_L) / rho_L) - (Bx_L * Bz_L))) / (max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 : Real) *
          ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1
          / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt
          ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs
          ((momx_R / rho_R) + (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) +
          (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R
          * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)))))))))))))))
        wave_Bx := ((1 / 2 : Real) * ((Bx_R - Bx_L) + ((psi_R - psi_L) / (max (max (abs ((momx_L / rho_L) - (Real.sqrt
          ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
          (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
          (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
          momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L
          - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
          rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt
          ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L)
          + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs
          ((momx_L / rho_L) + (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) +
          (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L
          * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
          ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L))))))))))) (max (abs ((momx_R / rho_R) - (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R
          - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
          rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R
          / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R /
          rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs ((momx_R / rho_R) + (Real.sqrt ((1 / 2 :
          Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R)
          - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4
          * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))))))))
        wave_By := ((1 / 2 : Real) * ((By_R - By_L) + ((((By_R * (momx_R / rho_R)) - (Bx_R * (momy_R / rho_R))) - ((By_L
          * (momx_L / rho_L)) - (Bx_L * (momy_L / rho_L)))) / (max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 :
          Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1
          / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt
          ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs
          ((momx_R / rho_R) + (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) +
          (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R
          * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)))))))))))))))
        wave_Bz := ((1 / 2 : Real) * ((Bz_R - Bz_L) + ((((Bz_R * (momx_R / rho_R)) - (Bx_R * (momz_R / rho_R))) - ((Bz_L
          * (momx_L / rho_L)) - (Bx_L * (momz_L / rho_L)))) / (max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 :
          Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1
          / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt
          ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs
          ((momx_R / rho_R) + (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) +
          (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R
          * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)))))))))))))))
        wave_energy := ((1 / 2 : Real) * ((energy_R - energy_L) + (((((energy_R + (((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))))) * (momx_R / rho_R)) - (Bx_R * ((Bx_R * (momx_R / rho_R)) + (By_R * (momy_R / rho_R))
          + (Bz_R * (momz_R / rho_R))))) - (((energy_L + (((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
          momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))) * (momx_L / rho_L)) - (Bx_L * ((Bx_L * (momx_L / rho_L)) + (By_L * (momy_L / rho_L)) + (Bz_L *
          (momz_L / rho_L)))))) / (max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L)
          + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
          (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
          (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
          momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L
          - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
          rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L
          / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L /
          rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
          momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1 / 2 :
          Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L)
          - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4
          * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
          ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) -
          (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt
          ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) +
          ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs
          ((momx_R / rho_R) + (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) +
          (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R
          * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
          ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)))))))))))))))
        wave_psi := ((1 / 2 : Real) * ((psi_R - psi_L) + ((((chi * chi) * Bx_R) - ((chi * chi) * Bx_L)) / (max (max (abs
          ((momx_L / rho_L) - (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L)
          + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 :
          Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 :
          Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L *
          momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) +
          (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
          rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
          ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L)
          + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) /
          rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L
          * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L *
          By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 /
          2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
          2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
          ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
          ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
          rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L
          * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
          * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
          (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
          ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L)
          / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L /
          rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L /
          rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
          momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
          Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L)
          + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) +
          (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L
          - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
          rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L *
          momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
          Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) - (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R)
          - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R)
          + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
          (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R)
          / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
          (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R
          - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
          rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R
          / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R /
          rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt
          ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R *
          momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
          Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
          momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
          Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs ((momx_R / rho_R) + (Real.sqrt ((1 / 2 :
          Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
          rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 /
          2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 /
          2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R)
          - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
          ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
          * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R)
          + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
          rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) /
          rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) +
          (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R *
          By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 :
          Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
          Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma
          - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R *
          momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4
          * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) *
          (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
          ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R)
          + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
          (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
          ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))))))))
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves1D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_rho) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_rho) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_momx) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_momx) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_momy) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_momy) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_momz) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_momz) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Bx) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bx) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_By) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_By) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Bz) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_energy) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_energy) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_psi) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_psi) = 0.0 := by
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp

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

structure StateJumps1D where
  xStateJump : StateJump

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

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps1D :=
  {
    xStateJump := xStateJumpExprs UL UR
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

structure WaveSums1D where
  xWaveSum : WaveSum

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

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums1D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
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
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds1D where
  xSpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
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
  let chi := P.chi
  {
    speed1 := -((max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L
      * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) +
      (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
      (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
      ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
      ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
      ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))
      + (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
      rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
      ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
      (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
      (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
      ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
      Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) +
      (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
      (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
      ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
      ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
      ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
      rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
      rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))
      * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
      ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
      (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
      (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
      ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1 / 2
      : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))
      * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) +
      ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
      ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
      (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
      (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
      ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt
      ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
      Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
      (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
      rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
      ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L)
      / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))))))
      / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
      rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
      ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
      (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
      (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
      ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
      Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) +
      (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
      (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
      ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
      ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
      ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
      rho_L))))))))))) (max (abs ((momx_R / rho_R) - (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt
      ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
      Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
      (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
      rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
      ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R)
      / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))))
      / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
      (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
      (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
      momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R)
      + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2
      : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
      Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt
      ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
      Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
      (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
      rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
      ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R)
      / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))))
      / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
      rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))
      * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
      ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
      (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
      (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
      ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs ((momx_R / rho_R) + (Real.sqrt ((1 / 2
      : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))
      * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) +
      ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
      ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
      (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
      (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
      ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt
      ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
      Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
      (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
      rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
      ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R)
      / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))))
      / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
      rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
      ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
      (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
      (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
      ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
      Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) +
      (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R -
      (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
      ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma *
      ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
      ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
      rho_R)))))))))))))
    speed2 := (max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
      Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) +
      (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
      (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
      ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
      ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
      ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))
      + (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
      rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
      ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
      (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
      (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
      ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
      Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) +
      (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
      (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
      ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
      ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
      ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
      rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
      rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))
      * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
      ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
      (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
      (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
      ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L) + (Real.sqrt ((1 / 2
      : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))
      * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) +
      ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
      ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
      (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
      (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
      ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt
      ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
      Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
      (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
      rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt
      ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L)
      / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))))))
      / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt
      rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
      ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
      (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) *
      (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) *
      ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
      Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) +
      (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
      (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
      ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
      ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
      ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
      rho_L))))))))))) (max (abs ((momx_R / rho_R) - (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt
      ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
      Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
      (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
      rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
      ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R)
      / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))))
      / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
      (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
      (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
      momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R)
      + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2
      : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 :
      Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt
      ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
      Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
      (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
      rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
      ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R)
      / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))))
      / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
      rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))
      * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
      ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
      (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
      (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
      ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs ((momx_R / rho_R) + (Real.sqrt ((1 / 2
      : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))
      * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) +
      ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
      ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
      (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
      (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
      ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt
      ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
      Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
      (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
      rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt
      ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R)
      / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))))
      / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt
      rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))))
      + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
      ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
      (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
      (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
      ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R *
      Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) +
      (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R -
      (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
      ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma *
      ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
      ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) /
      rho_R))))))))))))
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds1D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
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

structure Fluctuations1D where
  xFluctuation : Fluctuation

noncomputable def xLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_rho := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_rho * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_rho * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_momx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_momx * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_momx * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_momy := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_momy * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_momy * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_momz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_momz * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_momz * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_By := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_energy := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_energy * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_energy * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_psi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def xRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_rho := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_rho * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_rho * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_momx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_momx * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_momx * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_momy := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_momy * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_momy * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_momz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_momz * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_momz * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_By := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_energy := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_energy * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_energy * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_psi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations1D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations1D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
  }

theorem xLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftFluctuationExprs C C U U P).fluctuation_rho) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_momx) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_momy) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_momz) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_By) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_energy) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_psi) = 0.0 := by
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_rho) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_momx) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_momy) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_momz) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bx) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_By) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bz) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_energy) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_psi) = 0.0 := by
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp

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

structure FluxJumps1D where
  xFluxJump : FluxJump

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

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps1D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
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

structure FluctuationSums1D where
  xFluctuationSum : FluctuationSum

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

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums1D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
  }

theorem xFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters)
    (Speed1Nondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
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
      let chi := P.chi
      (-((max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L *
        Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) +
        (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L
        - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L)))
        + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
        ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
        ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
        rho_L))) + (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
        (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
        (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
        momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
        Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
        (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
        ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) -
        ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
        ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma *
        ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
        ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
        ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
        (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
        Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))
        / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
        momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
        Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
        (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
        ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L)
        + (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
        Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))
        / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
        momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
        Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
        (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
        ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L /
        rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L)
        - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
        * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
        ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
        ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
        (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
        Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))
        / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
        momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
        Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
        (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
        ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) -
        ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
        ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma *
        ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
        ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
        ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
        (Bz_L * Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) - (Real.sqrt ((1 / 2 : Real) * ((((momx_R /
        rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R)
        - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
        * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
        ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
        ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
        (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) +
        (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
        Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
        (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
        ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
        (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
        rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R /
        rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R)
        - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
        * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
        ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
        ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
        (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
        Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
        / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
        momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
        Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R -
        (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
        ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs ((momx_R / rho_R)
        + (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
        Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
        / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
        momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
        Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R -
        (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
        ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R /
        rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R)
        - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
        * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
        ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
        ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
        (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
        Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
        / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
        momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
        Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R -
        (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
        ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) -
        ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
        ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma *
        ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
        ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
        ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
        (Bz_R * Bz_R))))))) / rho_R))))))))))))) ≠ 0)))
    (Speed2Nondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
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
      let chi := P.chi
      ((max (max (abs ((momx_L / rho_L) - (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L)
        + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L
        * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1
        / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 /
        2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma *
        ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
        ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
        rho_L))) + (Real.sqrt ((((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
        (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
        (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
        momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
        Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
        (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
        ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) -
        ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
        ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma *
        ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
        ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
        ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
        (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
        Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))
        / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
        momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
        Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
        (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
        ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))) (abs ((momx_L / rho_L)
        + (Real.sqrt ((1 / 2 : Real) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
        Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))
        / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
        momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
        Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
        (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
        ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + (Real.sqrt ((((((momx_L /
        rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L)
        - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma
        * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
        ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
        ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
        (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
        Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) - ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))
        / (Real.sqrt rho_L)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L *
        momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L *
        Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L -
        (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
        ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4 * ((momx_L / rho_L) -
        ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * ((momx_L / rho_L) -
        ((Real.sqrt ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / (Real.sqrt rho_L))) * (Real.sqrt ((gas_gamma *
        ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
        ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_L - (((1 / 2 : Real) * (((momx_L * momx_L) / rho_L) +
        ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : Real) * ((Bx_L * Bx_L) + (By_L * By_L) +
        (Bz_L * Bz_L))))))) / rho_L))))))))))) (max (abs ((momx_R / rho_R) - (Real.sqrt ((1 / 2 : Real) * ((((momx_R /
        rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R)
        - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
        * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
        ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
        ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
        (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) +
        (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
        Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) *
        (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) *
        ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) *
        (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
        rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R /
        rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R)
        - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
        * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
        ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
        ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
        (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
        Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
        / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
        momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
        Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R -
        (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
        ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))))))))) (abs ((momx_R / rho_R)
        + (Real.sqrt ((1 / 2 : Real) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
        Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
        / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
        momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
        Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R -
        (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
        ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))) + (Real.sqrt ((((((momx_R /
        rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R)
        - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma
        * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
        ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
        ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
        (Bz_R * Bz_R))))))) / rho_R)))) * ((((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
        Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) - ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
        / (Real.sqrt rho_R)))) + ((Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R *
        momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R *
        Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R -
        (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
        ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4 * ((momx_R / rho_R) -
        ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * ((momx_R / rho_R) -
        ((Real.sqrt ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / (Real.sqrt rho_R))) * (Real.sqrt ((gas_gamma *
        ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) +
        ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))
        * (Real.sqrt ((gas_gamma * ((gas_gamma - 1) * (energy_R - (((1 / 2 : Real) * (((momx_R * momx_R) / rho_R) +
        ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : Real) * ((Bx_R * Bx_R) + (By_R * By_R) +
        (Bz_R * Bz_R))))))) / rho_R)))))))))))) ≠ 0))) : 
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_rho = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_rho) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_momx = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momx) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_momy = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momy) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_momz = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momz) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_By = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_energy = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_energy) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_psi = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi) := by
  let maxSpeed := (xSpeedFamilyExprs CL CR UL UR P).speed2
  let flux_jump_rho := (xFluxJumpExprs CL CR UL UR P).flux_jump_rho
  let flux_jump_momx := (xFluxJumpExprs CL CR UL UR P).flux_jump_momx
  let flux_jump_momy := (xFluxJumpExprs CL CR UL UR P).flux_jump_momy
  let flux_jump_momz := (xFluxJumpExprs CL CR UL UR P).flux_jump_momz
  let flux_jump_Bx := (xFluxJumpExprs CL CR UL UR P).flux_jump_Bx
  let flux_jump_By := (xFluxJumpExprs CL CR UL UR P).flux_jump_By
  let flux_jump_Bz := (xFluxJumpExprs CL CR UL UR P).flux_jump_Bz
  let flux_jump_energy := (xFluxJumpExprs CL CR UL UR P).flux_jump_energy
  let flux_jump_psi := (xFluxJumpExprs CL CR UL UR P).flux_jump_psi
  have speedNondegenerate : maxSpeed ≠ 0 := by
    simpa [maxSpeed, xSpeedFamilyExprs] using Speed2Nondegenerate
  have speedNonNegative : 0 ≤ maxSpeed := by
    dsimp [maxSpeed, xSpeedFamilyExprs]
    exact le_trans (le_trans (abs_nonneg _) (le_max_left _ _)) (le_max_left _ _)
  have speed1Negative : (xSpeedFamilyExprs CL CR UL UR P).speed1 = -maxSpeed := by
    rfl
  have speed2Positive : (xSpeedFamilyExprs CL CR UL UR P).speed2 = maxSpeed := by
    rfl
  have minSpeed1 : min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0 = -maxSpeed := by
    rw [speed1Negative, show (0.0 : Real) = 0 by norm_num]
    exact min_eq_left (neg_nonpos.mpr speedNonNegative)
  have maxSpeed1 : max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0 = 0 := by
    rw [speed1Negative, show (0.0 : Real) = 0 by norm_num]
    exact max_eq_right (neg_nonpos.mpr speedNonNegative)
  have minSpeed2 : min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0 = 0 := by
    rw [speed2Positive, show (0.0 : Real) = 0 by norm_num]
    exact min_eq_right speedNonNegative
  have maxSpeed2 : max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0 = maxSpeed := by
    rw [speed2Positive, show (0.0 : Real) = 0 by norm_num]
    exact max_eq_left speedNonNegative
  have laxFriedrichsIdentity (jump flux : Real) :
      flux = (1 / 2 : Real) * (jump - flux / maxSpeed) * (-maxSpeed) +
        (1 / 2 : Real) * (jump + flux / maxSpeed) * maxSpeed := by
    field_simp [speedNondegenerate]
    ring
  have wave1_rho : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_rho =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_rho - flux_jump_rho / maxSpeed) := by
    rfl
  have wave2_rho : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_rho =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_rho + flux_jump_rho / maxSpeed) := by
    rfl
  have wave1_momx : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_momx =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_momx - flux_jump_momx / maxSpeed) := by
    rfl
  have wave2_momx : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_momx =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_momx + flux_jump_momx / maxSpeed) := by
    rfl
  have wave1_momy : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_momy =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_momy - flux_jump_momy / maxSpeed) := by
    rfl
  have wave2_momy : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_momy =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_momy + flux_jump_momy / maxSpeed) := by
    rfl
  have wave1_momz : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_momz =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_momz - flux_jump_momz / maxSpeed) := by
    rfl
  have wave2_momz : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_momz =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_momz + flux_jump_momz / maxSpeed) := by
    rfl
  have wave1_Bx : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bx - flux_jump_Bx / maxSpeed) := by
    rfl
  have wave2_Bx : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bx + flux_jump_Bx / maxSpeed) := by
    rfl
  have wave1_By : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_By =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_By - flux_jump_By / maxSpeed) := by
    rfl
  have wave2_By : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_By =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_By + flux_jump_By / maxSpeed) := by
    rfl
  have wave1_Bz : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bz - flux_jump_Bz / maxSpeed) := by
    rfl
  have wave2_Bz : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bz + flux_jump_Bz / maxSpeed) := by
    rfl
  have wave1_energy : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_energy =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_energy - flux_jump_energy / maxSpeed) := by
    rfl
  have wave2_energy : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_energy =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_energy + flux_jump_energy / maxSpeed) := by
    rfl
  have wave1_psi : (xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_psi - flux_jump_psi / maxSpeed) := by
    rfl
  have wave2_psi : (xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi =
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_psi + flux_jump_psi / maxSpeed) := by
    rfl
  have sum_rho : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_rho =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_rho * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_rho * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_momx : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momx =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_momx * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_momx * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_momy : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momy =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_momy * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_momy * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_momz : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_momz =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_momz * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_momz * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_Bx : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_By : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_Bz : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_energy : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_energy =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_energy * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_energy * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  have sum_psi : (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi =
      (xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (-maxSpeed) +
        (xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * maxSpeed := by
    simp [xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs,
      minSpeed1, maxSpeed1, minSpeed2, maxSpeed2]
  constructor
  . rw [sum_rho, wave1_rho, wave2_rho]
    change flux_jump_rho = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_rho - flux_jump_rho / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_rho + flux_jump_rho / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_rho flux_jump_rho
  constructor
  . rw [sum_momx, wave1_momx, wave2_momx]
    change flux_jump_momx = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_momx - flux_jump_momx / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_momx + flux_jump_momx / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_momx flux_jump_momx
  constructor
  . rw [sum_momy, wave1_momy, wave2_momy]
    change flux_jump_momy = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_momy - flux_jump_momy / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_momy + flux_jump_momy / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_momy flux_jump_momy
  constructor
  . rw [sum_momz, wave1_momz, wave2_momz]
    change flux_jump_momz = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_momz - flux_jump_momz / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_momz + flux_jump_momz / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_momz flux_jump_momz
  constructor
  . rw [sum_Bx, wave1_Bx, wave2_Bx]
    change flux_jump_Bx = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bx - flux_jump_Bx / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bx + flux_jump_Bx / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_Bx flux_jump_Bx
  constructor
  . rw [sum_By, wave1_By, wave2_By]
    change flux_jump_By = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_By - flux_jump_By / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_By + flux_jump_By / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_By flux_jump_By
  constructor
  . rw [sum_Bz, wave1_Bz, wave2_Bz]
    change flux_jump_Bz = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bz - flux_jump_Bz / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_Bz + flux_jump_Bz / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_Bz flux_jump_Bz
  constructor
  . rw [sum_energy, wave1_energy, wave2_energy]
    change flux_jump_energy = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_energy - flux_jump_energy / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_energy + flux_jump_energy / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_energy flux_jump_energy
  . rw [sum_psi, wave1_psi, wave2_psi]
    change flux_jump_psi = (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_psi - flux_jump_psi / maxSpeed) * (-maxSpeed) +
      (1 / 2 : Real) * ((xStateJumpExprs UL UR).jump_psi + flux_jump_psi / maxSpeed) * maxSpeed
    exact laxFriedrichsIdentity (xStateJumpExprs UL UR).jump_psi flux_jump_psi

end hyperbolic_ideal_mhd_1d_lax_friedrichs

namespace hyperbolic_ideal_mhd_1d_minmod

open hyperbolic_ideal_mhd_1d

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

structure Reconstruction1D where
  xReconstruction : Reconstruction

noncomputable def xLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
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
  let chi := P.chi
  {
    reconstruction_rho := (rho - ((1 / 2 : Real) * ((max 0.0 (min (rho - rho_L) (rho_R - rho))) + (min 0.0 (max (rho -
      rho_L) (rho_R - rho))))))
    reconstruction_momx := (momx - ((1 / 2 : Real) * ((max 0.0 (min (momx - momx_L) (momx_R - momx))) + (min 0.0 (max
      (momx - momx_L) (momx_R - momx))))))
    reconstruction_momy := (momy - ((1 / 2 : Real) * ((max 0.0 (min (momy - momy_L) (momy_R - momy))) + (min 0.0 (max
      (momy - momy_L) (momy_R - momy))))))
    reconstruction_momz := (momz - ((1 / 2 : Real) * ((max 0.0 (min (momz - momz_L) (momz_R - momz))) + (min 0.0 (max
      (momz - momz_L) (momz_R - momz))))))
    reconstruction_Bx := (Bx - ((1 / 2 : Real) * ((max 0.0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0.0 (max (Bx - Bx_L)
      (Bx_R - Bx))))))
    reconstruction_By := (By - ((1 / 2 : Real) * ((max 0.0 (min (By - By_L) (By_R - By))) + (min 0.0 (max (By - By_L)
      (By_R - By))))))
    reconstruction_Bz := (Bz - ((1 / 2 : Real) * ((max 0.0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0.0 (max (Bz - Bz_L)
      (Bz_R - Bz))))))
    reconstruction_energy := (energy - ((1 / 2 : Real) * ((max 0.0 (min (energy - energy_L) (energy_R - energy))) + (min
      0.0 (max (energy - energy_L) (energy_R - energy))))))
    reconstruction_psi := (psi - ((1 / 2 : Real) * ((max 0.0 (min (psi - psi_L) (psi_R - psi))) + (min 0.0 (max (psi -
      psi_L) (psi_R - psi))))))
  }

noncomputable def xRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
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
  let chi := P.chi
  {
    reconstruction_rho := (rho + ((1 / 2 : Real) * ((max 0.0 (min (rho - rho_L) (rho_R - rho))) + (min 0.0 (max (rho -
      rho_L) (rho_R - rho))))))
    reconstruction_momx := (momx + ((1 / 2 : Real) * ((max 0.0 (min (momx - momx_L) (momx_R - momx))) + (min 0.0 (max
      (momx - momx_L) (momx_R - momx))))))
    reconstruction_momy := (momy + ((1 / 2 : Real) * ((max 0.0 (min (momy - momy_L) (momy_R - momy))) + (min 0.0 (max
      (momy - momy_L) (momy_R - momy))))))
    reconstruction_momz := (momz + ((1 / 2 : Real) * ((max 0.0 (min (momz - momz_L) (momz_R - momz))) + (min 0.0 (max
      (momz - momz_L) (momz_R - momz))))))
    reconstruction_Bx := (Bx + ((1 / 2 : Real) * ((max 0.0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0.0 (max (Bx - Bx_L)
      (Bx_R - Bx))))))
    reconstruction_By := (By + ((1 / 2 : Real) * ((max 0.0 (min (By - By_L) (By_R - By))) + (min 0.0 (max (By - By_L)
      (By_R - By))))))
    reconstruction_Bz := (Bz + ((1 / 2 : Real) * ((max 0.0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0.0 (max (Bz - Bz_L)
      (Bz_R - Bz))))))
    reconstruction_energy := (energy + ((1 / 2 : Real) * ((max 0.0 (min (energy - energy_L) (energy_R - energy))) + (min
      0.0 (max (energy - energy_L) (energy_R - energy))))))
    reconstruction_psi := (psi + ((1 / 2 : Real) * ((max 0.0 (min (psi - psi_L) (psi_R - psi))) + (min 0.0 (max (psi -
      psi_L) (psi_R - psi))))))
  }

noncomputable def leftReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction1D :=
  {
    xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P
  }

noncomputable def rightReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction1D :=
  {
    xReconstruction := xRightReconstructionExprs CL C CR UL U UR P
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
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp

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
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  . simp [xRightReconstructionExprs]
    ring_nf
    simp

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
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp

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
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  . simp [xRightReconstructionExprs]
    ring_nf
    simp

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
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith

end hyperbolic_ideal_mhd_1d_minmod
                