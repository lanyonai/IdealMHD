(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module hyperbolic_ideal_mhd_3d.

Module Coordinates.
    Record t := mk {
          x : R;
  y : R;
  z : R;
    }.
End Coordinates.

Module State.
    Record t := mk {
          rho : R;
  momx : R;
  momy : R;
  momz : R;
  Bx : R;
  By : R;
  Bz : R;
  energy : R;
  psi : R;
    }.
End State.

Module Parameters.
    Record t := mk {
          gas_gamma : R;
  ch : R;
  cp : R;
    }.
End Parameters.

Module Flux.
    Record t := mk {
          flux_rho : R;
  flux_momx : R;
  flux_momy : R;
  flux_momz : R;
  flux_Bx : R;
  flux_By : R;
  flux_Bz : R;
  flux_energy : R;
  flux_psi : R;
    }.
End Flux.

Module Fluxes3D.
    Record t := mk {
          xFlux : Flux.t;
  yFlux : Flux.t;
  zFlux : Flux.t;
    }.
End Fluxes3D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := ((momx * momx) / rho) in
  let expr2 := ((momy * momy) / rho) in
  let expr3 := ((momz * momz) / rho) in
  let expr4 := (Bx * Bx) in
  let expr5 := (By * By) in
  let expr6 := (Bz * Bz) in
  let expr7 := ((1 / 2 : R) * (expr4 + expr5 + expr6)) in
  let expr8 := (((gas_gamma - 1) * (energy - (((1 / 2 : R) * (expr1 + expr2 + expr3)) + expr7))) + expr7) in
  let expr9 := (momx / rho) in
  let expr10 := (By * expr9) in
  let expr11 := (momy / rho) in
  let expr12 := (Bx * expr11) in
  let expr13 := (Bz * expr9) in
  let expr14 := (momz / rho) in
  let expr15 := (Bx * expr14) in
  let expr16 := (energy + expr8) in
  let expr17 := ((Bx * expr9) + (By * expr11) + (Bz * expr14)) in
  let expr18 := (ch * ch) in
  let expr19 := (Bz * expr11) in
  let expr20 := (By * expr14) in
  {|
    Flux.flux_rho := momx;
    Flux.flux_momx := ((expr1 + expr8) - expr4);
    Flux.flux_momy := (((momx * momy) / rho) - (Bx * By));
    Flux.flux_momz := (((momx * momz) / rho) - (Bx * Bz));
    Flux.flux_Bx := psi;
    Flux.flux_By := (expr10 - expr12);
    Flux.flux_Bz := (expr13 - expr15);
    Flux.flux_energy := ((expr16 * expr9) - (Bx * expr17));
    Flux.flux_psi := (expr18 * Bx);
  |}.

Definition yFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := ((momx * momx) / rho) in
  let expr2 := ((momy * momy) / rho) in
  let expr3 := ((momz * momz) / rho) in
  let expr4 := (Bx * Bx) in
  let expr5 := (By * By) in
  let expr6 := (Bz * Bz) in
  let expr7 := ((1 / 2 : R) * (expr4 + expr5 + expr6)) in
  let expr8 := (((gas_gamma - 1) * (energy - (((1 / 2 : R) * (expr1 + expr2 + expr3)) + expr7))) + expr7) in
  let expr9 := (momx / rho) in
  let expr10 := (By * expr9) in
  let expr11 := (momy / rho) in
  let expr12 := (Bx * expr11) in
  let expr13 := (Bz * expr9) in
  let expr14 := (momz / rho) in
  let expr15 := (Bx * expr14) in
  let expr16 := (energy + expr8) in
  let expr17 := ((Bx * expr9) + (By * expr11) + (Bz * expr14)) in
  let expr18 := (ch * ch) in
  let expr19 := (Bz * expr11) in
  let expr20 := (By * expr14) in
  {|
    Flux.flux_rho := momy;
    Flux.flux_momx := (((momy * momx) / rho) - (By * Bx));
    Flux.flux_momy := ((expr2 + expr8) - expr5);
    Flux.flux_momz := (((momy * momz) / rho) - (By * Bz));
    Flux.flux_Bx := (expr12 - expr10);
    Flux.flux_By := psi;
    Flux.flux_Bz := (expr19 - expr20);
    Flux.flux_energy := ((expr16 * expr11) - (By * expr17));
    Flux.flux_psi := (expr18 * By);
  |}.

Definition zFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := ((momx * momx) / rho) in
  let expr2 := ((momy * momy) / rho) in
  let expr3 := ((momz * momz) / rho) in
  let expr4 := (Bx * Bx) in
  let expr5 := (By * By) in
  let expr6 := (Bz * Bz) in
  let expr7 := ((1 / 2 : R) * (expr4 + expr5 + expr6)) in
  let expr8 := (((gas_gamma - 1) * (energy - (((1 / 2 : R) * (expr1 + expr2 + expr3)) + expr7))) + expr7) in
  let expr9 := (momx / rho) in
  let expr10 := (By * expr9) in
  let expr11 := (momy / rho) in
  let expr12 := (Bx * expr11) in
  let expr13 := (Bz * expr9) in
  let expr14 := (momz / rho) in
  let expr15 := (Bx * expr14) in
  let expr16 := (energy + expr8) in
  let expr17 := ((Bx * expr9) + (By * expr11) + (Bz * expr14)) in
  let expr18 := (ch * ch) in
  let expr19 := (Bz * expr11) in
  let expr20 := (By * expr14) in
  {|
    Flux.flux_rho := momz;
    Flux.flux_momx := (((momz * momx) / rho) - (Bz * Bx));
    Flux.flux_momy := (((momz * momy) / rho) - (Bz * By));
    Flux.flux_momz := ((expr3 + expr8) - expr6);
    Flux.flux_Bx := (expr15 - expr13);
    Flux.flux_By := (expr20 - expr19);
    Flux.flux_Bz := psi;
    Flux.flux_energy := ((expr16 * expr14) - (Bz * expr17));
    Flux.flux_psi := (expr18 * Bz);
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes3D.t :=
  {|
    Fluxes3D.xFlux := xFluxExprs C P U;
    Fluxes3D.yFlux := yFluxExprs C P U;
    Fluxes3D.zFlux := zFluxExprs C P U;
  |}.

Module WaveSpeed.
    Record t := mk {
          mu1 : R;
  mu2 : R;
  mu3 : R;
  mu4 : R;
  mu5 : R;
  mu6 : R;
  mu7 : R;
  mu8 : R;
  mu9 : R;
    }.
End WaveSpeed.

Module WaveSpeedEstimate3D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
  yWaveSpeed : WaveSpeed.t;
  zWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate3D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := (-(ch)) in
  let expr2 := (momx / rho) in
  let expr3 := (Bx * Bx) in
  let expr4 := (By * By) in
  let expr5 := (Bz * Bz) in
  let expr6 := (expr3 + expr4 + expr5) in
  let expr7 := ((sqrt expr6) / (sqrt rho)) in
  let expr8 := (expr7 * expr7) in
  let expr9 := (sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : R) * (((momx * momx) / rho) + ((momy * momy)
    / rho) + ((momz * momz) / rho))) + ((1 / 2 : R) * expr6))))) / rho)) in
  let expr10 := (expr9 * expr9) in
  let expr11 := (expr8 + expr10) in
  let expr12 := (expr11 * expr11) in
  let expr13 := (sqrt (expr3 / rho)) in
  let expr14 := (sqrt (expr12 - (4 * expr13 * expr13 * expr9 * expr9))) in
  let expr15 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr14))) in
  let expr16 := (sqrt ((1 / 2 : R) * (expr11 - expr14))) in
  let expr17 := (momy / rho) in
  let expr18 := (sqrt (expr4 / rho)) in
  let expr19 := (sqrt (expr12 - (4 * expr18 * expr18 * expr9 * expr9))) in
  let expr20 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr19))) in
  let expr21 := (sqrt ((1 / 2 : R) * (expr11 - expr19))) in
  let expr22 := (momz / rho) in
  let expr23 := (sqrt (expr5 / rho)) in
  let expr24 := (sqrt (expr12 - (4 * expr23 * expr23 * expr9 * expr9))) in
  let expr25 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr24))) in
  let expr26 := (sqrt ((1 / 2 : R) * (expr11 - expr24))) in
  {|
    WaveSpeed.mu1 := expr1;
    WaveSpeed.mu2 := (expr2 - expr15);
    WaveSpeed.mu3 := (expr2 - expr16);
    WaveSpeed.mu4 := (expr2 - expr13);
    WaveSpeed.mu5 := expr2;
    WaveSpeed.mu6 := (expr2 + expr13);
    WaveSpeed.mu7 := (expr2 + expr16);
    WaveSpeed.mu8 := (expr2 + expr15);
    WaveSpeed.mu9 := ch;
  |}.

Definition yWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := (-(ch)) in
  let expr2 := (momx / rho) in
  let expr3 := (Bx * Bx) in
  let expr4 := (By * By) in
  let expr5 := (Bz * Bz) in
  let expr6 := (expr3 + expr4 + expr5) in
  let expr7 := ((sqrt expr6) / (sqrt rho)) in
  let expr8 := (expr7 * expr7) in
  let expr9 := (sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : R) * (((momx * momx) / rho) + ((momy * momy)
    / rho) + ((momz * momz) / rho))) + ((1 / 2 : R) * expr6))))) / rho)) in
  let expr10 := (expr9 * expr9) in
  let expr11 := (expr8 + expr10) in
  let expr12 := (expr11 * expr11) in
  let expr13 := (sqrt (expr3 / rho)) in
  let expr14 := (sqrt (expr12 - (4 * expr13 * expr13 * expr9 * expr9))) in
  let expr15 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr14))) in
  let expr16 := (sqrt ((1 / 2 : R) * (expr11 - expr14))) in
  let expr17 := (momy / rho) in
  let expr18 := (sqrt (expr4 / rho)) in
  let expr19 := (sqrt (expr12 - (4 * expr18 * expr18 * expr9 * expr9))) in
  let expr20 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr19))) in
  let expr21 := (sqrt ((1 / 2 : R) * (expr11 - expr19))) in
  let expr22 := (momz / rho) in
  let expr23 := (sqrt (expr5 / rho)) in
  let expr24 := (sqrt (expr12 - (4 * expr23 * expr23 * expr9 * expr9))) in
  let expr25 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr24))) in
  let expr26 := (sqrt ((1 / 2 : R) * (expr11 - expr24))) in
  {|
    WaveSpeed.mu1 := expr1;
    WaveSpeed.mu2 := (expr17 - expr20);
    WaveSpeed.mu3 := (expr17 - expr21);
    WaveSpeed.mu4 := (expr17 - expr18);
    WaveSpeed.mu5 := expr17;
    WaveSpeed.mu6 := (expr17 + expr18);
    WaveSpeed.mu7 := (expr17 + expr21);
    WaveSpeed.mu8 := (expr17 + expr20);
    WaveSpeed.mu9 := ch;
  |}.

Definition zWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := (-(ch)) in
  let expr2 := (momx / rho) in
  let expr3 := (Bx * Bx) in
  let expr4 := (By * By) in
  let expr5 := (Bz * Bz) in
  let expr6 := (expr3 + expr4 + expr5) in
  let expr7 := ((sqrt expr6) / (sqrt rho)) in
  let expr8 := (expr7 * expr7) in
  let expr9 := (sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : R) * (((momx * momx) / rho) + ((momy * momy)
    / rho) + ((momz * momz) / rho))) + ((1 / 2 : R) * expr6))))) / rho)) in
  let expr10 := (expr9 * expr9) in
  let expr11 := (expr8 + expr10) in
  let expr12 := (expr11 * expr11) in
  let expr13 := (sqrt (expr3 / rho)) in
  let expr14 := (sqrt (expr12 - (4 * expr13 * expr13 * expr9 * expr9))) in
  let expr15 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr14))) in
  let expr16 := (sqrt ((1 / 2 : R) * (expr11 - expr14))) in
  let expr17 := (momy / rho) in
  let expr18 := (sqrt (expr4 / rho)) in
  let expr19 := (sqrt (expr12 - (4 * expr18 * expr18 * expr9 * expr9))) in
  let expr20 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr19))) in
  let expr21 := (sqrt ((1 / 2 : R) * (expr11 - expr19))) in
  let expr22 := (momz / rho) in
  let expr23 := (sqrt (expr5 / rho)) in
  let expr24 := (sqrt (expr12 - (4 * expr23 * expr23 * expr9 * expr9))) in
  let expr25 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr24))) in
  let expr26 := (sqrt ((1 / 2 : R) * (expr11 - expr24))) in
  {|
    WaveSpeed.mu1 := expr1;
    WaveSpeed.mu2 := (expr22 - expr25);
    WaveSpeed.mu3 := (expr22 - expr26);
    WaveSpeed.mu4 := (expr22 - expr23);
    WaveSpeed.mu5 := expr22;
    WaveSpeed.mu6 := (expr22 + expr23);
    WaveSpeed.mu7 := (expr22 + expr26);
    WaveSpeed.mu8 := (expr22 + expr25);
    WaveSpeed.mu9 := ch;
  |}.

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate3D.t :=
  {|
    WaveSpeedEstimate3D.xWaveSpeed := xWaveSpeedExprs C P U;
    WaveSpeedEstimate3D.yWaveSpeed := yWaveSpeedExprs C P U;
    WaveSpeedEstimate3D.zWaveSpeed := zWaveSpeedExprs C P U;
  |}.

Module StateGradient.
    Record t := mk {
          d_rho : R;
  d_momx : R;
  d_momy : R;
  d_momz : R;
  d_Bx : R;
  d_By : R;
  d_Bz : R;
  d_energy : R;
  d_psi : R;
    }.
End StateGradient.

Module FluxJacobian.
    Record t := mk {
          flux_rho : StateGradient.t;
  flux_momx : StateGradient.t;
  flux_momy : StateGradient.t;
  flux_momz : StateGradient.t;
  flux_Bx : StateGradient.t;
  flux_By : StateGradient.t;
  flux_Bz : StateGradient.t;
  flux_energy : StateGradient.t;
  flux_psi : StateGradient.t;
    }.
End FluxJacobian.

Module FluxJacobians3D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
  yFluxJacobian : FluxJacobian.t;
  zFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians3D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := (momx * momx) in
  let expr2 := (rho * rho) in
  let expr3 := ((-1 * expr1) / expr2) in
  let expr4 := (gas_gamma - 1) in
  let expr5 := (momy * momy) in
  let expr6 := (momz * momz) in
  let expr7 := (0 + 0 + 0) in
  let expr8 := ((1 / 2 : R) * expr7) in
  let expr9 := ((expr4 * (-1 * (((1 / 2 : R) * (expr3 + ((-1 * expr5) / expr2) + ((-1 * expr6) / expr2))) + expr8))) +
    expr8) in
  let expr10 := ((rho * (momx + momx)) / expr2) in
  let expr11 := ((expr4 * (-1 * (((1 / 2 : R) * (expr10 + 0 + 0)) + expr8))) + expr8) in
  let expr12 := ((expr4 * (-1 * (((1 / 2 : R) * (0 + ((rho * (momy + momy)) / expr2) + 0)) + expr8))) + expr8) in
  let expr13 := ((expr4 * (-1 * (((1 / 2 : R) * (0 + 0 + ((rho * (momz + momz)) / expr2))) + expr8))) + expr8) in
  let expr14 := (Bx + Bx) in
  let expr15 := ((1 / 2 : R) * (expr14 + 0 + 0)) in
  let expr16 := ((expr4 * (-1 * (expr8 + expr15))) + expr15) in
  let expr17 := ((1 / 2 : R) * (0 + (By + By) + 0)) in
  let expr18 := ((expr4 * (-1 * (expr8 + expr17))) + expr17) in
  let expr19 := ((1 / 2 : R) * (0 + 0 + (Bz + Bz))) in
  let expr20 := ((expr4 * (-1 * (expr8 + expr19))) + expr19) in
  let expr21 := (expr8 + expr8) in
  let expr22 := ((expr4 * (1 - expr21)) + expr8) in
  let expr23 := ((expr4 * (-1 * expr21)) + expr8) in
  let expr24 := ((rho * momx) / expr2) in
  let expr25 := (-1 * Bx) in
  let expr26 := ((-1 * momx) / expr2) in
  let expr27 := ((-1 * momy) / expr2) in
  let expr28 := (rho / expr2) in
  let expr29 := (By * expr28) in
  let expr30 := (Bx * expr28) in
  let expr31 := (-1 * expr30) in
  let expr32 := (momy / rho) in
  let expr33 := (momx / rho) in
  let expr34 := ((-1 * momz) / expr2) in
  let expr35 := (Bz * expr28) in
  let expr36 := (momz / rho) in
  let expr37 := ((1 / 2 : R) * ((Bx * Bx) + (By * By) + (Bz * Bz))) in
  let expr38 := (energy + ((expr4 * (energy - (((1 / 2 : R) * ((expr1 / rho) + (expr5 / rho) + (expr6 / rho))) +
    expr37))) + expr37)) in
  let expr39 := (Bx * expr7) in
  {|
    FluxJacobian.flux_rho :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 1;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_momx :=
      {|
        StateGradient.d_rho := (expr3 + expr9);
        StateGradient.d_momx := (expr10 + expr11);
        StateGradient.d_momy := expr12;
        StateGradient.d_momz := expr13;
        StateGradient.d_Bx := (expr16 - expr14);
        StateGradient.d_By := expr18;
        StateGradient.d_Bz := expr20;
        StateGradient.d_energy := expr22;
        StateGradient.d_psi := expr23;
      |};
    FluxJacobian.flux_momy :=
      {|
        StateGradient.d_rho := ((-1 * (momx * momy)) / expr2);
        StateGradient.d_momx := ((rho * momy) / expr2);
        StateGradient.d_momy := expr24;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := (-1 * By);
        StateGradient.d_By := expr25;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_momz :=
      {|
        StateGradient.d_rho := ((-1 * (momx * momz)) / expr2);
        StateGradient.d_momx := ((rho * momz) / expr2);
        StateGradient.d_momy := 0;
        StateGradient.d_momz := expr24;
        StateGradient.d_Bx := (-1 * Bz);
        StateGradient.d_By := 0;
        StateGradient.d_Bz := expr25;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_Bx :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 1;
      |};
    FluxJacobian.flux_By :=
      {|
        StateGradient.d_rho := ((By * expr26) - (Bx * expr27));
        StateGradient.d_momx := expr29;
        StateGradient.d_momy := expr31;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := (-1 * expr32);
        StateGradient.d_By := expr33;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_Bz :=
      {|
        StateGradient.d_rho := ((Bz * expr26) - (Bx * expr34));
        StateGradient.d_momx := expr35;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := expr31;
        StateGradient.d_Bx := (-1 * expr36);
        StateGradient.d_By := 0;
        StateGradient.d_Bz := expr33;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_energy :=
      {|
        StateGradient.d_rho := (((expr9 * expr33) + (expr38 * expr26)) - (Bx * ((Bx * expr26) + (By * expr27) + (Bz *
          expr34))));
        StateGradient.d_momx := (((expr11 * expr33) + (expr38 * expr28)) - (Bx * (expr30 + 0 + 0)));
        StateGradient.d_momy := ((expr12 * expr33) - (Bx * (0 + expr29 + 0)));
        StateGradient.d_momz := ((expr13 * expr33) - (Bx * (0 + 0 + expr35)));
        StateGradient.d_Bx := ((expr16 * expr33) - (((Bx * expr33) + (By * expr32) + (Bz * expr36)) + (Bx * (expr33 + 0
          + 0))));
        StateGradient.d_By := ((expr18 * expr33) - (Bx * (0 + expr32 + 0)));
        StateGradient.d_Bz := ((expr20 * expr33) - (Bx * (0 + 0 + expr36)));
        StateGradient.d_energy := (((1 + expr22) * expr33) - expr39);
        StateGradient.d_psi := ((expr23 * expr33) - expr39);
      |};
    FluxJacobian.flux_psi :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := (ch * ch);
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
  |}.

Definition yFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := (rho * rho) in
  let expr2 := ((rho * momy) / expr1) in
  let expr3 := (-1 * By) in
  let expr4 := (momy * momy) in
  let expr5 := ((-1 * expr4) / expr1) in
  let expr6 := (gas_gamma - 1) in
  let expr7 := (momx * momx) in
  let expr8 := (momz * momz) in
  let expr9 := (0 + 0 + 0) in
  let expr10 := ((1 / 2 : R) * expr9) in
  let expr11 := ((expr6 * (-1 * (((1 / 2 : R) * (((-1 * expr7) / expr1) + expr5 + ((-1 * expr8) / expr1))) + expr10))) +
    expr10) in
  let expr12 := ((expr6 * (-1 * (((1 / 2 : R) * (((rho * (momx + momx)) / expr1) + 0 + 0)) + expr10))) + expr10) in
  let expr13 := ((rho * (momy + momy)) / expr1) in
  let expr14 := ((expr6 * (-1 * (((1 / 2 : R) * (0 + expr13 + 0)) + expr10))) + expr10) in
  let expr15 := ((expr6 * (-1 * (((1 / 2 : R) * (0 + 0 + ((rho * (momz + momz)) / expr1))) + expr10))) + expr10) in
  let expr16 := ((1 / 2 : R) * ((Bx + Bx) + 0 + 0)) in
  let expr17 := ((expr6 * (-1 * (expr10 + expr16))) + expr16) in
  let expr18 := (By + By) in
  let expr19 := ((1 / 2 : R) * (0 + expr18 + 0)) in
  let expr20 := ((expr6 * (-1 * (expr10 + expr19))) + expr19) in
  let expr21 := ((1 / 2 : R) * (0 + 0 + (Bz + Bz))) in
  let expr22 := ((expr6 * (-1 * (expr10 + expr21))) + expr21) in
  let expr23 := (expr10 + expr10) in
  let expr24 := ((expr6 * (1 - expr23)) + expr10) in
  let expr25 := ((expr6 * (-1 * expr23)) + expr10) in
  let expr26 := ((-1 * momy) / expr1) in
  let expr27 := ((-1 * momx) / expr1) in
  let expr28 := (rho / expr1) in
  let expr29 := (By * expr28) in
  let expr30 := (-1 * expr29) in
  let expr31 := (Bx * expr28) in
  let expr32 := (momy / rho) in
  let expr33 := (momx / rho) in
  let expr34 := ((-1 * momz) / expr1) in
  let expr35 := (Bz * expr28) in
  let expr36 := (momz / rho) in
  let expr37 := ((1 / 2 : R) * ((Bx * Bx) + (By * By) + (Bz * Bz))) in
  let expr38 := (energy + ((expr6 * (energy - (((1 / 2 : R) * ((expr7 / rho) + (expr4 / rho) + (expr8 / rho))) +
    expr37))) + expr37)) in
  let expr39 := (By * expr9) in
  {|
    FluxJacobian.flux_rho :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 1;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_momx :=
      {|
        StateGradient.d_rho := ((-1 * (momy * momx)) / expr1);
        StateGradient.d_momx := expr2;
        StateGradient.d_momy := ((rho * momx) / expr1);
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := expr3;
        StateGradient.d_By := (-1 * Bx);
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_momy :=
      {|
        StateGradient.d_rho := (expr5 + expr11);
        StateGradient.d_momx := expr12;
        StateGradient.d_momy := (expr13 + expr14);
        StateGradient.d_momz := expr15;
        StateGradient.d_Bx := expr17;
        StateGradient.d_By := (expr20 - expr18);
        StateGradient.d_Bz := expr22;
        StateGradient.d_energy := expr24;
        StateGradient.d_psi := expr25;
      |};
    FluxJacobian.flux_momz :=
      {|
        StateGradient.d_rho := ((-1 * (momy * momz)) / expr1);
        StateGradient.d_momx := 0;
        StateGradient.d_momy := ((rho * momz) / expr1);
        StateGradient.d_momz := expr2;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := (-1 * Bz);
        StateGradient.d_Bz := expr3;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_Bx :=
      {|
        StateGradient.d_rho := ((Bx * expr26) - (By * expr27));
        StateGradient.d_momx := expr30;
        StateGradient.d_momy := expr31;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := expr32;
        StateGradient.d_By := (-1 * expr33);
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_By :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 1;
      |};
    FluxJacobian.flux_Bz :=
      {|
        StateGradient.d_rho := ((Bz * expr26) - (By * expr34));
        StateGradient.d_momx := 0;
        StateGradient.d_momy := expr35;
        StateGradient.d_momz := expr30;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := (-1 * expr36);
        StateGradient.d_Bz := expr32;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_energy :=
      {|
        StateGradient.d_rho := (((expr11 * expr32) + (expr38 * expr26)) - (By * ((Bx * expr27) + (By * expr26) + (Bz *
          expr34))));
        StateGradient.d_momx := ((expr12 * expr32) - (By * (expr31 + 0 + 0)));
        StateGradient.d_momy := (((expr14 * expr32) + (expr38 * expr28)) - (By * (0 + expr29 + 0)));
        StateGradient.d_momz := ((expr15 * expr32) - (By * (0 + 0 + expr35)));
        StateGradient.d_Bx := ((expr17 * expr32) - (By * (expr33 + 0 + 0)));
        StateGradient.d_By := ((expr20 * expr32) - (((Bx * expr33) + (By * expr32) + (Bz * expr36)) + (By * (0 + expr32
          + 0))));
        StateGradient.d_Bz := ((expr22 * expr32) - (By * (0 + 0 + expr36)));
        StateGradient.d_energy := (((1 + expr24) * expr32) - expr39);
        StateGradient.d_psi := ((expr25 * expr32) - expr39);
      |};
    FluxJacobian.flux_psi :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := (ch * ch);
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
  |}.

Definition zFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := (rho * rho) in
  let expr2 := ((rho * momz) / expr1) in
  let expr3 := (-1 * Bz) in
  let expr4 := (momz * momz) in
  let expr5 := ((-1 * expr4) / expr1) in
  let expr6 := (gas_gamma - 1) in
  let expr7 := (momx * momx) in
  let expr8 := (momy * momy) in
  let expr9 := (0 + 0 + 0) in
  let expr10 := ((1 / 2 : R) * expr9) in
  let expr11 := ((expr6 * (-1 * (((1 / 2 : R) * (((-1 * expr7) / expr1) + ((-1 * expr8) / expr1) + expr5)) + expr10))) +
    expr10) in
  let expr12 := ((expr6 * (-1 * (((1 / 2 : R) * (((rho * (momx + momx)) / expr1) + 0 + 0)) + expr10))) + expr10) in
  let expr13 := ((expr6 * (-1 * (((1 / 2 : R) * (0 + ((rho * (momy + momy)) / expr1) + 0)) + expr10))) + expr10) in
  let expr14 := ((rho * (momz + momz)) / expr1) in
  let expr15 := ((expr6 * (-1 * (((1 / 2 : R) * (0 + 0 + expr14)) + expr10))) + expr10) in
  let expr16 := ((1 / 2 : R) * ((Bx + Bx) + 0 + 0)) in
  let expr17 := ((expr6 * (-1 * (expr10 + expr16))) + expr16) in
  let expr18 := ((1 / 2 : R) * (0 + (By + By) + 0)) in
  let expr19 := ((expr6 * (-1 * (expr10 + expr18))) + expr18) in
  let expr20 := (Bz + Bz) in
  let expr21 := ((1 / 2 : R) * (0 + 0 + expr20)) in
  let expr22 := ((expr6 * (-1 * (expr10 + expr21))) + expr21) in
  let expr23 := (expr10 + expr10) in
  let expr24 := ((expr6 * (1 - expr23)) + expr10) in
  let expr25 := ((expr6 * (-1 * expr23)) + expr10) in
  let expr26 := ((-1 * momz) / expr1) in
  let expr27 := ((-1 * momx) / expr1) in
  let expr28 := (rho / expr1) in
  let expr29 := (Bz * expr28) in
  let expr30 := (-1 * expr29) in
  let expr31 := (Bx * expr28) in
  let expr32 := (momz / rho) in
  let expr33 := (momx / rho) in
  let expr34 := ((-1 * momy) / expr1) in
  let expr35 := (By * expr28) in
  let expr36 := (momy / rho) in
  let expr37 := ((1 / 2 : R) * ((Bx * Bx) + (By * By) + (Bz * Bz))) in
  let expr38 := (energy + ((expr6 * (energy - (((1 / 2 : R) * ((expr7 / rho) + (expr8 / rho) + (expr4 / rho))) +
    expr37))) + expr37)) in
  let expr39 := (Bz * expr9) in
  {|
    FluxJacobian.flux_rho :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 1;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_momx :=
      {|
        StateGradient.d_rho := ((-1 * (momz * momx)) / expr1);
        StateGradient.d_momx := expr2;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := ((rho * momx) / expr1);
        StateGradient.d_Bx := expr3;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := (-1 * Bx);
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_momy :=
      {|
        StateGradient.d_rho := ((-1 * (momz * momy)) / expr1);
        StateGradient.d_momx := 0;
        StateGradient.d_momy := expr2;
        StateGradient.d_momz := ((rho * momy) / expr1);
        StateGradient.d_Bx := 0;
        StateGradient.d_By := expr3;
        StateGradient.d_Bz := (-1 * By);
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_momz :=
      {|
        StateGradient.d_rho := (expr5 + expr11);
        StateGradient.d_momx := expr12;
        StateGradient.d_momy := expr13;
        StateGradient.d_momz := (expr14 + expr15);
        StateGradient.d_Bx := expr17;
        StateGradient.d_By := expr19;
        StateGradient.d_Bz := (expr22 - expr20);
        StateGradient.d_energy := expr24;
        StateGradient.d_psi := expr25;
      |};
    FluxJacobian.flux_Bx :=
      {|
        StateGradient.d_rho := ((Bx * expr26) - (Bz * expr27));
        StateGradient.d_momx := expr30;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := expr31;
        StateGradient.d_Bx := expr32;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := (-1 * expr33);
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_By :=
      {|
        StateGradient.d_rho := ((By * expr26) - (Bz * expr34));
        StateGradient.d_momx := 0;
        StateGradient.d_momy := expr30;
        StateGradient.d_momz := expr35;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := expr32;
        StateGradient.d_Bz := (-1 * expr36);
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_Bz :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 1;
      |};
    FluxJacobian.flux_energy :=
      {|
        StateGradient.d_rho := (((expr11 * expr32) + (expr38 * expr26)) - (Bz * ((Bx * expr27) + (By * expr34) + (Bz *
          expr26))));
        StateGradient.d_momx := ((expr12 * expr32) - (Bz * (expr31 + 0 + 0)));
        StateGradient.d_momy := ((expr13 * expr32) - (Bz * (0 + expr35 + 0)));
        StateGradient.d_momz := (((expr15 * expr32) + (expr38 * expr28)) - (Bz * (0 + 0 + expr29)));
        StateGradient.d_Bx := ((expr17 * expr32) - (Bz * (expr33 + 0 + 0)));
        StateGradient.d_By := ((expr19 * expr32) - (Bz * (0 + expr36 + 0)));
        StateGradient.d_Bz := ((expr22 * expr32) - (((Bx * expr33) + (By * expr36) + (Bz * expr32)) + (Bz * (0 + 0 +
          expr32))));
        StateGradient.d_energy := (((1 + expr24) * expr32) - expr39);
        StateGradient.d_psi := ((expr25 * expr32) - expr39);
      |};
    FluxJacobian.flux_psi :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := (ch * ch);
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
  |}.

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians3D.t :=
  {|
    FluxJacobians3D.xFluxJacobian := xFluxJacobianExprs C P U;
    FluxJacobians3D.yFluxJacobian := yFluxJacobianExprs C P U;
    FluxJacobians3D.zFluxJacobian := zFluxJacobianExprs C P U;
  |}.

Module FluxJacobianEigen.
    Record t := mk {
          lambda1 : R;
  lambda2 : R;
  lambda3 : R;
  lambda4 : R;
  lambda5 : R;
  lambda6 : R;
  lambda7 : R;
  lambda8 : R;
  lambda9 : R;
    }.
End FluxJacobianEigen.

Module FluxJacobianEigendecomposition3D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
  yFluxJacobianEigen : FluxJacobianEigen.t;
  zFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition3D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := (-(ch)) in
  let expr2 := (momx / rho) in
  let expr3 := (Bx * Bx) in
  let expr4 := (By * By) in
  let expr5 := (Bz * Bz) in
  let expr6 := (expr3 + expr4 + expr5) in
  let expr7 := ((sqrt expr6) / (sqrt rho)) in
  let expr8 := (expr7 * expr7) in
  let expr9 := (sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : R) * (((momx * momx) / rho) + ((momy * momy)
    / rho) + ((momz * momz) / rho))) + ((1 / 2 : R) * expr6))))) / rho)) in
  let expr10 := (expr9 * expr9) in
  let expr11 := (expr8 + expr10) in
  let expr12 := (expr11 * expr11) in
  let expr13 := (sqrt (expr3 / rho)) in
  let expr14 := (sqrt (expr12 - (4 * expr13 * expr13 * expr9 * expr9))) in
  let expr15 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr14))) in
  let expr16 := (sqrt ((1 / 2 : R) * (expr11 - expr14))) in
  let expr17 := (momy / rho) in
  let expr18 := (sqrt (expr4 / rho)) in
  let expr19 := (sqrt (expr12 - (4 * expr18 * expr18 * expr9 * expr9))) in
  let expr20 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr19))) in
  let expr21 := (sqrt ((1 / 2 : R) * (expr11 - expr19))) in
  let expr22 := (momz / rho) in
  let expr23 := (sqrt (expr5 / rho)) in
  let expr24 := (sqrt (expr12 - (4 * expr23 * expr23 * expr9 * expr9))) in
  let expr25 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr24))) in
  let expr26 := (sqrt ((1 / 2 : R) * (expr11 - expr24))) in
  {|
    FluxJacobianEigen.lambda1 := expr1;
    FluxJacobianEigen.lambda2 := (expr2 - expr15);
    FluxJacobianEigen.lambda3 := (expr2 - expr16);
    FluxJacobianEigen.lambda4 := (expr2 - expr13);
    FluxJacobianEigen.lambda5 := expr2;
    FluxJacobianEigen.lambda6 := (expr2 + expr13);
    FluxJacobianEigen.lambda7 := (expr2 + expr16);
    FluxJacobianEigen.lambda8 := (expr2 + expr15);
    FluxJacobianEigen.lambda9 := ch;
  |}.

Definition yFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := (-(ch)) in
  let expr2 := (momx / rho) in
  let expr3 := (Bx * Bx) in
  let expr4 := (By * By) in
  let expr5 := (Bz * Bz) in
  let expr6 := (expr3 + expr4 + expr5) in
  let expr7 := ((sqrt expr6) / (sqrt rho)) in
  let expr8 := (expr7 * expr7) in
  let expr9 := (sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : R) * (((momx * momx) / rho) + ((momy * momy)
    / rho) + ((momz * momz) / rho))) + ((1 / 2 : R) * expr6))))) / rho)) in
  let expr10 := (expr9 * expr9) in
  let expr11 := (expr8 + expr10) in
  let expr12 := (expr11 * expr11) in
  let expr13 := (sqrt (expr3 / rho)) in
  let expr14 := (sqrt (expr12 - (4 * expr13 * expr13 * expr9 * expr9))) in
  let expr15 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr14))) in
  let expr16 := (sqrt ((1 / 2 : R) * (expr11 - expr14))) in
  let expr17 := (momy / rho) in
  let expr18 := (sqrt (expr4 / rho)) in
  let expr19 := (sqrt (expr12 - (4 * expr18 * expr18 * expr9 * expr9))) in
  let expr20 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr19))) in
  let expr21 := (sqrt ((1 / 2 : R) * (expr11 - expr19))) in
  let expr22 := (momz / rho) in
  let expr23 := (sqrt (expr5 / rho)) in
  let expr24 := (sqrt (expr12 - (4 * expr23 * expr23 * expr9 * expr9))) in
  let expr25 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr24))) in
  let expr26 := (sqrt ((1 / 2 : R) * (expr11 - expr24))) in
  {|
    FluxJacobianEigen.lambda1 := expr1;
    FluxJacobianEigen.lambda2 := (expr17 - expr20);
    FluxJacobianEigen.lambda3 := (expr17 - expr21);
    FluxJacobianEigen.lambda4 := (expr17 - expr18);
    FluxJacobianEigen.lambda5 := expr17;
    FluxJacobianEigen.lambda6 := (expr17 + expr18);
    FluxJacobianEigen.lambda7 := (expr17 + expr21);
    FluxJacobianEigen.lambda8 := (expr17 + expr20);
    FluxJacobianEigen.lambda9 := ch;
  |}.

Definition zFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := (-(ch)) in
  let expr2 := (momx / rho) in
  let expr3 := (Bx * Bx) in
  let expr4 := (By * By) in
  let expr5 := (Bz * Bz) in
  let expr6 := (expr3 + expr4 + expr5) in
  let expr7 := ((sqrt expr6) / (sqrt rho)) in
  let expr8 := (expr7 * expr7) in
  let expr9 := (sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : R) * (((momx * momx) / rho) + ((momy * momy)
    / rho) + ((momz * momz) / rho))) + ((1 / 2 : R) * expr6))))) / rho)) in
  let expr10 := (expr9 * expr9) in
  let expr11 := (expr8 + expr10) in
  let expr12 := (expr11 * expr11) in
  let expr13 := (sqrt (expr3 / rho)) in
  let expr14 := (sqrt (expr12 - (4 * expr13 * expr13 * expr9 * expr9))) in
  let expr15 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr14))) in
  let expr16 := (sqrt ((1 / 2 : R) * (expr11 - expr14))) in
  let expr17 := (momy / rho) in
  let expr18 := (sqrt (expr4 / rho)) in
  let expr19 := (sqrt (expr12 - (4 * expr18 * expr18 * expr9 * expr9))) in
  let expr20 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr19))) in
  let expr21 := (sqrt ((1 / 2 : R) * (expr11 - expr19))) in
  let expr22 := (momz / rho) in
  let expr23 := (sqrt (expr5 / rho)) in
  let expr24 := (sqrt (expr12 - (4 * expr23 * expr23 * expr9 * expr9))) in
  let expr25 := (sqrt ((1 / 2 : R) * (expr8 + expr10 + expr24))) in
  let expr26 := (sqrt ((1 / 2 : R) * (expr11 - expr24))) in
  {|
    FluxJacobianEigen.lambda1 := expr1;
    FluxJacobianEigen.lambda2 := (expr22 - expr25);
    FluxJacobianEigen.lambda3 := (expr22 - expr26);
    FluxJacobianEigen.lambda4 := (expr22 - expr23);
    FluxJacobianEigen.lambda5 := expr22;
    FluxJacobianEigen.lambda6 := (expr22 + expr23);
    FluxJacobianEigen.lambda7 := (expr22 + expr26);
    FluxJacobianEigen.lambda8 := (expr22 + expr25);
    FluxJacobianEigen.lambda9 := ch;
  |}.

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition3D.t :=
  {|
    FluxJacobianEigendecomposition3D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition3D.yFluxJacobianEigen := yFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition3D.zFluxJacobianEigen := zFluxJacobianEigenExprs C P U;
  |}.

Theorem xHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) /\
    (exists r7 : R, r7 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) /\
    (exists r8 : R, r8 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) /\
    (exists r9 : R, r9 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9)).
Proof. repeat split; [ exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9); reflexivity ].
Qed.

Theorem yHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) /\
    (exists r7 : R, r7 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) /\
    (exists r8 : R, r8 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) /\
    (exists r9 : R, r9 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9)).
Proof. repeat split; [ exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9); reflexivity ].
Qed.

Theorem zHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) /\
    (exists r7 : R, r7 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) /\
    (exists r8 : R, r8 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) /\
    (exists r9 : R, r9 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9)).
Proof. repeat split; [ exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9); reflexivity ].
Qed.

Theorem xWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu4))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu5))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu6))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu7))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu8))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu9))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu4))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu5))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu6))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu7))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu8))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu9))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem zWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu4))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu5))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu6))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu7))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu8))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda9)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu9))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module SpatialGradient.
    Record t := mk {
          rho_x : R;
  momx_x : R;
  momy_x : R;
  momz_x : R;
  Bx_x : R;
  By_x : R;
  Bz_x : R;
  energy_x : R;
  psi_x : R;
  rho_y : R;
  momx_y : R;
  momy_y : R;
  momz_y : R;
  Bx_y : R;
  By_y : R;
  Bz_y : R;
  energy_y : R;
  psi_y : R;
  rho_z : R;
  momx_z : R;
  momy_z : R;
  momz_z : R;
  Bx_z : R;
  By_z : R;
  Bz_z : R;
  energy_z : R;
  psi_z : R;
    }.
End SpatialGradient.

Module DiffusiveFlux.
    Record t := mk {
          diffusive_flux_rho : R;
  diffusive_flux_momx : R;
  diffusive_flux_momy : R;
  diffusive_flux_momz : R;
  diffusive_flux_Bx : R;
  diffusive_flux_By : R;
  diffusive_flux_Bz : R;
  diffusive_flux_energy : R;
  diffusive_flux_psi : R;
    }.
End DiffusiveFlux.

Module DiffusiveFluxes3D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
  yDiffusiveFlux : DiffusiveFlux.t;
  zDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes3D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let rho_x := DU.(SpatialGradient.rho_x) in
  let momx_x := DU.(SpatialGradient.momx_x) in
  let momy_x := DU.(SpatialGradient.momy_x) in
  let momz_x := DU.(SpatialGradient.momz_x) in
  let Bx_x := DU.(SpatialGradient.Bx_x) in
  let By_x := DU.(SpatialGradient.By_x) in
  let Bz_x := DU.(SpatialGradient.Bz_x) in
  let energy_x := DU.(SpatialGradient.energy_x) in
  let psi_x := DU.(SpatialGradient.psi_x) in
  let rho_y := DU.(SpatialGradient.rho_y) in
  let momx_y := DU.(SpatialGradient.momx_y) in
  let momy_y := DU.(SpatialGradient.momy_y) in
  let momz_y := DU.(SpatialGradient.momz_y) in
  let Bx_y := DU.(SpatialGradient.Bx_y) in
  let By_y := DU.(SpatialGradient.By_y) in
  let Bz_y := DU.(SpatialGradient.Bz_y) in
  let energy_y := DU.(SpatialGradient.energy_y) in
  let psi_y := DU.(SpatialGradient.psi_y) in
  let rho_z := DU.(SpatialGradient.rho_z) in
  let momx_z := DU.(SpatialGradient.momx_z) in
  let momy_z := DU.(SpatialGradient.momy_z) in
  let momz_z := DU.(SpatialGradient.momz_z) in
  let Bx_z := DU.(SpatialGradient.Bx_z) in
  let By_z := DU.(SpatialGradient.By_z) in
  let Bz_z := DU.(SpatialGradient.Bz_z) in
  let energy_z := DU.(SpatialGradient.energy_z) in
  let psi_z := DU.(SpatialGradient.psi_z) in

  {|
    DiffusiveFlux.diffusive_flux_rho := 0;
    DiffusiveFlux.diffusive_flux_momx := 0;
    DiffusiveFlux.diffusive_flux_momy := 0;
    DiffusiveFlux.diffusive_flux_momz := 0;
    DiffusiveFlux.diffusive_flux_Bx := 0;
    DiffusiveFlux.diffusive_flux_By := 0;
    DiffusiveFlux.diffusive_flux_Bz := 0;
    DiffusiveFlux.diffusive_flux_energy := 0;
    DiffusiveFlux.diffusive_flux_psi := 0;
  |}.

Definition yDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let rho_x := DU.(SpatialGradient.rho_x) in
  let momx_x := DU.(SpatialGradient.momx_x) in
  let momy_x := DU.(SpatialGradient.momy_x) in
  let momz_x := DU.(SpatialGradient.momz_x) in
  let Bx_x := DU.(SpatialGradient.Bx_x) in
  let By_x := DU.(SpatialGradient.By_x) in
  let Bz_x := DU.(SpatialGradient.Bz_x) in
  let energy_x := DU.(SpatialGradient.energy_x) in
  let psi_x := DU.(SpatialGradient.psi_x) in
  let rho_y := DU.(SpatialGradient.rho_y) in
  let momx_y := DU.(SpatialGradient.momx_y) in
  let momy_y := DU.(SpatialGradient.momy_y) in
  let momz_y := DU.(SpatialGradient.momz_y) in
  let Bx_y := DU.(SpatialGradient.Bx_y) in
  let By_y := DU.(SpatialGradient.By_y) in
  let Bz_y := DU.(SpatialGradient.Bz_y) in
  let energy_y := DU.(SpatialGradient.energy_y) in
  let psi_y := DU.(SpatialGradient.psi_y) in
  let rho_z := DU.(SpatialGradient.rho_z) in
  let momx_z := DU.(SpatialGradient.momx_z) in
  let momy_z := DU.(SpatialGradient.momy_z) in
  let momz_z := DU.(SpatialGradient.momz_z) in
  let Bx_z := DU.(SpatialGradient.Bx_z) in
  let By_z := DU.(SpatialGradient.By_z) in
  let Bz_z := DU.(SpatialGradient.Bz_z) in
  let energy_z := DU.(SpatialGradient.energy_z) in
  let psi_z := DU.(SpatialGradient.psi_z) in

  {|
    DiffusiveFlux.diffusive_flux_rho := 0;
    DiffusiveFlux.diffusive_flux_momx := 0;
    DiffusiveFlux.diffusive_flux_momy := 0;
    DiffusiveFlux.diffusive_flux_momz := 0;
    DiffusiveFlux.diffusive_flux_Bx := 0;
    DiffusiveFlux.diffusive_flux_By := 0;
    DiffusiveFlux.diffusive_flux_Bz := 0;
    DiffusiveFlux.diffusive_flux_energy := 0;
    DiffusiveFlux.diffusive_flux_psi := 0;
  |}.

Definition zDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let rho_x := DU.(SpatialGradient.rho_x) in
  let momx_x := DU.(SpatialGradient.momx_x) in
  let momy_x := DU.(SpatialGradient.momy_x) in
  let momz_x := DU.(SpatialGradient.momz_x) in
  let Bx_x := DU.(SpatialGradient.Bx_x) in
  let By_x := DU.(SpatialGradient.By_x) in
  let Bz_x := DU.(SpatialGradient.Bz_x) in
  let energy_x := DU.(SpatialGradient.energy_x) in
  let psi_x := DU.(SpatialGradient.psi_x) in
  let rho_y := DU.(SpatialGradient.rho_y) in
  let momx_y := DU.(SpatialGradient.momx_y) in
  let momy_y := DU.(SpatialGradient.momy_y) in
  let momz_y := DU.(SpatialGradient.momz_y) in
  let Bx_y := DU.(SpatialGradient.Bx_y) in
  let By_y := DU.(SpatialGradient.By_y) in
  let Bz_y := DU.(SpatialGradient.Bz_y) in
  let energy_y := DU.(SpatialGradient.energy_y) in
  let psi_y := DU.(SpatialGradient.psi_y) in
  let rho_z := DU.(SpatialGradient.rho_z) in
  let momx_z := DU.(SpatialGradient.momx_z) in
  let momy_z := DU.(SpatialGradient.momy_z) in
  let momz_z := DU.(SpatialGradient.momz_z) in
  let Bx_z := DU.(SpatialGradient.Bx_z) in
  let By_z := DU.(SpatialGradient.By_z) in
  let Bz_z := DU.(SpatialGradient.Bz_z) in
  let energy_z := DU.(SpatialGradient.energy_z) in
  let psi_z := DU.(SpatialGradient.psi_z) in

  {|
    DiffusiveFlux.diffusive_flux_rho := 0;
    DiffusiveFlux.diffusive_flux_momx := 0;
    DiffusiveFlux.diffusive_flux_momy := 0;
    DiffusiveFlux.diffusive_flux_momz := 0;
    DiffusiveFlux.diffusive_flux_Bx := 0;
    DiffusiveFlux.diffusive_flux_By := 0;
    DiffusiveFlux.diffusive_flux_Bz := 0;
    DiffusiveFlux.diffusive_flux_energy := 0;
    DiffusiveFlux.diffusive_flux_psi := 0;
  |}.

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes3D.t :=
  {|
    DiffusiveFluxes3D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes3D.yDiffusiveFlux := yDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes3D.zDiffusiveFlux := zDiffusiveFluxExprs C P U DU;
  |}.

Theorem xDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.rho_x := 0;
        SpatialGradient.momx_x := 0;
        SpatialGradient.momy_x := 0;
        SpatialGradient.momz_x := 0;
        SpatialGradient.Bx_x := 0;
        SpatialGradient.By_x := 0;
        SpatialGradient.Bz_x := 0;
        SpatialGradient.energy_x := 0;
        SpatialGradient.psi_x := 0;
        SpatialGradient.rho_y := 0;
        SpatialGradient.momx_y := 0;
        SpatialGradient.momy_y := 0;
        SpatialGradient.momz_y := 0;
        SpatialGradient.Bx_y := 0;
        SpatialGradient.By_y := 0;
        SpatialGradient.Bz_y := 0;
        SpatialGradient.energy_y := 0;
        SpatialGradient.psi_y := 0;
        SpatialGradient.rho_z := 0;
        SpatialGradient.momx_z := 0;
        SpatialGradient.momy_z := 0;
        SpatialGradient.momz_z := 0;
        SpatialGradient.Bx_z := 0;
        SpatialGradient.By_z := 0;
        SpatialGradient.Bz_z := 0;
        SpatialGradient.energy_z := 0;
        SpatialGradient.psi_z := 0;
      |} in
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_rho)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_momx)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_momy)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_momz)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bx)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_By)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bz)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_energy)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_psi)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.rho_x := 0;
        SpatialGradient.momx_x := 0;
        SpatialGradient.momy_x := 0;
        SpatialGradient.momz_x := 0;
        SpatialGradient.Bx_x := 0;
        SpatialGradient.By_x := 0;
        SpatialGradient.Bz_x := 0;
        SpatialGradient.energy_x := 0;
        SpatialGradient.psi_x := 0;
        SpatialGradient.rho_y := 0;
        SpatialGradient.momx_y := 0;
        SpatialGradient.momy_y := 0;
        SpatialGradient.momz_y := 0;
        SpatialGradient.Bx_y := 0;
        SpatialGradient.By_y := 0;
        SpatialGradient.Bz_y := 0;
        SpatialGradient.energy_y := 0;
        SpatialGradient.psi_y := 0;
        SpatialGradient.rho_z := 0;
        SpatialGradient.momx_z := 0;
        SpatialGradient.momy_z := 0;
        SpatialGradient.momz_z := 0;
        SpatialGradient.Bx_z := 0;
        SpatialGradient.By_z := 0;
        SpatialGradient.Bz_z := 0;
        SpatialGradient.energy_z := 0;
        SpatialGradient.psi_z := 0;
      |} in
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_rho)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_momx)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_momy)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_momz)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bx)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_By)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bz)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_energy)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_psi)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem zDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.rho_x := 0;
        SpatialGradient.momx_x := 0;
        SpatialGradient.momy_x := 0;
        SpatialGradient.momz_x := 0;
        SpatialGradient.Bx_x := 0;
        SpatialGradient.By_x := 0;
        SpatialGradient.Bz_x := 0;
        SpatialGradient.energy_x := 0;
        SpatialGradient.psi_x := 0;
        SpatialGradient.rho_y := 0;
        SpatialGradient.momx_y := 0;
        SpatialGradient.momy_y := 0;
        SpatialGradient.momz_y := 0;
        SpatialGradient.Bx_y := 0;
        SpatialGradient.By_y := 0;
        SpatialGradient.Bz_y := 0;
        SpatialGradient.energy_y := 0;
        SpatialGradient.psi_y := 0;
        SpatialGradient.rho_z := 0;
        SpatialGradient.momx_z := 0;
        SpatialGradient.momy_z := 0;
        SpatialGradient.momz_z := 0;
        SpatialGradient.Bx_z := 0;
        SpatialGradient.By_z := 0;
        SpatialGradient.Bz_z := 0;
        SpatialGradient.energy_z := 0;
        SpatialGradient.psi_z := 0;
      |} in
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_rho)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_momx)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_momy)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_momz)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bx)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_By)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bz)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_energy)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_psi)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module Source.
    Record t := mk {
          source_rho : R;
  source_momx : R;
  source_momy : R;
  source_momz : R;
  source_Bx : R;
  source_By : R;
  source_Bz : R;
  source_energy : R;
  source_psi : R;
    }.
End Source.

Definition SourceExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Source.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in

  {|
    Source.source_rho := 0;
    Source.source_momx := 0;
    Source.source_momy := 0;
    Source.source_momz := 0;
    Source.source_Bx := 0;
    Source.source_By := 0;
    Source.source_Bz := 0;
    Source.source_energy := 0;
    Source.source_psi := (-((((ch * ch) / (cp * cp)) * psi)));
  |}.

Module SourceSpeed.
    Record t := mk {
          mu1 : R;
  mu2 : R;
  mu3 : R;
  mu4 : R;
  mu5 : R;
  mu6 : R;
  mu7 : R;
  mu8 : R;
  mu9 : R;
    }.
End SourceSpeed.

Definition SourceSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in

  {|
    SourceSpeed.mu1 := 0;
    SourceSpeed.mu2 := 0;
    SourceSpeed.mu3 := 0;
    SourceSpeed.mu4 := 0;
    SourceSpeed.mu5 := 0;
    SourceSpeed.mu6 := 0;
    SourceSpeed.mu7 := 0;
    SourceSpeed.mu8 := 0;
    SourceSpeed.mu9 := (-(((ch * ch) / (cp * cp))));
  |}.

Module SourceJacobian.
    Record t := mk {
          source_rho : StateGradient.t;
  source_momx : StateGradient.t;
  source_momy : StateGradient.t;
  source_momz : StateGradient.t;
  source_Bx : StateGradient.t;
  source_By : StateGradient.t;
  source_Bz : StateGradient.t;
  source_energy : StateGradient.t;
  source_psi : StateGradient.t;
    }.
End SourceJacobian.

Definition SourceJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in
  let expr1 := (-(0)) in
  {|
    SourceJacobian.source_rho :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_momx :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_momy :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_momz :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_Bx :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_By :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_Bz :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_energy :=
      {|
        StateGradient.d_rho := 0;
        StateGradient.d_momx := 0;
        StateGradient.d_momy := 0;
        StateGradient.d_momz := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_energy := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_psi :=
      {|
        StateGradient.d_rho := expr1;
        StateGradient.d_momx := expr1;
        StateGradient.d_momy := expr1;
        StateGradient.d_momz := expr1;
        StateGradient.d_Bx := expr1;
        StateGradient.d_By := expr1;
        StateGradient.d_Bz := expr1;
        StateGradient.d_energy := expr1;
        StateGradient.d_psi := (-(((ch * ch) / (cp * cp))));
      |};
  |}.

Module SourceJacobianEigen.
    Record t := mk {
          lambda1 : R;
  lambda2 : R;
  lambda3 : R;
  lambda4 : R;
  lambda5 : R;
  lambda6 : R;
  lambda7 : R;
  lambda8 : R;
  lambda9 : R;
    }.
End SourceJacobianEigen.

Definition SourceJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let rho := U.(State.rho) in
  let momx := U.(State.momx) in
  let momy := U.(State.momy) in
  let momz := U.(State.momz) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let energy := U.(State.energy) in
  let psi := U.(State.psi) in

  {|
    SourceJacobianEigen.lambda1 := 0;
    SourceJacobianEigen.lambda2 := 0;
    SourceJacobianEigen.lambda3 := 0;
    SourceJacobianEigen.lambda4 := 0;
    SourceJacobianEigen.lambda5 := 0;
    SourceJacobianEigen.lambda6 := 0;
    SourceJacobianEigen.lambda7 := 0;
    SourceJacobianEigen.lambda8 := 0;
    SourceJacobianEigen.lambda9 := (-(((ch * ch) / (cp * cp))));
  |}.

Theorem SourceHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda6)) /\
    (exists r7 : R, r7 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda7)) /\
    (exists r8 : R, r8 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda8)) /\
    (exists r9 : R, r9 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda9)).
Proof. repeat split; [ exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda5); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda6); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda7); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda8); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda9); reflexivity] .
Qed.

Theorem SourceStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu1))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu2))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu3))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu4))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda5)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu5))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda6)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu6))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda7)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu7))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda8)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu8))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda9)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu9))).
Proof. intros;  repeat match goal with |- _ /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End hyperbolic_ideal_mhd_3d.

Module hyperbolic_ideal_mhd_3d_hll.

Import hyperbolic_ideal_mhd_3d.

Module Wave.
    Record t := mk {
          wave_rho : R;
  wave_momx : R;
  wave_momy : R;
  wave_momz : R;
  wave_Bx : R;
  wave_By : R;
  wave_Bz : R;
  wave_energy : R;
  wave_psi : R;
    }.
End Wave.

Module WaveFamily.
    Record t := mk {
          wave1 : Wave.t;
  wave2 : Wave.t;
    }.
End WaveFamily.

Module Waves3D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
  yWaveFamily : WaveFamily.t;
  zWaveFamily : WaveFamily.t;
    }.
End Waves3D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let rho_L := UL.(State.rho) in
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let expr1 := (rho_R - rho_L) in
  let expr2 := ((1 / 2 : R) * expr1) in
  let expr3 := (momx_L / rho_L) in
  let expr4 := (Bx_L * Bx_L) in
  let expr5 := (By_L * By_L) in
  let expr6 := (Bz_L * Bz_L) in
  let expr7 := (expr4 + expr5 + expr6) in
  let expr8 := ((sqrt expr7) / (sqrt rho_L)) in
  let expr9 := (expr8 * expr8) in
  let expr10 := (gas_gamma - 1) in
  let expr11 := ((momx_L * momx_L) / rho_L) in
  let expr12 := ((momy_L * momy_L) / rho_L) in
  let expr13 := ((momz_L * momz_L) / rho_L) in
  let expr14 := ((1 / 2 : R) * expr7) in
  let expr15 := (expr10 * (energy_L - (((1 / 2 : R) * (expr11 + expr12 + expr13)) + expr14))) in
  let expr16 := (sqrt ((gas_gamma * expr15) / rho_L)) in
  let expr17 := (expr16 * expr16) in
  let expr18 := (expr9 + expr17) in
  let expr19 := (expr18 * expr18) in
  let expr20 := (sqrt (expr4 / rho_L)) in
  let expr21 := (sqrt ((1 / 2 : R) * (expr9 + expr17 + (sqrt (expr19 - (4 * expr20 * expr20 * expr16 * expr16)))))) in
  let expr22 := (momx_R / rho_R) in
  let expr23 := (Bx_R * Bx_R) in
  let expr24 := (By_R * By_R) in
  let expr25 := (Bz_R * Bz_R) in
  let expr26 := (expr23 + expr24 + expr25) in
  let expr27 := ((sqrt expr26) / (sqrt rho_R)) in
  let expr28 := (expr27 * expr27) in
  let expr29 := ((momx_R * momx_R) / rho_R) in
  let expr30 := ((momy_R * momy_R) / rho_R) in
  let expr31 := ((momz_R * momz_R) / rho_R) in
  let expr32 := ((1 / 2 : R) * expr26) in
  let expr33 := (expr10 * (energy_R - (((1 / 2 : R) * (expr29 + expr30 + expr31)) + expr32))) in
  let expr34 := (sqrt ((gas_gamma * expr33) / rho_R)) in
  let expr35 := (expr34 * expr34) in
  let expr36 := (expr28 + expr35) in
  let expr37 := (expr36 * expr36) in
  let expr38 := (sqrt (expr23 / rho_R)) in
  let expr39 := (sqrt ((1 / 2 : R) * (expr28 + expr35 + (sqrt (expr37 - (4 * expr38 * expr38 * expr34 * expr34)))))) in
  let expr40 := (Rmin (expr3 - expr21) (expr22 - expr39)) in
  let expr41 := (Rmax (expr3 + expr21) (expr22 + expr39)) in
  let expr42 := (expr40 + expr41) in
  let expr43 := (momx_R - momx_L) in
  let expr44 := (expr41 - expr40) in
  let expr45 := ((((1 / 2 : R) * (expr42 * expr1)) - expr43) / expr44) in
  let expr46 := ((1 / 2 : R) * expr43) in
  let expr47 := (expr33 + expr32) in
  let expr48 := (expr15 + expr14) in
  let expr49 := ((((1 / 2 : R) * (expr42 * expr43)) - (((expr29 + expr47) - expr23) - ((expr11 + expr48) - expr4))) /
    expr44) in
  let expr50 := (momy_R - momy_L) in
  let expr51 := ((1 / 2 : R) * expr50) in
  let expr52 := ((((1 / 2 : R) * (expr42 * expr50)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L *
    momy_L) / rho_L) - (Bx_L * By_L)))) / expr44) in
  let expr53 := (momz_R - momz_L) in
  let expr54 := ((1 / 2 : R) * expr53) in
  let expr55 := ((((1 / 2 : R) * (expr42 * expr53)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L *
    momz_L) / rho_L) - (Bx_L * Bz_L)))) / expr44) in
  let expr56 := (Bx_R - Bx_L) in
  let expr57 := ((1 / 2 : R) * expr56) in
  let expr58 := (psi_R - psi_L) in
  let expr59 := ((((1 / 2 : R) * (expr42 * expr56)) - expr58) / expr44) in
  let expr60 := (By_R - By_L) in
  let expr61 := ((1 / 2 : R) * expr60) in
  let expr62 := (By_R * expr22) in
  let expr63 := (momy_R / rho_R) in
  let expr64 := (Bx_R * expr63) in
  let expr65 := (By_L * expr3) in
  let expr66 := (momy_L / rho_L) in
  let expr67 := (Bx_L * expr66) in
  let expr68 := ((((1 / 2 : R) * (expr42 * expr60)) - ((expr62 - expr64) - (expr65 - expr67))) / expr44) in
  let expr69 := (Bz_R - Bz_L) in
  let expr70 := ((1 / 2 : R) * expr69) in
  let expr71 := (Bz_R * expr22) in
  let expr72 := (momz_R / rho_R) in
  let expr73 := (Bx_R * expr72) in
  let expr74 := (Bz_L * expr3) in
  let expr75 := (momz_L / rho_L) in
  let expr76 := (Bx_L * expr75) in
  let expr77 := ((((1 / 2 : R) * (expr42 * expr69)) - ((expr71 - expr73) - (expr74 - expr76))) / expr44) in
  let expr78 := (energy_R - energy_L) in
  let expr79 := ((1 / 2 : R) * expr78) in
  let expr80 := (energy_R + expr47) in
  let expr81 := ((Bx_R * expr22) + (By_R * expr63) + (Bz_R * expr72)) in
  let expr82 := (energy_L + expr48) in
  let expr83 := ((Bx_L * expr3) + (By_L * expr66) + (Bz_L * expr75)) in
  let expr84 := ((((1 / 2 : R) * (expr42 * expr78)) - (((expr80 * expr22) - (Bx_R * expr81)) - ((expr82 * expr3) - (Bx_L
    * expr83)))) / expr44) in
  let expr85 := ((1 / 2 : R) * expr58) in
  let expr86 := (ch * ch) in
  let expr87 := ((((1 / 2 : R) * (expr42 * expr58)) - ((expr86 * Bx_R) - (expr86 * Bx_L))) / expr44) in
  let expr88 := (sqrt (expr5 / rho_L)) in
  let expr89 := (sqrt ((1 / 2 : R) * (expr9 + expr17 + (sqrt (expr19 - (4 * expr88 * expr88 * expr16 * expr16)))))) in
  let expr90 := (sqrt (expr24 / rho_R)) in
  let expr91 := (sqrt ((1 / 2 : R) * (expr28 + expr35 + (sqrt (expr37 - (4 * expr90 * expr90 * expr34 * expr34)))))) in
  let expr92 := (Rmin (expr66 - expr89) (expr63 - expr91)) in
  let expr93 := (Rmax (expr66 + expr89) (expr63 + expr91)) in
  let expr94 := (expr92 + expr93) in
  let expr95 := (expr93 - expr92) in
  let expr96 := ((((1 / 2 : R) * (expr94 * expr1)) - expr50) / expr95) in
  let expr97 := ((((1 / 2 : R) * (expr94 * expr43)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L *
    momx_L) / rho_L) - (By_L * Bx_L)))) / expr95) in
  let expr98 := ((((1 / 2 : R) * (expr94 * expr50)) - (((expr30 + expr47) - expr24) - ((expr12 + expr48) - expr5))) /
    expr95) in
  let expr99 := ((((1 / 2 : R) * (expr94 * expr53)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L *
    momz_L) / rho_L) - (By_L * Bz_L)))) / expr95) in
  let expr100 := ((((1 / 2 : R) * (expr94 * expr56)) - ((expr64 - expr62) - (expr67 - expr65))) / expr95) in
  let expr101 := ((((1 / 2 : R) * (expr94 * expr60)) - expr58) / expr95) in
  let expr102 := (Bz_R * expr63) in
  let expr103 := (By_R * expr72) in
  let expr104 := (Bz_L * expr66) in
  let expr105 := (By_L * expr75) in
  let expr106 := ((((1 / 2 : R) * (expr94 * expr69)) - ((expr102 - expr103) - (expr104 - expr105))) / expr95) in
  let expr107 := ((((1 / 2 : R) * (expr94 * expr78)) - (((expr80 * expr63) - (By_R * expr81)) - ((expr82 * expr66) -
    (By_L * expr83)))) / expr95) in
  let expr108 := ((((1 / 2 : R) * (expr94 * expr58)) - ((expr86 * By_R) - (expr86 * By_L))) / expr95) in
  let expr109 := (sqrt (expr6 / rho_L)) in
  let expr110 := (sqrt ((1 / 2 : R) * (expr9 + expr17 + (sqrt (expr19 - (4 * expr109 * expr109 * expr16 * expr16))))))
    in
  let expr111 := (sqrt (expr25 / rho_R)) in
  let expr112 := (sqrt ((1 / 2 : R) * (expr28 + expr35 + (sqrt (expr37 - (4 * expr111 * expr111 * expr34 * expr34))))))
    in
  let expr113 := (Rmin (expr75 - expr110) (expr72 - expr112)) in
  let expr114 := (Rmax (expr75 + expr110) (expr72 + expr112)) in
  let expr115 := (expr113 + expr114) in
  let expr116 := (expr114 - expr113) in
  let expr117 := ((((1 / 2 : R) * (expr115 * expr1)) - expr53) / expr116) in
  let expr118 := ((((1 / 2 : R) * (expr115 * expr43)) - ((((momz_R * momx_R) / rho_R) - (Bz_R * Bx_R)) - (((momz_L *
    momx_L) / rho_L) - (Bz_L * Bx_L)))) / expr116) in
  let expr119 := ((((1 / 2 : R) * (expr115 * expr50)) - ((((momz_R * momy_R) / rho_R) - (Bz_R * By_R)) - (((momz_L *
    momy_L) / rho_L) - (Bz_L * By_L)))) / expr116) in
  let expr120 := ((((1 / 2 : R) * (expr115 * expr53)) - (((expr31 + expr47) - expr25) - ((expr13 + expr48) - expr6))) /
    expr116) in
  let expr121 := ((((1 / 2 : R) * (expr115 * expr56)) - ((expr73 - expr71) - (expr76 - expr74))) / expr116) in
  let expr122 := ((((1 / 2 : R) * (expr115 * expr60)) - ((expr103 - expr102) - (expr105 - expr104))) / expr116) in
  let expr123 := ((((1 / 2 : R) * (expr115 * expr69)) - expr58) / expr116) in
  let expr124 := ((((1 / 2 : R) * (expr115 * expr78)) - (((expr80 * expr72) - (Bz_R * expr81)) - ((expr82 * expr75) -
    (Bz_L * expr83)))) / expr116) in
  let expr125 := ((((1 / 2 : R) * (expr115 * expr58)) - ((expr86 * Bz_R) - (expr86 * Bz_L))) / expr116) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_rho := (expr2 + expr45);
        Wave.wave_momx := (expr46 + expr49);
        Wave.wave_momy := (expr51 + expr52);
        Wave.wave_momz := (expr54 + expr55);
        Wave.wave_Bx := (expr57 + expr59);
        Wave.wave_By := (expr61 + expr68);
        Wave.wave_Bz := (expr70 + expr77);
        Wave.wave_energy := (expr79 + expr84);
        Wave.wave_psi := (expr85 + expr87);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_rho := (expr2 - expr45);
        Wave.wave_momx := (expr46 - expr49);
        Wave.wave_momy := (expr51 - expr52);
        Wave.wave_momz := (expr54 - expr55);
        Wave.wave_Bx := (expr57 - expr59);
        Wave.wave_By := (expr61 - expr68);
        Wave.wave_Bz := (expr70 - expr77);
        Wave.wave_energy := (expr79 - expr84);
        Wave.wave_psi := (expr85 - expr87);
      |};
  |}.

Definition yWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let rho_L := UL.(State.rho) in
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let expr1 := (rho_R - rho_L) in
  let expr2 := ((1 / 2 : R) * expr1) in
  let expr3 := (momx_L / rho_L) in
  let expr4 := (Bx_L * Bx_L) in
  let expr5 := (By_L * By_L) in
  let expr6 := (Bz_L * Bz_L) in
  let expr7 := (expr4 + expr5 + expr6) in
  let expr8 := ((sqrt expr7) / (sqrt rho_L)) in
  let expr9 := (expr8 * expr8) in
  let expr10 := (gas_gamma - 1) in
  let expr11 := ((momx_L * momx_L) / rho_L) in
  let expr12 := ((momy_L * momy_L) / rho_L) in
  let expr13 := ((momz_L * momz_L) / rho_L) in
  let expr14 := ((1 / 2 : R) * expr7) in
  let expr15 := (expr10 * (energy_L - (((1 / 2 : R) * (expr11 + expr12 + expr13)) + expr14))) in
  let expr16 := (sqrt ((gas_gamma * expr15) / rho_L)) in
  let expr17 := (expr16 * expr16) in
  let expr18 := (expr9 + expr17) in
  let expr19 := (expr18 * expr18) in
  let expr20 := (sqrt (expr4 / rho_L)) in
  let expr21 := (sqrt ((1 / 2 : R) * (expr9 + expr17 + (sqrt (expr19 - (4 * expr20 * expr20 * expr16 * expr16)))))) in
  let expr22 := (momx_R / rho_R) in
  let expr23 := (Bx_R * Bx_R) in
  let expr24 := (By_R * By_R) in
  let expr25 := (Bz_R * Bz_R) in
  let expr26 := (expr23 + expr24 + expr25) in
  let expr27 := ((sqrt expr26) / (sqrt rho_R)) in
  let expr28 := (expr27 * expr27) in
  let expr29 := ((momx_R * momx_R) / rho_R) in
  let expr30 := ((momy_R * momy_R) / rho_R) in
  let expr31 := ((momz_R * momz_R) / rho_R) in
  let expr32 := ((1 / 2 : R) * expr26) in
  let expr33 := (expr10 * (energy_R - (((1 / 2 : R) * (expr29 + expr30 + expr31)) + expr32))) in
  let expr34 := (sqrt ((gas_gamma * expr33) / rho_R)) in
  let expr35 := (expr34 * expr34) in
  let expr36 := (expr28 + expr35) in
  let expr37 := (expr36 * expr36) in
  let expr38 := (sqrt (expr23 / rho_R)) in
  let expr39 := (sqrt ((1 / 2 : R) * (expr28 + expr35 + (sqrt (expr37 - (4 * expr38 * expr38 * expr34 * expr34)))))) in
  let expr40 := (Rmin (expr3 - expr21) (expr22 - expr39)) in
  let expr41 := (Rmax (expr3 + expr21) (expr22 + expr39)) in
  let expr42 := (expr40 + expr41) in
  let expr43 := (momx_R - momx_L) in
  let expr44 := (expr41 - expr40) in
  let expr45 := ((((1 / 2 : R) * (expr42 * expr1)) - expr43) / expr44) in
  let expr46 := ((1 / 2 : R) * expr43) in
  let expr47 := (expr33 + expr32) in
  let expr48 := (expr15 + expr14) in
  let expr49 := ((((1 / 2 : R) * (expr42 * expr43)) - (((expr29 + expr47) - expr23) - ((expr11 + expr48) - expr4))) /
    expr44) in
  let expr50 := (momy_R - momy_L) in
  let expr51 := ((1 / 2 : R) * expr50) in
  let expr52 := ((((1 / 2 : R) * (expr42 * expr50)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L *
    momy_L) / rho_L) - (Bx_L * By_L)))) / expr44) in
  let expr53 := (momz_R - momz_L) in
  let expr54 := ((1 / 2 : R) * expr53) in
  let expr55 := ((((1 / 2 : R) * (expr42 * expr53)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L *
    momz_L) / rho_L) - (Bx_L * Bz_L)))) / expr44) in
  let expr56 := (Bx_R - Bx_L) in
  let expr57 := ((1 / 2 : R) * expr56) in
  let expr58 := (psi_R - psi_L) in
  let expr59 := ((((1 / 2 : R) * (expr42 * expr56)) - expr58) / expr44) in
  let expr60 := (By_R - By_L) in
  let expr61 := ((1 / 2 : R) * expr60) in
  let expr62 := (By_R * expr22) in
  let expr63 := (momy_R / rho_R) in
  let expr64 := (Bx_R * expr63) in
  let expr65 := (By_L * expr3) in
  let expr66 := (momy_L / rho_L) in
  let expr67 := (Bx_L * expr66) in
  let expr68 := ((((1 / 2 : R) * (expr42 * expr60)) - ((expr62 - expr64) - (expr65 - expr67))) / expr44) in
  let expr69 := (Bz_R - Bz_L) in
  let expr70 := ((1 / 2 : R) * expr69) in
  let expr71 := (Bz_R * expr22) in
  let expr72 := (momz_R / rho_R) in
  let expr73 := (Bx_R * expr72) in
  let expr74 := (Bz_L * expr3) in
  let expr75 := (momz_L / rho_L) in
  let expr76 := (Bx_L * expr75) in
  let expr77 := ((((1 / 2 : R) * (expr42 * expr69)) - ((expr71 - expr73) - (expr74 - expr76))) / expr44) in
  let expr78 := (energy_R - energy_L) in
  let expr79 := ((1 / 2 : R) * expr78) in
  let expr80 := (energy_R + expr47) in
  let expr81 := ((Bx_R * expr22) + (By_R * expr63) + (Bz_R * expr72)) in
  let expr82 := (energy_L + expr48) in
  let expr83 := ((Bx_L * expr3) + (By_L * expr66) + (Bz_L * expr75)) in
  let expr84 := ((((1 / 2 : R) * (expr42 * expr78)) - (((expr80 * expr22) - (Bx_R * expr81)) - ((expr82 * expr3) - (Bx_L
    * expr83)))) / expr44) in
  let expr85 := ((1 / 2 : R) * expr58) in
  let expr86 := (ch * ch) in
  let expr87 := ((((1 / 2 : R) * (expr42 * expr58)) - ((expr86 * Bx_R) - (expr86 * Bx_L))) / expr44) in
  let expr88 := (sqrt (expr5 / rho_L)) in
  let expr89 := (sqrt ((1 / 2 : R) * (expr9 + expr17 + (sqrt (expr19 - (4 * expr88 * expr88 * expr16 * expr16)))))) in
  let expr90 := (sqrt (expr24 / rho_R)) in
  let expr91 := (sqrt ((1 / 2 : R) * (expr28 + expr35 + (sqrt (expr37 - (4 * expr90 * expr90 * expr34 * expr34)))))) in
  let expr92 := (Rmin (expr66 - expr89) (expr63 - expr91)) in
  let expr93 := (Rmax (expr66 + expr89) (expr63 + expr91)) in
  let expr94 := (expr92 + expr93) in
  let expr95 := (expr93 - expr92) in
  let expr96 := ((((1 / 2 : R) * (expr94 * expr1)) - expr50) / expr95) in
  let expr97 := ((((1 / 2 : R) * (expr94 * expr43)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L *
    momx_L) / rho_L) - (By_L * Bx_L)))) / expr95) in
  let expr98 := ((((1 / 2 : R) * (expr94 * expr50)) - (((expr30 + expr47) - expr24) - ((expr12 + expr48) - expr5))) /
    expr95) in
  let expr99 := ((((1 / 2 : R) * (expr94 * expr53)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L *
    momz_L) / rho_L) - (By_L * Bz_L)))) / expr95) in
  let expr100 := ((((1 / 2 : R) * (expr94 * expr56)) - ((expr64 - expr62) - (expr67 - expr65))) / expr95) in
  let expr101 := ((((1 / 2 : R) * (expr94 * expr60)) - expr58) / expr95) in
  let expr102 := (Bz_R * expr63) in
  let expr103 := (By_R * expr72) in
  let expr104 := (Bz_L * expr66) in
  let expr105 := (By_L * expr75) in
  let expr106 := ((((1 / 2 : R) * (expr94 * expr69)) - ((expr102 - expr103) - (expr104 - expr105))) / expr95) in
  let expr107 := ((((1 / 2 : R) * (expr94 * expr78)) - (((expr80 * expr63) - (By_R * expr81)) - ((expr82 * expr66) -
    (By_L * expr83)))) / expr95) in
  let expr108 := ((((1 / 2 : R) * (expr94 * expr58)) - ((expr86 * By_R) - (expr86 * By_L))) / expr95) in
  let expr109 := (sqrt (expr6 / rho_L)) in
  let expr110 := (sqrt ((1 / 2 : R) * (expr9 + expr17 + (sqrt (expr19 - (4 * expr109 * expr109 * expr16 * expr16))))))
    in
  let expr111 := (sqrt (expr25 / rho_R)) in
  let expr112 := (sqrt ((1 / 2 : R) * (expr28 + expr35 + (sqrt (expr37 - (4 * expr111 * expr111 * expr34 * expr34))))))
    in
  let expr113 := (Rmin (expr75 - expr110) (expr72 - expr112)) in
  let expr114 := (Rmax (expr75 + expr110) (expr72 + expr112)) in
  let expr115 := (expr113 + expr114) in
  let expr116 := (expr114 - expr113) in
  let expr117 := ((((1 / 2 : R) * (expr115 * expr1)) - expr53) / expr116) in
  let expr118 := ((((1 / 2 : R) * (expr115 * expr43)) - ((((momz_R * momx_R) / rho_R) - (Bz_R * Bx_R)) - (((momz_L *
    momx_L) / rho_L) - (Bz_L * Bx_L)))) / expr116) in
  let expr119 := ((((1 / 2 : R) * (expr115 * expr50)) - ((((momz_R * momy_R) / rho_R) - (Bz_R * By_R)) - (((momz_L *
    momy_L) / rho_L) - (Bz_L * By_L)))) / expr116) in
  let expr120 := ((((1 / 2 : R) * (expr115 * expr53)) - (((expr31 + expr47) - expr25) - ((expr13 + expr48) - expr6))) /
    expr116) in
  let expr121 := ((((1 / 2 : R) * (expr115 * expr56)) - ((expr73 - expr71) - (expr76 - expr74))) / expr116) in
  let expr122 := ((((1 / 2 : R) * (expr115 * expr60)) - ((expr103 - expr102) - (expr105 - expr104))) / expr116) in
  let expr123 := ((((1 / 2 : R) * (expr115 * expr69)) - expr58) / expr116) in
  let expr124 := ((((1 / 2 : R) * (expr115 * expr78)) - (((expr80 * expr72) - (Bz_R * expr81)) - ((expr82 * expr75) -
    (Bz_L * expr83)))) / expr116) in
  let expr125 := ((((1 / 2 : R) * (expr115 * expr58)) - ((expr86 * Bz_R) - (expr86 * Bz_L))) / expr116) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_rho := (expr2 + expr96);
        Wave.wave_momx := (expr46 + expr97);
        Wave.wave_momy := (expr51 + expr98);
        Wave.wave_momz := (expr54 + expr99);
        Wave.wave_Bx := (expr57 + expr100);
        Wave.wave_By := (expr61 + expr101);
        Wave.wave_Bz := (expr70 + expr106);
        Wave.wave_energy := (expr79 + expr107);
        Wave.wave_psi := (expr85 + expr108);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_rho := (expr2 - expr96);
        Wave.wave_momx := (expr46 - expr97);
        Wave.wave_momy := (expr51 - expr98);
        Wave.wave_momz := (expr54 - expr99);
        Wave.wave_Bx := (expr57 - expr100);
        Wave.wave_By := (expr61 - expr101);
        Wave.wave_Bz := (expr70 - expr106);
        Wave.wave_energy := (expr79 - expr107);
        Wave.wave_psi := (expr85 - expr108);
      |};
  |}.

Definition zWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let rho_L := UL.(State.rho) in
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let expr1 := (rho_R - rho_L) in
  let expr2 := ((1 / 2 : R) * expr1) in
  let expr3 := (momx_L / rho_L) in
  let expr4 := (Bx_L * Bx_L) in
  let expr5 := (By_L * By_L) in
  let expr6 := (Bz_L * Bz_L) in
  let expr7 := (expr4 + expr5 + expr6) in
  let expr8 := ((sqrt expr7) / (sqrt rho_L)) in
  let expr9 := (expr8 * expr8) in
  let expr10 := (gas_gamma - 1) in
  let expr11 := ((momx_L * momx_L) / rho_L) in
  let expr12 := ((momy_L * momy_L) / rho_L) in
  let expr13 := ((momz_L * momz_L) / rho_L) in
  let expr14 := ((1 / 2 : R) * expr7) in
  let expr15 := (expr10 * (energy_L - (((1 / 2 : R) * (expr11 + expr12 + expr13)) + expr14))) in
  let expr16 := (sqrt ((gas_gamma * expr15) / rho_L)) in
  let expr17 := (expr16 * expr16) in
  let expr18 := (expr9 + expr17) in
  let expr19 := (expr18 * expr18) in
  let expr20 := (sqrt (expr4 / rho_L)) in
  let expr21 := (sqrt ((1 / 2 : R) * (expr9 + expr17 + (sqrt (expr19 - (4 * expr20 * expr20 * expr16 * expr16)))))) in
  let expr22 := (momx_R / rho_R) in
  let expr23 := (Bx_R * Bx_R) in
  let expr24 := (By_R * By_R) in
  let expr25 := (Bz_R * Bz_R) in
  let expr26 := (expr23 + expr24 + expr25) in
  let expr27 := ((sqrt expr26) / (sqrt rho_R)) in
  let expr28 := (expr27 * expr27) in
  let expr29 := ((momx_R * momx_R) / rho_R) in
  let expr30 := ((momy_R * momy_R) / rho_R) in
  let expr31 := ((momz_R * momz_R) / rho_R) in
  let expr32 := ((1 / 2 : R) * expr26) in
  let expr33 := (expr10 * (energy_R - (((1 / 2 : R) * (expr29 + expr30 + expr31)) + expr32))) in
  let expr34 := (sqrt ((gas_gamma * expr33) / rho_R)) in
  let expr35 := (expr34 * expr34) in
  let expr36 := (expr28 + expr35) in
  let expr37 := (expr36 * expr36) in
  let expr38 := (sqrt (expr23 / rho_R)) in
  let expr39 := (sqrt ((1 / 2 : R) * (expr28 + expr35 + (sqrt (expr37 - (4 * expr38 * expr38 * expr34 * expr34)))))) in
  let expr40 := (Rmin (expr3 - expr21) (expr22 - expr39)) in
  let expr41 := (Rmax (expr3 + expr21) (expr22 + expr39)) in
  let expr42 := (expr40 + expr41) in
  let expr43 := (momx_R - momx_L) in
  let expr44 := (expr41 - expr40) in
  let expr45 := ((((1 / 2 : R) * (expr42 * expr1)) - expr43) / expr44) in
  let expr46 := ((1 / 2 : R) * expr43) in
  let expr47 := (expr33 + expr32) in
  let expr48 := (expr15 + expr14) in
  let expr49 := ((((1 / 2 : R) * (expr42 * expr43)) - (((expr29 + expr47) - expr23) - ((expr11 + expr48) - expr4))) /
    expr44) in
  let expr50 := (momy_R - momy_L) in
  let expr51 := ((1 / 2 : R) * expr50) in
  let expr52 := ((((1 / 2 : R) * (expr42 * expr50)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L *
    momy_L) / rho_L) - (Bx_L * By_L)))) / expr44) in
  let expr53 := (momz_R - momz_L) in
  let expr54 := ((1 / 2 : R) * expr53) in
  let expr55 := ((((1 / 2 : R) * (expr42 * expr53)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L *
    momz_L) / rho_L) - (Bx_L * Bz_L)))) / expr44) in
  let expr56 := (Bx_R - Bx_L) in
  let expr57 := ((1 / 2 : R) * expr56) in
  let expr58 := (psi_R - psi_L) in
  let expr59 := ((((1 / 2 : R) * (expr42 * expr56)) - expr58) / expr44) in
  let expr60 := (By_R - By_L) in
  let expr61 := ((1 / 2 : R) * expr60) in
  let expr62 := (By_R * expr22) in
  let expr63 := (momy_R / rho_R) in
  let expr64 := (Bx_R * expr63) in
  let expr65 := (By_L * expr3) in
  let expr66 := (momy_L / rho_L) in
  let expr67 := (Bx_L * expr66) in
  let expr68 := ((((1 / 2 : R) * (expr42 * expr60)) - ((expr62 - expr64) - (expr65 - expr67))) / expr44) in
  let expr69 := (Bz_R - Bz_L) in
  let expr70 := ((1 / 2 : R) * expr69) in
  let expr71 := (Bz_R * expr22) in
  let expr72 := (momz_R / rho_R) in
  let expr73 := (Bx_R * expr72) in
  let expr74 := (Bz_L * expr3) in
  let expr75 := (momz_L / rho_L) in
  let expr76 := (Bx_L * expr75) in
  let expr77 := ((((1 / 2 : R) * (expr42 * expr69)) - ((expr71 - expr73) - (expr74 - expr76))) / expr44) in
  let expr78 := (energy_R - energy_L) in
  let expr79 := ((1 / 2 : R) * expr78) in
  let expr80 := (energy_R + expr47) in
  let expr81 := ((Bx_R * expr22) + (By_R * expr63) + (Bz_R * expr72)) in
  let expr82 := (energy_L + expr48) in
  let expr83 := ((Bx_L * expr3) + (By_L * expr66) + (Bz_L * expr75)) in
  let expr84 := ((((1 / 2 : R) * (expr42 * expr78)) - (((expr80 * expr22) - (Bx_R * expr81)) - ((expr82 * expr3) - (Bx_L
    * expr83)))) / expr44) in
  let expr85 := ((1 / 2 : R) * expr58) in
  let expr86 := (ch * ch) in
  let expr87 := ((((1 / 2 : R) * (expr42 * expr58)) - ((expr86 * Bx_R) - (expr86 * Bx_L))) / expr44) in
  let expr88 := (sqrt (expr5 / rho_L)) in
  let expr89 := (sqrt ((1 / 2 : R) * (expr9 + expr17 + (sqrt (expr19 - (4 * expr88 * expr88 * expr16 * expr16)))))) in
  let expr90 := (sqrt (expr24 / rho_R)) in
  let expr91 := (sqrt ((1 / 2 : R) * (expr28 + expr35 + (sqrt (expr37 - (4 * expr90 * expr90 * expr34 * expr34)))))) in
  let expr92 := (Rmin (expr66 - expr89) (expr63 - expr91)) in
  let expr93 := (Rmax (expr66 + expr89) (expr63 + expr91)) in
  let expr94 := (expr92 + expr93) in
  let expr95 := (expr93 - expr92) in
  let expr96 := ((((1 / 2 : R) * (expr94 * expr1)) - expr50) / expr95) in
  let expr97 := ((((1 / 2 : R) * (expr94 * expr43)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L *
    momx_L) / rho_L) - (By_L * Bx_L)))) / expr95) in
  let expr98 := ((((1 / 2 : R) * (expr94 * expr50)) - (((expr30 + expr47) - expr24) - ((expr12 + expr48) - expr5))) /
    expr95) in
  let expr99 := ((((1 / 2 : R) * (expr94 * expr53)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L *
    momz_L) / rho_L) - (By_L * Bz_L)))) / expr95) in
  let expr100 := ((((1 / 2 : R) * (expr94 * expr56)) - ((expr64 - expr62) - (expr67 - expr65))) / expr95) in
  let expr101 := ((((1 / 2 : R) * (expr94 * expr60)) - expr58) / expr95) in
  let expr102 := (Bz_R * expr63) in
  let expr103 := (By_R * expr72) in
  let expr104 := (Bz_L * expr66) in
  let expr105 := (By_L * expr75) in
  let expr106 := ((((1 / 2 : R) * (expr94 * expr69)) - ((expr102 - expr103) - (expr104 - expr105))) / expr95) in
  let expr107 := ((((1 / 2 : R) * (expr94 * expr78)) - (((expr80 * expr63) - (By_R * expr81)) - ((expr82 * expr66) -
    (By_L * expr83)))) / expr95) in
  let expr108 := ((((1 / 2 : R) * (expr94 * expr58)) - ((expr86 * By_R) - (expr86 * By_L))) / expr95) in
  let expr109 := (sqrt (expr6 / rho_L)) in
  let expr110 := (sqrt ((1 / 2 : R) * (expr9 + expr17 + (sqrt (expr19 - (4 * expr109 * expr109 * expr16 * expr16))))))
    in
  let expr111 := (sqrt (expr25 / rho_R)) in
  let expr112 := (sqrt ((1 / 2 : R) * (expr28 + expr35 + (sqrt (expr37 - (4 * expr111 * expr111 * expr34 * expr34))))))
    in
  let expr113 := (Rmin (expr75 - expr110) (expr72 - expr112)) in
  let expr114 := (Rmax (expr75 + expr110) (expr72 + expr112)) in
  let expr115 := (expr113 + expr114) in
  let expr116 := (expr114 - expr113) in
  let expr117 := ((((1 / 2 : R) * (expr115 * expr1)) - expr53) / expr116) in
  let expr118 := ((((1 / 2 : R) * (expr115 * expr43)) - ((((momz_R * momx_R) / rho_R) - (Bz_R * Bx_R)) - (((momz_L *
    momx_L) / rho_L) - (Bz_L * Bx_L)))) / expr116) in
  let expr119 := ((((1 / 2 : R) * (expr115 * expr50)) - ((((momz_R * momy_R) / rho_R) - (Bz_R * By_R)) - (((momz_L *
    momy_L) / rho_L) - (Bz_L * By_L)))) / expr116) in
  let expr120 := ((((1 / 2 : R) * (expr115 * expr53)) - (((expr31 + expr47) - expr25) - ((expr13 + expr48) - expr6))) /
    expr116) in
  let expr121 := ((((1 / 2 : R) * (expr115 * expr56)) - ((expr73 - expr71) - (expr76 - expr74))) / expr116) in
  let expr122 := ((((1 / 2 : R) * (expr115 * expr60)) - ((expr103 - expr102) - (expr105 - expr104))) / expr116) in
  let expr123 := ((((1 / 2 : R) * (expr115 * expr69)) - expr58) / expr116) in
  let expr124 := ((((1 / 2 : R) * (expr115 * expr78)) - (((expr80 * expr72) - (Bz_R * expr81)) - ((expr82 * expr75) -
    (Bz_L * expr83)))) / expr116) in
  let expr125 := ((((1 / 2 : R) * (expr115 * expr58)) - ((expr86 * Bz_R) - (expr86 * Bz_L))) / expr116) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_rho := (expr2 + expr117);
        Wave.wave_momx := (expr46 + expr118);
        Wave.wave_momy := (expr51 + expr119);
        Wave.wave_momz := (expr54 + expr120);
        Wave.wave_Bx := (expr57 + expr121);
        Wave.wave_By := (expr61 + expr122);
        Wave.wave_Bz := (expr70 + expr123);
        Wave.wave_energy := (expr79 + expr124);
        Wave.wave_psi := (expr85 + expr125);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_rho := (expr2 - expr117);
        Wave.wave_momx := (expr46 - expr118);
        Wave.wave_momy := (expr51 - expr119);
        Wave.wave_momz := (expr54 - expr120);
        Wave.wave_Bx := (expr57 - expr121);
        Wave.wave_By := (expr61 - expr122);
        Wave.wave_Bz := (expr70 - expr123);
        Wave.wave_energy := (expr79 - expr124);
        Wave.wave_psi := (expr85 - expr125);
      |};
  |}.

Definition waves (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves3D.t :=
  {|
    Waves3D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
    Waves3D.yWaveFamily := yWaveFamilyExprs CL CR UL UR P;
    Waves3D.zWaveFamily := zWaveFamilyExprs CL CR UL UR P;
  |}.

Theorem xWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_rho)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_rho)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_momx)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_momx)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_momy)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_momy)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_momz)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_momz)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bx)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bx)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_By)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_By)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bz)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bz)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_energy)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_energy)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_psi)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_psi)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem yWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_rho)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_rho)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_momx)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_momx)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_momy)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_momy)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_momz)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_momz)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bx)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bx)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_By)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_By)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bz)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bz)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_energy)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_energy)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_psi)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_psi)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem zWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_rho)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_rho)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_momx)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_momx)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_momy)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_momy)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_momz)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_momz)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bx)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bx)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_By)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_By)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bz)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bz)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_energy)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_energy)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_psi)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_psi)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module StateJump.
    Record t := mk {
          jump_rho : R;
  jump_momx : R;
  jump_momy : R;
  jump_momz : R;
  jump_Bx : R;
  jump_By : R;
  jump_Bz : R;
  jump_energy : R;
  jump_psi : R;
    }.
End StateJump.

Module StateJumps3D.
    Record t := mk {
          xStateJump : StateJump.t;
  yStateJump : StateJump.t;
  zStateJump : StateJump.t;
    }.
End StateJumps3D.

Definition xStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let rho_L := UL.(State.rho) in
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  {|
    StateJump.jump_rho := rho_R - rho_L;
    StateJump.jump_momx := momx_R - momx_L;
    StateJump.jump_momy := momy_R - momy_L;
    StateJump.jump_momz := momz_R - momz_L;
    StateJump.jump_Bx := Bx_R - Bx_L;
    StateJump.jump_By := By_R - By_L;
    StateJump.jump_Bz := Bz_R - Bz_L;
    StateJump.jump_energy := energy_R - energy_L;
    StateJump.jump_psi := psi_R - psi_L;
  |}.

Definition yStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let rho_L := UL.(State.rho) in
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  {|
    StateJump.jump_rho := rho_R - rho_L;
    StateJump.jump_momx := momx_R - momx_L;
    StateJump.jump_momy := momy_R - momy_L;
    StateJump.jump_momz := momz_R - momz_L;
    StateJump.jump_Bx := Bx_R - Bx_L;
    StateJump.jump_By := By_R - By_L;
    StateJump.jump_Bz := Bz_R - Bz_L;
    StateJump.jump_energy := energy_R - energy_L;
    StateJump.jump_psi := psi_R - psi_L;
  |}.

Definition zStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let rho_L := UL.(State.rho) in
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  {|
    StateJump.jump_rho := rho_R - rho_L;
    StateJump.jump_momx := momx_R - momx_L;
    StateJump.jump_momy := momy_R - momy_L;
    StateJump.jump_momz := momz_R - momz_L;
    StateJump.jump_Bx := Bx_R - Bx_L;
    StateJump.jump_By := By_R - By_L;
    StateJump.jump_Bz := Bz_R - Bz_L;
    StateJump.jump_energy := energy_R - energy_L;
    StateJump.jump_psi := psi_R - psi_L;
  |}.

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps3D.t :=
  {|
    StateJumps3D.xStateJump := xStateJumpExprs UL UR;
    StateJumps3D.yStateJump := yStateJumpExprs UL UR;
    StateJumps3D.zStateJump := zStateJumpExprs UL UR;
  |}.

Module WaveSum.
    Record t := mk {
          wave_sum_rho : R;
  wave_sum_momx : R;
  wave_sum_momy : R;
  wave_sum_momz : R;
  wave_sum_Bx : R;
  wave_sum_By : R;
  wave_sum_Bz : R;
  wave_sum_energy : R;
  wave_sum_psi : R;
    }.
End WaveSum.

Module WaveSums3D.
    Record t := mk {
          xWaveSum : WaveSum.t;
  yWaveSum : WaveSum.t;
  zWaveSum : WaveSum.t;
    }.
End WaveSums3D.

Definition xWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_rho := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho);
    WaveSum.wave_sum_momx := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx);
    WaveSum.wave_sum_momy := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy);
    WaveSum.wave_sum_momz := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz);
    WaveSum.wave_sum_Bx := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx);
    WaveSum.wave_sum_By := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By);
    WaveSum.wave_sum_Bz := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz);
    WaveSum.wave_sum_energy := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy);
    WaveSum.wave_sum_psi := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi)
  |}.

Definition yWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_rho := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho);
    WaveSum.wave_sum_momx := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx);
    WaveSum.wave_sum_momy := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy);
    WaveSum.wave_sum_momz := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz);
    WaveSum.wave_sum_Bx := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx);
    WaveSum.wave_sum_By := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By);
    WaveSum.wave_sum_Bz := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz);
    WaveSum.wave_sum_energy := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy);
    WaveSum.wave_sum_psi := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi)
  |}.

Definition zWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_rho := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho);
    WaveSum.wave_sum_momx := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx);
    WaveSum.wave_sum_momy := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy);
    WaveSum.wave_sum_momz := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz);
    WaveSum.wave_sum_Bx := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx);
    WaveSum.wave_sum_By := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By);
    WaveSum.wave_sum_Bz := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz);
    WaveSum.wave_sum_energy := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy);
    WaveSum.wave_sum_psi := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi)
  |}.

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums3D.t :=
  {|
    WaveSums3D.xWaveSum := xWaveSumExprs CL CR UL UR P;
    WaveSums3D.yWaveSum := yWaveSumExprs CL CR UL UR P;
    WaveSums3D.zWaveSum := zWaveSumExprs CL CR UL UR P;
  |}.

Theorem xWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((xStateJumpExprs UL UR).(StateJump.jump_rho) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_rho)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_momx) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_momx)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_momy) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_momy)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_momz) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_momz)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Bx) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bx)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_By) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_By)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Bz) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bz)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_energy) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_energy)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_psi) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_psi)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem yWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((yStateJumpExprs UL UR).(StateJump.jump_rho) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_rho)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_momx) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_momx)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_momy) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_momy)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_momz) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_momz)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_Bx) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bx)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_By) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_By)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_Bz) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bz)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_energy) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_energy)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_psi) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_psi)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem zWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((zStateJumpExprs UL UR).(StateJump.jump_rho) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_rho)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_momx) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_momx)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_momy) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_momy)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_momz) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_momz)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_Bx) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bx)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_By) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_By)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_Bz) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bz)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_energy) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_energy)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_psi) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_psi)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module SpeedFamily.
    Record t := mk {
          speed1 : R;
  speed2 : R;
    }.
End SpeedFamily.

Module Speeds3D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
  ySpeedFamily : SpeedFamily.t;
  zSpeedFamily : SpeedFamily.t;
    }.
End Speeds3D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let rho_L := UL.(State.rho) in
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let expr1 := (momx_L / rho_L) in
  let expr2 := (Bx_L * Bx_L) in
  let expr3 := (By_L * By_L) in
  let expr4 := (Bz_L * Bz_L) in
  let expr5 := (expr2 + expr3 + expr4) in
  let expr6 := ((sqrt expr5) / (sqrt rho_L)) in
  let expr7 := (expr6 * expr6) in
  let expr8 := (gas_gamma - 1) in
  let expr9 := (sqrt ((gas_gamma * (expr8 * (energy_L - (((1 / 2 : R) * (((momx_L * momx_L) / rho_L) + ((momy_L *
    momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : R) * expr5))))) / rho_L)) in
  let expr10 := (expr9 * expr9) in
  let expr11 := (expr7 + expr10) in
  let expr12 := (expr11 * expr11) in
  let expr13 := (sqrt (expr2 / rho_L)) in
  let expr14 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr13 * expr13 * expr9 * expr9)))))) in
  let expr15 := (momx_R / rho_R) in
  let expr16 := (Bx_R * Bx_R) in
  let expr17 := (By_R * By_R) in
  let expr18 := (Bz_R * Bz_R) in
  let expr19 := (expr16 + expr17 + expr18) in
  let expr20 := ((sqrt expr19) / (sqrt rho_R)) in
  let expr21 := (expr20 * expr20) in
  let expr22 := (sqrt ((gas_gamma * (expr8 * (energy_R - (((1 / 2 : R) * (((momx_R * momx_R) / rho_R) + ((momy_R *
    momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : R) * expr19))))) / rho_R)) in
  let expr23 := (expr22 * expr22) in
  let expr24 := (expr21 + expr23) in
  let expr25 := (expr24 * expr24) in
  let expr26 := (sqrt (expr16 / rho_R)) in
  let expr27 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr26 * expr26 * expr22 * expr22)))))) in
  let expr28 := (momy_L / rho_L) in
  let expr29 := (sqrt (expr3 / rho_L)) in
  let expr30 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr29 * expr29 * expr9 * expr9)))))) in
  let expr31 := (momy_R / rho_R) in
  let expr32 := (sqrt (expr17 / rho_R)) in
  let expr33 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr32 * expr32 * expr22 * expr22)))))) in
  let expr34 := (momz_L / rho_L) in
  let expr35 := (sqrt (expr4 / rho_L)) in
  let expr36 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr35 * expr35 * expr9 * expr9)))))) in
  let expr37 := (momz_R / rho_R) in
  let expr38 := (sqrt (expr18 / rho_R)) in
  let expr39 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr38 * expr38 * expr22 * expr22)))))) in
  {|
    SpeedFamily.speed1 := (Rmin (expr1 - expr14) (expr15 - expr27));
    SpeedFamily.speed2 := (Rmax (expr1 + expr14) (expr15 + expr27));
  |}.

Definition ySpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let rho_L := UL.(State.rho) in
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let expr1 := (momx_L / rho_L) in
  let expr2 := (Bx_L * Bx_L) in
  let expr3 := (By_L * By_L) in
  let expr4 := (Bz_L * Bz_L) in
  let expr5 := (expr2 + expr3 + expr4) in
  let expr6 := ((sqrt expr5) / (sqrt rho_L)) in
  let expr7 := (expr6 * expr6) in
  let expr8 := (gas_gamma - 1) in
  let expr9 := (sqrt ((gas_gamma * (expr8 * (energy_L - (((1 / 2 : R) * (((momx_L * momx_L) / rho_L) + ((momy_L *
    momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : R) * expr5))))) / rho_L)) in
  let expr10 := (expr9 * expr9) in
  let expr11 := (expr7 + expr10) in
  let expr12 := (expr11 * expr11) in
  let expr13 := (sqrt (expr2 / rho_L)) in
  let expr14 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr13 * expr13 * expr9 * expr9)))))) in
  let expr15 := (momx_R / rho_R) in
  let expr16 := (Bx_R * Bx_R) in
  let expr17 := (By_R * By_R) in
  let expr18 := (Bz_R * Bz_R) in
  let expr19 := (expr16 + expr17 + expr18) in
  let expr20 := ((sqrt expr19) / (sqrt rho_R)) in
  let expr21 := (expr20 * expr20) in
  let expr22 := (sqrt ((gas_gamma * (expr8 * (energy_R - (((1 / 2 : R) * (((momx_R * momx_R) / rho_R) + ((momy_R *
    momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : R) * expr19))))) / rho_R)) in
  let expr23 := (expr22 * expr22) in
  let expr24 := (expr21 + expr23) in
  let expr25 := (expr24 * expr24) in
  let expr26 := (sqrt (expr16 / rho_R)) in
  let expr27 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr26 * expr26 * expr22 * expr22)))))) in
  let expr28 := (momy_L / rho_L) in
  let expr29 := (sqrt (expr3 / rho_L)) in
  let expr30 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr29 * expr29 * expr9 * expr9)))))) in
  let expr31 := (momy_R / rho_R) in
  let expr32 := (sqrt (expr17 / rho_R)) in
  let expr33 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr32 * expr32 * expr22 * expr22)))))) in
  let expr34 := (momz_L / rho_L) in
  let expr35 := (sqrt (expr4 / rho_L)) in
  let expr36 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr35 * expr35 * expr9 * expr9)))))) in
  let expr37 := (momz_R / rho_R) in
  let expr38 := (sqrt (expr18 / rho_R)) in
  let expr39 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr38 * expr38 * expr22 * expr22)))))) in
  {|
    SpeedFamily.speed1 := (Rmin (expr28 - expr30) (expr31 - expr33));
    SpeedFamily.speed2 := (Rmax (expr28 + expr30) (expr31 + expr33));
  |}.

Definition zSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let rho_L := UL.(State.rho) in
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let expr1 := (momx_L / rho_L) in
  let expr2 := (Bx_L * Bx_L) in
  let expr3 := (By_L * By_L) in
  let expr4 := (Bz_L * Bz_L) in
  let expr5 := (expr2 + expr3 + expr4) in
  let expr6 := ((sqrt expr5) / (sqrt rho_L)) in
  let expr7 := (expr6 * expr6) in
  let expr8 := (gas_gamma - 1) in
  let expr9 := (sqrt ((gas_gamma * (expr8 * (energy_L - (((1 / 2 : R) * (((momx_L * momx_L) / rho_L) + ((momy_L *
    momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : R) * expr5))))) / rho_L)) in
  let expr10 := (expr9 * expr9) in
  let expr11 := (expr7 + expr10) in
  let expr12 := (expr11 * expr11) in
  let expr13 := (sqrt (expr2 / rho_L)) in
  let expr14 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr13 * expr13 * expr9 * expr9)))))) in
  let expr15 := (momx_R / rho_R) in
  let expr16 := (Bx_R * Bx_R) in
  let expr17 := (By_R * By_R) in
  let expr18 := (Bz_R * Bz_R) in
  let expr19 := (expr16 + expr17 + expr18) in
  let expr20 := ((sqrt expr19) / (sqrt rho_R)) in
  let expr21 := (expr20 * expr20) in
  let expr22 := (sqrt ((gas_gamma * (expr8 * (energy_R - (((1 / 2 : R) * (((momx_R * momx_R) / rho_R) + ((momy_R *
    momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : R) * expr19))))) / rho_R)) in
  let expr23 := (expr22 * expr22) in
  let expr24 := (expr21 + expr23) in
  let expr25 := (expr24 * expr24) in
  let expr26 := (sqrt (expr16 / rho_R)) in
  let expr27 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr26 * expr26 * expr22 * expr22)))))) in
  let expr28 := (momy_L / rho_L) in
  let expr29 := (sqrt (expr3 / rho_L)) in
  let expr30 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr29 * expr29 * expr9 * expr9)))))) in
  let expr31 := (momy_R / rho_R) in
  let expr32 := (sqrt (expr17 / rho_R)) in
  let expr33 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr32 * expr32 * expr22 * expr22)))))) in
  let expr34 := (momz_L / rho_L) in
  let expr35 := (sqrt (expr4 / rho_L)) in
  let expr36 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr35 * expr35 * expr9 * expr9)))))) in
  let expr37 := (momz_R / rho_R) in
  let expr38 := (sqrt (expr18 / rho_R)) in
  let expr39 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr38 * expr38 * expr22 * expr22)))))) in
  {|
    SpeedFamily.speed1 := (Rmin (expr34 - expr36) (expr37 - expr39));
    SpeedFamily.speed2 := (Rmax (expr34 + expr36) (expr37 + expr39));
  |}.

Definition speeds (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds3D.t :=
  {|
    Speeds3D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
    Speeds3D.ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P;
    Speeds3D.zSpeedFamily := zSpeedFamilyExprs CL CR UL UR P;
  |}.

Module Fluctuation.
    Record t := mk {
          fluctuation_rho : R;
  fluctuation_momx : R;
  fluctuation_momy : R;
  fluctuation_momz : R;
  fluctuation_Bx : R;
  fluctuation_By : R;
  fluctuation_Bz : R;
  fluctuation_energy : R;
  fluctuation_psi : R;
    }.
End Fluctuation.

Module Fluctuations3D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
  yFluctuation : Fluctuation.t;
  zFluctuation : Fluctuation.t;
    }.
End Fluctuations3D.

Definition xLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_rho := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momx := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momy := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momz := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_energy := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition yLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_rho := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momx := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momy := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momz := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_energy := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition zLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_rho := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momx := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momy := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momz := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_energy := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition xRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_rho := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momx := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momy := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momz := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_energy := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition yRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_rho := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momx := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momy := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momz := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_energy := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition zRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_rho := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momx := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momy := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_momz := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_energy := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations3D.t :=
  {|
    Fluctuations3D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
    Fluctuations3D.yFluctuation := yLeftFluctuationExprs CL CR UL UR P;
    Fluctuations3D.zFluctuation := zLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations3D.t :=
  {|
    Fluctuations3D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
    Fluctuations3D.yFluctuation := yRightFluctuationExprs CL CR UL UR P;
    Fluctuations3D.zFluctuation := zRightFluctuationExprs CL CR UL UR P;
  |}.

Theorem xLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_rho)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_momx)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_momy)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_momz)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_energy)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem yLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_rho)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_momx)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_momy)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_momz)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_energy)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem zLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_rho)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_momx)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_momy)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_momz)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_energy)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem xRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_rho)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_momx)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_momy)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_momz)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_energy)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem yRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_rho)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_momx)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_momy)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_momz)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_energy)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem zRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_rho)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_momx)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_momy)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_momz)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_energy)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module FluxJump.
    Record t := mk {
          flux_jump_rho : R;
  flux_jump_momx : R;
  flux_jump_momy : R;
  flux_jump_momz : R;
  flux_jump_Bx : R;
  flux_jump_By : R;
  flux_jump_Bz : R;
  flux_jump_energy : R;
  flux_jump_psi : R;
    }.
End FluxJump.

Module FluxJumps3D.
    Record t := mk {
          xFluxJump : FluxJump.t;
  yFluxJump : FluxJump.t;
  zFluxJump : FluxJump.t;
    }.
End FluxJumps3D.

Definition xFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_rho := (xFluxExprs CR P UR).(Flux.flux_rho) - (xFluxExprs CL P UL).(Flux.flux_rho);
    FluxJump.flux_jump_momx := (xFluxExprs CR P UR).(Flux.flux_momx) - (xFluxExprs CL P UL).(Flux.flux_momx);
    FluxJump.flux_jump_momy := (xFluxExprs CR P UR).(Flux.flux_momy) - (xFluxExprs CL P UL).(Flux.flux_momy);
    FluxJump.flux_jump_momz := (xFluxExprs CR P UR).(Flux.flux_momz) - (xFluxExprs CL P UL).(Flux.flux_momz);
    FluxJump.flux_jump_Bx := (xFluxExprs CR P UR).(Flux.flux_Bx) - (xFluxExprs CL P UL).(Flux.flux_Bx);
    FluxJump.flux_jump_By := (xFluxExprs CR P UR).(Flux.flux_By) - (xFluxExprs CL P UL).(Flux.flux_By);
    FluxJump.flux_jump_Bz := (xFluxExprs CR P UR).(Flux.flux_Bz) - (xFluxExprs CL P UL).(Flux.flux_Bz);
    FluxJump.flux_jump_energy := (xFluxExprs CR P UR).(Flux.flux_energy) - (xFluxExprs CL P UL).(Flux.flux_energy);
    FluxJump.flux_jump_psi := (xFluxExprs CR P UR).(Flux.flux_psi) - (xFluxExprs CL P UL).(Flux.flux_psi)
  |}.

Definition yFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_rho := (yFluxExprs CR P UR).(Flux.flux_rho) - (yFluxExprs CL P UL).(Flux.flux_rho);
    FluxJump.flux_jump_momx := (yFluxExprs CR P UR).(Flux.flux_momx) - (yFluxExprs CL P UL).(Flux.flux_momx);
    FluxJump.flux_jump_momy := (yFluxExprs CR P UR).(Flux.flux_momy) - (yFluxExprs CL P UL).(Flux.flux_momy);
    FluxJump.flux_jump_momz := (yFluxExprs CR P UR).(Flux.flux_momz) - (yFluxExprs CL P UL).(Flux.flux_momz);
    FluxJump.flux_jump_Bx := (yFluxExprs CR P UR).(Flux.flux_Bx) - (yFluxExprs CL P UL).(Flux.flux_Bx);
    FluxJump.flux_jump_By := (yFluxExprs CR P UR).(Flux.flux_By) - (yFluxExprs CL P UL).(Flux.flux_By);
    FluxJump.flux_jump_Bz := (yFluxExprs CR P UR).(Flux.flux_Bz) - (yFluxExprs CL P UL).(Flux.flux_Bz);
    FluxJump.flux_jump_energy := (yFluxExprs CR P UR).(Flux.flux_energy) - (yFluxExprs CL P UL).(Flux.flux_energy);
    FluxJump.flux_jump_psi := (yFluxExprs CR P UR).(Flux.flux_psi) - (yFluxExprs CL P UL).(Flux.flux_psi)
  |}.

Definition zFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_rho := (zFluxExprs CR P UR).(Flux.flux_rho) - (zFluxExprs CL P UL).(Flux.flux_rho);
    FluxJump.flux_jump_momx := (zFluxExprs CR P UR).(Flux.flux_momx) - (zFluxExprs CL P UL).(Flux.flux_momx);
    FluxJump.flux_jump_momy := (zFluxExprs CR P UR).(Flux.flux_momy) - (zFluxExprs CL P UL).(Flux.flux_momy);
    FluxJump.flux_jump_momz := (zFluxExprs CR P UR).(Flux.flux_momz) - (zFluxExprs CL P UL).(Flux.flux_momz);
    FluxJump.flux_jump_Bx := (zFluxExprs CR P UR).(Flux.flux_Bx) - (zFluxExprs CL P UL).(Flux.flux_Bx);
    FluxJump.flux_jump_By := (zFluxExprs CR P UR).(Flux.flux_By) - (zFluxExprs CL P UL).(Flux.flux_By);
    FluxJump.flux_jump_Bz := (zFluxExprs CR P UR).(Flux.flux_Bz) - (zFluxExprs CL P UL).(Flux.flux_Bz);
    FluxJump.flux_jump_energy := (zFluxExprs CR P UR).(Flux.flux_energy) - (zFluxExprs CL P UL).(Flux.flux_energy);
    FluxJump.flux_jump_psi := (zFluxExprs CR P UR).(Flux.flux_psi) - (zFluxExprs CL P UL).(Flux.flux_psi)
  |}.

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps3D.t :=
  {|
    FluxJumps3D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
    FluxJumps3D.yFluxJump := yFluxJumpExprs CL CR UL UR P;
    FluxJumps3D.zFluxJump := zFluxJumpExprs CL CR UL UR P;
  |}.

Module FluctuationSum.
    Record t := mk {
          fluctuation_sum_rho : R;
  fluctuation_sum_momx : R;
  fluctuation_sum_momy : R;
  fluctuation_sum_momz : R;
  fluctuation_sum_Bx : R;
  fluctuation_sum_By : R;
  fluctuation_sum_Bz : R;
  fluctuation_sum_energy : R;
  fluctuation_sum_psi : R;
    }.
End FluctuationSum.

Module FluctuationSums3D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
  yFluctuationSum : FluctuationSum.t;
  zFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums3D.

Definition xFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_rho := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_rho) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_rho);
    FluctuationSum.fluctuation_sum_momx := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momx) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momx);
    FluctuationSum.fluctuation_sum_momy := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momy) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momy);
    FluctuationSum.fluctuation_sum_momz := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momz) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momz);
    FluctuationSum.fluctuation_sum_Bx := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx);
    FluctuationSum.fluctuation_sum_By := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By);
    FluctuationSum.fluctuation_sum_Bz := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz);
    FluctuationSum.fluctuation_sum_energy := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_energy) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_energy);
    FluctuationSum.fluctuation_sum_psi := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi)
  |}.

Definition yFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_rho := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_rho) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_rho);
    FluctuationSum.fluctuation_sum_momx := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momx) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momx);
    FluctuationSum.fluctuation_sum_momy := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momy) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momy);
    FluctuationSum.fluctuation_sum_momz := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momz) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momz);
    FluctuationSum.fluctuation_sum_Bx := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx);
    FluctuationSum.fluctuation_sum_By := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By);
    FluctuationSum.fluctuation_sum_Bz := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz);
    FluctuationSum.fluctuation_sum_energy := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_energy) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_energy);
    FluctuationSum.fluctuation_sum_psi := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi)
  |}.

Definition zFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_rho := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_rho) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_rho);
    FluctuationSum.fluctuation_sum_momx := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momx) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momx);
    FluctuationSum.fluctuation_sum_momy := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momy) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momy);
    FluctuationSum.fluctuation_sum_momz := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momz) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_momz);
    FluctuationSum.fluctuation_sum_Bx := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx);
    FluctuationSum.fluctuation_sum_By := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By);
    FluctuationSum.fluctuation_sum_Bz := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz);
    FluctuationSum.fluctuation_sum_energy := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_energy) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_energy);
    FluctuationSum.fluctuation_sum_psi := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi)
  |}.

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums3D.t :=
  {|
    FluctuationSums3D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
    FluctuationSums3D.yFluctuationSum := yFluctuationSumExprs CL CR UL UR P;
    FluctuationSums3D.zFluctuationSum := zFluctuationSumExprs CL CR UL UR P;
  |}.

Lemma two_wave_flux_jump (sL sR J F w1 w2 : R) :
  sR - sL <> 0 ->
  w1 = (1 / 2) * J + ((1 / 2) * ((sL + sR) * J) - F) / (sR - sL) ->
  w2 = (1 / 2) * J - ((1 / 2) * ((sL + sR) * J) - F) / (sR - sL) ->
  F = w1 * sL + w2 * sR.
Proof. intros gap -> ->. field. exact gap. Qed.

Lemma Rinv_sym_gap (a : R) : / (a - - a) = (1 / 2) * / a.
Proof.
  replace (a - - a) with (2 * a) by ring.
  rewrite Rinv_mult. f_equal. field.
Qed.

Theorem xFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let y_L := CL.(Coordinates.y) in
      let y_R := CR.(Coordinates.y) in
      let z_L := CL.(Coordinates.z) in
      let z_R := CR.(Coordinates.z) in
      let rho_L := UL.(State.rho) in
      let rho_R := UR.(State.rho) in
      let momx_L := UL.(State.momx) in
      let momx_R := UR.(State.momx) in
      let momy_L := UL.(State.momy) in
      let momy_R := UR.(State.momy) in
      let momz_L := UL.(State.momz) in
      let momz_R := UR.(State.momz) in
      let Bx_L := UL.(State.Bx) in
      let Bx_R := UR.(State.Bx) in
      let By_L := UL.(State.By) in
      let By_R := UR.(State.By) in
      let Bz_L := UL.(State.Bz) in
      let Bz_R := UR.(State.Bz) in
      let energy_L := UL.(State.energy) in
      let energy_R := UR.(State.energy) in
      let psi_L := UL.(State.psi) in
      let psi_R := UR.(State.psi) in
      let gas_gamma := P.(Parameters.gas_gamma) in
      let ch := P.(Parameters.ch) in
      let cp := P.(Parameters.cp) in
      let expr1 := (momx_L / rho_L) in
      let expr2 := (Bx_L * Bx_L) in
      let expr3 := (By_L * By_L) in
      let expr4 := (Bz_L * Bz_L) in
      let expr5 := (expr2 + expr3 + expr4) in
      let expr6 := ((sqrt expr5) / (sqrt rho_L)) in
      let expr7 := (expr6 * expr6) in
      let expr8 := (gas_gamma - 1) in
      let expr9 := (sqrt ((gas_gamma * (expr8 * (energy_L - (((1 / 2 : R) * (((momx_L * momx_L) / rho_L) + ((momy_L *
        momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : R) * expr5))))) / rho_L)) in
      let expr10 := (expr9 * expr9) in
      let expr11 := (expr7 + expr10) in
      let expr12 := (expr11 * expr11) in
      let expr13 := (sqrt (expr2 / rho_L)) in
      let expr14 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr13 * expr13 * expr9 * expr9)))))) in
      let expr15 := (momx_R / rho_R) in
      let expr16 := (Bx_R * Bx_R) in
      let expr17 := (By_R * By_R) in
      let expr18 := (Bz_R * Bz_R) in
      let expr19 := (expr16 + expr17 + expr18) in
      let expr20 := ((sqrt expr19) / (sqrt rho_R)) in
      let expr21 := (expr20 * expr20) in
      let expr22 := (sqrt ((gas_gamma * (expr8 * (energy_R - (((1 / 2 : R) * (((momx_R * momx_R) / rho_R) + ((momy_R *
        momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : R) * expr19))))) / rho_R)) in
      let expr23 := (expr22 * expr22) in
      let expr24 := (expr21 + expr23) in
      let expr25 := (expr24 * expr24) in
      let expr26 := (sqrt (expr16 / rho_R)) in
      let expr27 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr26 * expr26 * expr22 * expr22))))))
        in
      let expr28 := (momy_L / rho_L) in
      let expr29 := (sqrt (expr3 / rho_L)) in
      let expr30 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr29 * expr29 * expr9 * expr9)))))) in
      let expr31 := (momy_R / rho_R) in
      let expr32 := (sqrt (expr17 / rho_R)) in
      let expr33 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr32 * expr32 * expr22 * expr22))))))
        in
      let expr34 := (momz_L / rho_L) in
      let expr35 := (sqrt (expr4 / rho_L)) in
      let expr36 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr35 * expr35 * expr9 * expr9)))))) in
      let expr37 := (momz_R / rho_R) in
      let expr38 := (sqrt (expr18 / rho_R)) in
      let expr39 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr38 * expr38 * expr22 * expr22))))))
        in
      ((Rmax (expr1 + expr14) (expr15 + expr27)) - (Rmin (expr1 - expr14) (expr15 - expr27)) <> 0))) :    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_rho) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_rho)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_momx) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_momx)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_momy) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_momy)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_momz) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_momz)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bx) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bx)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_By) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_By)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bz) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bz)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_energy) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_energy)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_psi) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_psi)).
Proof.
  set (sL := (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_rho (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_rho Fluctuation.fluctuation_rho];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_momx (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_momx Fluctuation.fluctuation_momx];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_momy (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_momy Fluctuation.fluctuation_momy];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_momz (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_momz Fluctuation.fluctuation_momz];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bx (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bx Fluctuation.fluctuation_Bx];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_By (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_By Fluctuation.fluctuation_By];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bz (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bz Fluctuation.fluctuation_Bz];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_energy (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_energy Fluctuation.fluctuation_energy];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_psi (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_psi Fluctuation.fluctuation_psi];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

Theorem yFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let y_L := CL.(Coordinates.y) in
      let y_R := CR.(Coordinates.y) in
      let z_L := CL.(Coordinates.z) in
      let z_R := CR.(Coordinates.z) in
      let rho_L := UL.(State.rho) in
      let rho_R := UR.(State.rho) in
      let momx_L := UL.(State.momx) in
      let momx_R := UR.(State.momx) in
      let momy_L := UL.(State.momy) in
      let momy_R := UR.(State.momy) in
      let momz_L := UL.(State.momz) in
      let momz_R := UR.(State.momz) in
      let Bx_L := UL.(State.Bx) in
      let Bx_R := UR.(State.Bx) in
      let By_L := UL.(State.By) in
      let By_R := UR.(State.By) in
      let Bz_L := UL.(State.Bz) in
      let Bz_R := UR.(State.Bz) in
      let energy_L := UL.(State.energy) in
      let energy_R := UR.(State.energy) in
      let psi_L := UL.(State.psi) in
      let psi_R := UR.(State.psi) in
      let gas_gamma := P.(Parameters.gas_gamma) in
      let ch := P.(Parameters.ch) in
      let cp := P.(Parameters.cp) in
      let expr1 := (momx_L / rho_L) in
      let expr2 := (Bx_L * Bx_L) in
      let expr3 := (By_L * By_L) in
      let expr4 := (Bz_L * Bz_L) in
      let expr5 := (expr2 + expr3 + expr4) in
      let expr6 := ((sqrt expr5) / (sqrt rho_L)) in
      let expr7 := (expr6 * expr6) in
      let expr8 := (gas_gamma - 1) in
      let expr9 := (sqrt ((gas_gamma * (expr8 * (energy_L - (((1 / 2 : R) * (((momx_L * momx_L) / rho_L) + ((momy_L *
        momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : R) * expr5))))) / rho_L)) in
      let expr10 := (expr9 * expr9) in
      let expr11 := (expr7 + expr10) in
      let expr12 := (expr11 * expr11) in
      let expr13 := (sqrt (expr2 / rho_L)) in
      let expr14 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr13 * expr13 * expr9 * expr9)))))) in
      let expr15 := (momx_R / rho_R) in
      let expr16 := (Bx_R * Bx_R) in
      let expr17 := (By_R * By_R) in
      let expr18 := (Bz_R * Bz_R) in
      let expr19 := (expr16 + expr17 + expr18) in
      let expr20 := ((sqrt expr19) / (sqrt rho_R)) in
      let expr21 := (expr20 * expr20) in
      let expr22 := (sqrt ((gas_gamma * (expr8 * (energy_R - (((1 / 2 : R) * (((momx_R * momx_R) / rho_R) + ((momy_R *
        momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : R) * expr19))))) / rho_R)) in
      let expr23 := (expr22 * expr22) in
      let expr24 := (expr21 + expr23) in
      let expr25 := (expr24 * expr24) in
      let expr26 := (sqrt (expr16 / rho_R)) in
      let expr27 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr26 * expr26 * expr22 * expr22))))))
        in
      let expr28 := (momy_L / rho_L) in
      let expr29 := (sqrt (expr3 / rho_L)) in
      let expr30 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr29 * expr29 * expr9 * expr9)))))) in
      let expr31 := (momy_R / rho_R) in
      let expr32 := (sqrt (expr17 / rho_R)) in
      let expr33 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr32 * expr32 * expr22 * expr22))))))
        in
      let expr34 := (momz_L / rho_L) in
      let expr35 := (sqrt (expr4 / rho_L)) in
      let expr36 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr35 * expr35 * expr9 * expr9)))))) in
      let expr37 := (momz_R / rho_R) in
      let expr38 := (sqrt (expr18 / rho_R)) in
      let expr39 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr38 * expr38 * expr22 * expr22))))))
        in
      ((Rmax (expr28 + expr30) (expr31 + expr33)) - (Rmin (expr28 - expr30) (expr31 - expr33)) <> 0))) :    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_rho) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_rho)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_momx) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_momx)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_momy) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_momy)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_momz) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_momz)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bx) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bx)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_By) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_By)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bz) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bz)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_energy) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_energy)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_psi) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_psi)).
Proof.
  set (sL := (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_rho (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_rho Fluctuation.fluctuation_rho];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_momx (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_momx Fluctuation.fluctuation_momx];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_momy (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_momy Fluctuation.fluctuation_momy];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_momz (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_momz Fluctuation.fluctuation_momz];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bx (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bx Fluctuation.fluctuation_Bx];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_By (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_By Fluctuation.fluctuation_By];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bz (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bz Fluctuation.fluctuation_Bz];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_energy (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_energy Fluctuation.fluctuation_energy];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_psi (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_psi Fluctuation.fluctuation_psi];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

Theorem zFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let y_L := CL.(Coordinates.y) in
      let y_R := CR.(Coordinates.y) in
      let z_L := CL.(Coordinates.z) in
      let z_R := CR.(Coordinates.z) in
      let rho_L := UL.(State.rho) in
      let rho_R := UR.(State.rho) in
      let momx_L := UL.(State.momx) in
      let momx_R := UR.(State.momx) in
      let momy_L := UL.(State.momy) in
      let momy_R := UR.(State.momy) in
      let momz_L := UL.(State.momz) in
      let momz_R := UR.(State.momz) in
      let Bx_L := UL.(State.Bx) in
      let Bx_R := UR.(State.Bx) in
      let By_L := UL.(State.By) in
      let By_R := UR.(State.By) in
      let Bz_L := UL.(State.Bz) in
      let Bz_R := UR.(State.Bz) in
      let energy_L := UL.(State.energy) in
      let energy_R := UR.(State.energy) in
      let psi_L := UL.(State.psi) in
      let psi_R := UR.(State.psi) in
      let gas_gamma := P.(Parameters.gas_gamma) in
      let ch := P.(Parameters.ch) in
      let cp := P.(Parameters.cp) in
      let expr1 := (momx_L / rho_L) in
      let expr2 := (Bx_L * Bx_L) in
      let expr3 := (By_L * By_L) in
      let expr4 := (Bz_L * Bz_L) in
      let expr5 := (expr2 + expr3 + expr4) in
      let expr6 := ((sqrt expr5) / (sqrt rho_L)) in
      let expr7 := (expr6 * expr6) in
      let expr8 := (gas_gamma - 1) in
      let expr9 := (sqrt ((gas_gamma * (expr8 * (energy_L - (((1 / 2 : R) * (((momx_L * momx_L) / rho_L) + ((momy_L *
        momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : R) * expr5))))) / rho_L)) in
      let expr10 := (expr9 * expr9) in
      let expr11 := (expr7 + expr10) in
      let expr12 := (expr11 * expr11) in
      let expr13 := (sqrt (expr2 / rho_L)) in
      let expr14 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr13 * expr13 * expr9 * expr9)))))) in
      let expr15 := (momx_R / rho_R) in
      let expr16 := (Bx_R * Bx_R) in
      let expr17 := (By_R * By_R) in
      let expr18 := (Bz_R * Bz_R) in
      let expr19 := (expr16 + expr17 + expr18) in
      let expr20 := ((sqrt expr19) / (sqrt rho_R)) in
      let expr21 := (expr20 * expr20) in
      let expr22 := (sqrt ((gas_gamma * (expr8 * (energy_R - (((1 / 2 : R) * (((momx_R * momx_R) / rho_R) + ((momy_R *
        momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : R) * expr19))))) / rho_R)) in
      let expr23 := (expr22 * expr22) in
      let expr24 := (expr21 + expr23) in
      let expr25 := (expr24 * expr24) in
      let expr26 := (sqrt (expr16 / rho_R)) in
      let expr27 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr26 * expr26 * expr22 * expr22))))))
        in
      let expr28 := (momy_L / rho_L) in
      let expr29 := (sqrt (expr3 / rho_L)) in
      let expr30 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr29 * expr29 * expr9 * expr9)))))) in
      let expr31 := (momy_R / rho_R) in
      let expr32 := (sqrt (expr17 / rho_R)) in
      let expr33 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr32 * expr32 * expr22 * expr22))))))
        in
      let expr34 := (momz_L / rho_L) in
      let expr35 := (sqrt (expr4 / rho_L)) in
      let expr36 := (sqrt ((1 / 2 : R) * (expr7 + expr10 + (sqrt (expr12 - (4 * expr35 * expr35 * expr9 * expr9)))))) in
      let expr37 := (momz_R / rho_R) in
      let expr38 := (sqrt (expr18 / rho_R)) in
      let expr39 := (sqrt ((1 / 2 : R) * (expr21 + expr23 + (sqrt (expr25 - (4 * expr38 * expr38 * expr22 * expr22))))))
        in
      ((Rmax (expr34 + expr36) (expr37 + expr39)) - (Rmin (expr34 - expr36) (expr37 - expr39)) <> 0))) :    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_rho) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_rho)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_momx) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_momx)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_momy) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_momy)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_momz) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_momz)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bx) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bx)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_By) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_By)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bz) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bz)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_energy) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_energy)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_psi) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_psi)).
Proof.
  set (sL := (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_rho (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_rho Fluctuation.fluctuation_rho];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_rho) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_rho));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_momx (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_momx Fluctuation.fluctuation_momx];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momx) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_momy (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_momy Fluctuation.fluctuation_momy];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momy) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momy));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_momz (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_momz Fluctuation.fluctuation_momz];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_momz) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_momz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bx (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bx Fluctuation.fluctuation_Bx];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_By (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_By Fluctuation.fluctuation_By];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bz (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bz Fluctuation.fluctuation_Bz];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_energy (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_energy Fluctuation.fluctuation_energy];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_energy) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_energy));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_psi (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_psi Fluctuation.fluctuation_psi];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

End hyperbolic_ideal_mhd_3d_hll.

Module hyperbolic_ideal_mhd_3d_minmod.

Import hyperbolic_ideal_mhd_3d.

Module Reconstruction.
    Record t := mk {
          reconstruction_rho : R;
  reconstruction_momx : R;
  reconstruction_momy : R;
  reconstruction_momz : R;
  reconstruction_Bx : R;
  reconstruction_By : R;
  reconstruction_Bz : R;
  reconstruction_energy : R;
  reconstruction_psi : R;
    }.
End Reconstruction.

Module Reconstruction3D.
    Record t := mk {
          xReconstruction : Reconstruction.t;
  yReconstruction : Reconstruction.t;
  zReconstruction : Reconstruction.t;
    }.
End Reconstruction3D.

Definition xLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in 
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in 
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let rho_L := UL.(State.rho) in 
  let rho := U.(State.rho) in
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in 
  let momx := U.(State.momx) in
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in 
  let momy := U.(State.momy) in
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in 
  let momz := U.(State.momz) in
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in 
  let Bx := U.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in 
  let By := U.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in 
  let Bz := U.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in 
  let energy := U.(State.energy) in
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in 
  let psi := U.(State.psi) in
  let psi_R := UR.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    Reconstruction.reconstruction_rho := (rho - ((1 / 2 : R) * ((Rmax 0 (Rmin (rho - rho_L) (rho_R - rho))) + (Rmin 0
      (Rmax (rho - rho_L) (rho_R - rho))))));
    Reconstruction.reconstruction_momx := (momx - ((1 / 2 : R) * ((Rmax 0 (Rmin (momx - momx_L) (momx_R - momx))) +
      (Rmin 0 (Rmax (momx - momx_L) (momx_R - momx))))));
    Reconstruction.reconstruction_momy := (momy - ((1 / 2 : R) * ((Rmax 0 (Rmin (momy - momy_L) (momy_R - momy))) +
      (Rmin 0 (Rmax (momy - momy_L) (momy_R - momy))))));
    Reconstruction.reconstruction_momz := (momz - ((1 / 2 : R) * ((Rmax 0 (Rmin (momz - momz_L) (momz_R - momz))) +
      (Rmin 0 (Rmax (momz - momz_L) (momz_R - momz))))));
    Reconstruction.reconstruction_Bx := (Bx - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By - ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_energy := (energy - ((1 / 2 : R) * ((Rmax 0 (Rmin (energy - energy_L) (energy_R -
      energy))) + (Rmin 0 (Rmax (energy - energy_L) (energy_R - energy))))));
    Reconstruction.reconstruction_psi := (psi - ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))))
  |}.

Definition yLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in 
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in 
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let rho_L := UL.(State.rho) in 
  let rho := U.(State.rho) in
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in 
  let momx := U.(State.momx) in
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in 
  let momy := U.(State.momy) in
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in 
  let momz := U.(State.momz) in
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in 
  let Bx := U.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in 
  let By := U.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in 
  let Bz := U.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in 
  let energy := U.(State.energy) in
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in 
  let psi := U.(State.psi) in
  let psi_R := UR.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    Reconstruction.reconstruction_rho := (rho - ((1 / 2 : R) * ((Rmax 0 (Rmin (rho - rho_L) (rho_R - rho))) + (Rmin 0
      (Rmax (rho - rho_L) (rho_R - rho))))));
    Reconstruction.reconstruction_momx := (momx - ((1 / 2 : R) * ((Rmax 0 (Rmin (momx - momx_L) (momx_R - momx))) +
      (Rmin 0 (Rmax (momx - momx_L) (momx_R - momx))))));
    Reconstruction.reconstruction_momy := (momy - ((1 / 2 : R) * ((Rmax 0 (Rmin (momy - momy_L) (momy_R - momy))) +
      (Rmin 0 (Rmax (momy - momy_L) (momy_R - momy))))));
    Reconstruction.reconstruction_momz := (momz - ((1 / 2 : R) * ((Rmax 0 (Rmin (momz - momz_L) (momz_R - momz))) +
      (Rmin 0 (Rmax (momz - momz_L) (momz_R - momz))))));
    Reconstruction.reconstruction_Bx := (Bx - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By - ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_energy := (energy - ((1 / 2 : R) * ((Rmax 0 (Rmin (energy - energy_L) (energy_R -
      energy))) + (Rmin 0 (Rmax (energy - energy_L) (energy_R - energy))))));
    Reconstruction.reconstruction_psi := (psi - ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))))
  |}.

Definition zLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in 
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in 
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let rho_L := UL.(State.rho) in 
  let rho := U.(State.rho) in
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in 
  let momx := U.(State.momx) in
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in 
  let momy := U.(State.momy) in
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in 
  let momz := U.(State.momz) in
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in 
  let Bx := U.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in 
  let By := U.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in 
  let Bz := U.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in 
  let energy := U.(State.energy) in
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in 
  let psi := U.(State.psi) in
  let psi_R := UR.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    Reconstruction.reconstruction_rho := (rho - ((1 / 2 : R) * ((Rmax 0 (Rmin (rho - rho_L) (rho_R - rho))) + (Rmin 0
      (Rmax (rho - rho_L) (rho_R - rho))))));
    Reconstruction.reconstruction_momx := (momx - ((1 / 2 : R) * ((Rmax 0 (Rmin (momx - momx_L) (momx_R - momx))) +
      (Rmin 0 (Rmax (momx - momx_L) (momx_R - momx))))));
    Reconstruction.reconstruction_momy := (momy - ((1 / 2 : R) * ((Rmax 0 (Rmin (momy - momy_L) (momy_R - momy))) +
      (Rmin 0 (Rmax (momy - momy_L) (momy_R - momy))))));
    Reconstruction.reconstruction_momz := (momz - ((1 / 2 : R) * ((Rmax 0 (Rmin (momz - momz_L) (momz_R - momz))) +
      (Rmin 0 (Rmax (momz - momz_L) (momz_R - momz))))));
    Reconstruction.reconstruction_Bx := (Bx - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By - ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_energy := (energy - ((1 / 2 : R) * ((Rmax 0 (Rmin (energy - energy_L) (energy_R -
      energy))) + (Rmin 0 (Rmax (energy - energy_L) (energy_R - energy))))));
    Reconstruction.reconstruction_psi := (psi - ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))))
  |}.

Definition xRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let rho_L := UL.(State.rho) in
  let rho := U.(State.rho) in 
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in
  let momx := U.(State.momx) in 
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in
  let momy := U.(State.momy) in 
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in
  let momz := U.(State.momz) in 
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in
  let Bx := U.(State.Bx) in 
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By := U.(State.By) in 
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz := U.(State.Bz) in 
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in
  let energy := U.(State.energy) in 
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in
  let psi := U.(State.psi) in 
  let psi_R := UR.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in 
  let ch := P.(Parameters.ch) in 
  let cp := P.(Parameters.cp) in 
  {|
    Reconstruction.reconstruction_rho := (rho + ((1 / 2 : R) * ((Rmax 0 (Rmin (rho - rho_L) (rho_R - rho))) + (Rmin 0
      (Rmax (rho - rho_L) (rho_R - rho))))));
    Reconstruction.reconstruction_momx := (momx + ((1 / 2 : R) * ((Rmax 0 (Rmin (momx - momx_L) (momx_R - momx))) +
      (Rmin 0 (Rmax (momx - momx_L) (momx_R - momx))))));
    Reconstruction.reconstruction_momy := (momy + ((1 / 2 : R) * ((Rmax 0 (Rmin (momy - momy_L) (momy_R - momy))) +
      (Rmin 0 (Rmax (momy - momy_L) (momy_R - momy))))));
    Reconstruction.reconstruction_momz := (momz + ((1 / 2 : R) * ((Rmax 0 (Rmin (momz - momz_L) (momz_R - momz))) +
      (Rmin 0 (Rmax (momz - momz_L) (momz_R - momz))))));
    Reconstruction.reconstruction_Bx := (Bx + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By + ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_energy := (energy + ((1 / 2 : R) * ((Rmax 0 (Rmin (energy - energy_L) (energy_R -
      energy))) + (Rmin 0 (Rmax (energy - energy_L) (energy_R - energy))))));
    Reconstruction.reconstruction_psi := (psi + ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))))
  |}.

Definition yRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let rho_L := UL.(State.rho) in
  let rho := U.(State.rho) in 
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in
  let momx := U.(State.momx) in 
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in
  let momy := U.(State.momy) in 
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in
  let momz := U.(State.momz) in 
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in
  let Bx := U.(State.Bx) in 
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By := U.(State.By) in 
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz := U.(State.Bz) in 
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in
  let energy := U.(State.energy) in 
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in
  let psi := U.(State.psi) in 
  let psi_R := UR.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in 
  let ch := P.(Parameters.ch) in 
  let cp := P.(Parameters.cp) in 
  {|
    Reconstruction.reconstruction_rho := (rho + ((1 / 2 : R) * ((Rmax 0 (Rmin (rho - rho_L) (rho_R - rho))) + (Rmin 0
      (Rmax (rho - rho_L) (rho_R - rho))))));
    Reconstruction.reconstruction_momx := (momx + ((1 / 2 : R) * ((Rmax 0 (Rmin (momx - momx_L) (momx_R - momx))) +
      (Rmin 0 (Rmax (momx - momx_L) (momx_R - momx))))));
    Reconstruction.reconstruction_momy := (momy + ((1 / 2 : R) * ((Rmax 0 (Rmin (momy - momy_L) (momy_R - momy))) +
      (Rmin 0 (Rmax (momy - momy_L) (momy_R - momy))))));
    Reconstruction.reconstruction_momz := (momz + ((1 / 2 : R) * ((Rmax 0 (Rmin (momz - momz_L) (momz_R - momz))) +
      (Rmin 0 (Rmax (momz - momz_L) (momz_R - momz))))));
    Reconstruction.reconstruction_Bx := (Bx + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By + ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_energy := (energy + ((1 / 2 : R) * ((Rmax 0 (Rmin (energy - energy_L) (energy_R -
      energy))) + (Rmin 0 (Rmax (energy - energy_L) (energy_R - energy))))));
    Reconstruction.reconstruction_psi := (psi + ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))))
  |}.

Definition zRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let rho_L := UL.(State.rho) in
  let rho := U.(State.rho) in 
  let rho_R := UR.(State.rho) in
  let momx_L := UL.(State.momx) in
  let momx := U.(State.momx) in 
  let momx_R := UR.(State.momx) in
  let momy_L := UL.(State.momy) in
  let momy := U.(State.momy) in 
  let momy_R := UR.(State.momy) in
  let momz_L := UL.(State.momz) in
  let momz := U.(State.momz) in 
  let momz_R := UR.(State.momz) in
  let Bx_L := UL.(State.Bx) in
  let Bx := U.(State.Bx) in 
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By := U.(State.By) in 
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz := U.(State.Bz) in 
  let Bz_R := UR.(State.Bz) in
  let energy_L := UL.(State.energy) in
  let energy := U.(State.energy) in 
  let energy_R := UR.(State.energy) in
  let psi_L := UL.(State.psi) in
  let psi := U.(State.psi) in 
  let psi_R := UR.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in 
  let ch := P.(Parameters.ch) in 
  let cp := P.(Parameters.cp) in 
  {|
    Reconstruction.reconstruction_rho := (rho + ((1 / 2 : R) * ((Rmax 0 (Rmin (rho - rho_L) (rho_R - rho))) + (Rmin 0
      (Rmax (rho - rho_L) (rho_R - rho))))));
    Reconstruction.reconstruction_momx := (momx + ((1 / 2 : R) * ((Rmax 0 (Rmin (momx - momx_L) (momx_R - momx))) +
      (Rmin 0 (Rmax (momx - momx_L) (momx_R - momx))))));
    Reconstruction.reconstruction_momy := (momy + ((1 / 2 : R) * ((Rmax 0 (Rmin (momy - momy_L) (momy_R - momy))) +
      (Rmin 0 (Rmax (momy - momy_L) (momy_R - momy))))));
    Reconstruction.reconstruction_momz := (momz + ((1 / 2 : R) * ((Rmax 0 (Rmin (momz - momz_L) (momz_R - momz))) +
      (Rmin 0 (Rmax (momz - momz_L) (momz_R - momz))))));
    Reconstruction.reconstruction_Bx := (Bx + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By + ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_energy := (energy + ((1 / 2 : R) * ((Rmax 0 (Rmin (energy - energy_L) (energy_R -
      energy))) + (Rmin 0 (Rmax (energy - energy_L) (energy_R - energy))))));
    Reconstruction.reconstruction_psi := (psi + ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))))
  |}.

Definition leftReconstruction (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction3D.t :=
  {|
    Reconstruction3D.xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.yReconstruction := yLeftReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.zReconstruction := zLeftReconstructionExprs CL C CR UL U UR P;
  |}.

Definition rightReconstruction (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction3D.t :=
  {|
    Reconstruction3D.xReconstruction := xRightReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.yReconstruction := yRightReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.zReconstruction := zRightReconstructionExprs CL C CR UL U UR P;
  |}.

Theorem xLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_rho)) = U.(State.rho) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momx)) = U.(State.momx) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momy)) = U.(State.momy) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momz)) = U.(State.momz) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_energy)) = U.(State.energy) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_rho)) = U.(State.rho) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momx)) = U.(State.momx) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momy)) = U.(State.momy) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momz)) = U.(State.momz) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_energy)) = U.(State.energy) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_rho)) = U.(State.rho) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momx)) = U.(State.momx) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momy)) = U.(State.momy) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momz)) = U.(State.momz) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_energy)) = U.(State.energy) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_rho)) = U.(State.rho) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momx)) = U.(State.momx) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momy)) = U.(State.momy) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momz)) = U.(State.momz) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_energy)) = U.(State.energy) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_rho)) = U.(State.rho) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momx)) = U.(State.momx) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momy)) = U.(State.momy) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momz)) = U.(State.momz) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_energy)) = U.(State.energy) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_rho)) = U.(State.rho) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momx)) = U.(State.momx) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momy)) = U.(State.momy) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_momz)) = U.(State.momz) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_energy)) = U.(State.energy) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.rho := U.(State.rho) - D;
        State.momx := U.(State.momx) - D;
        State.momy := U.(State.momy) - D;
        State.momz := U.(State.momz) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.energy := U.(State.energy) - D;
        State.psi := U.(State.psi) - D;
      |} in
    let UR : State.t :=
      {|
        State.rho := U.(State.rho) + D;
        State.momx := U.(State.momx) + D;
        State.momy := U.(State.momy) + D;
        State.momz := U.(State.momz) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.energy := U.(State.energy) + D;
        State.psi := U.(State.psi) + D;
      |} in
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_rho)) = U.(State.rho) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momx)) = U.(State.momx) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momy)) = U.(State.momy) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momz)) = U.(State.momz) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_energy)) = U.(State.energy) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.rho := U.(State.rho) - D;
        State.momx := U.(State.momx) - D;
        State.momy := U.(State.momy) - D;
        State.momz := U.(State.momz) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.energy := U.(State.energy) - D;
        State.psi := U.(State.psi) - D;
      |} in
    let UR : State.t :=
      {|
        State.rho := U.(State.rho) + D;
        State.momx := U.(State.momx) + D;
        State.momy := U.(State.momy) + D;
        State.momz := U.(State.momz) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.energy := U.(State.energy) + D;
        State.psi := U.(State.psi) + D;
      |} in
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_rho)) = U.(State.rho) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momx)) = U.(State.momx) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momy)) = U.(State.momy) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momz)) = U.(State.momz) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_energy)) = U.(State.energy) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.rho := U.(State.rho) - D;
        State.momx := U.(State.momx) - D;
        State.momy := U.(State.momy) - D;
        State.momz := U.(State.momz) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.energy := U.(State.energy) - D;
        State.psi := U.(State.psi) - D;
      |} in
    let UR : State.t :=
      {|
        State.rho := U.(State.rho) + D;
        State.momx := U.(State.momx) + D;
        State.momy := U.(State.momy) + D;
        State.momz := U.(State.momz) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.energy := U.(State.energy) + D;
        State.psi := U.(State.psi) + D;
      |} in
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_rho)) = U.(State.rho) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momx)) = U.(State.momx) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momy)) = U.(State.momy) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momz)) = U.(State.momz) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_energy)) = U.(State.energy) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.rho := U.(State.rho) - D;
        State.momx := U.(State.momx) - D;
        State.momy := U.(State.momy) - D;
        State.momz := U.(State.momz) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.energy := U.(State.energy) - D;
        State.psi := U.(State.psi) - D;
      |} in
    let UR : State.t :=
      {|
        State.rho := U.(State.rho) + D;
        State.momx := U.(State.momx) + D;
        State.momy := U.(State.momy) + D;
        State.momz := U.(State.momz) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.energy := U.(State.energy) + D;
        State.psi := U.(State.psi) + D;
      |} in
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_rho)) = U.(State.rho) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momx)) = U.(State.momx) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momy)) = U.(State.momy) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momz)) = U.(State.momz) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_energy)) = U.(State.energy) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.rho := U.(State.rho) - D;
        State.momx := U.(State.momx) - D;
        State.momy := U.(State.momy) - D;
        State.momz := U.(State.momz) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.energy := U.(State.energy) - D;
        State.psi := U.(State.psi) - D;
      |} in
    let UR : State.t :=
      {|
        State.rho := U.(State.rho) + D;
        State.momx := U.(State.momx) + D;
        State.momy := U.(State.momy) + D;
        State.momz := U.(State.momz) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.energy := U.(State.energy) + D;
        State.psi := U.(State.psi) + D;
      |} in
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_rho)) = U.(State.rho) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momx)) = U.(State.momx) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momy)) = U.(State.momy) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momz)) = U.(State.momz) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_energy)) = U.(State.energy) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.rho := U.(State.rho) - D;
        State.momx := U.(State.momx) - D;
        State.momy := U.(State.momy) - D;
        State.momz := U.(State.momz) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.energy := U.(State.energy) - D;
        State.psi := U.(State.psi) - D;
      |} in
    let UR : State.t :=
      {|
        State.rho := U.(State.rho) + D;
        State.momx := U.(State.momx) + D;
        State.momy := U.(State.momy) + D;
        State.momz := U.(State.momz) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.energy := U.(State.energy) + D;
        State.psi := U.(State.psi) + D;
      |} in
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_rho)) = U.(State.rho) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momx)) = U.(State.momx) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momy)) = U.(State.momy) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momz)) = U.(State.momz) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_energy)) = U.(State.energy) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_rho)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_rho)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momx)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_momx)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momy)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_momy)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momz)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_momz)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bx)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_By)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bz)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_energy)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_energy)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_psi)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_rho)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_rho)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momx)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_momx)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momy)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_momy)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momz)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_momz)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bx)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_By)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bz)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_energy)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_energy)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_psi)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_rho)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_rho)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momx)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_momx)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momy)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_momy)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_momz)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_momz)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bx)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_By)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bz)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_energy)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_energy)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_psi)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

End hyperbolic_ideal_mhd_3d_minmod.

Module hyperbolic_ideal_mhd_3d_ssp_rk3.

Import hyperbolic_ideal_mhd_3d.

Module Stage.
    Record t := mk {
        stage_rho : R;
  stage_momx : R;
  stage_momy : R;
  stage_momz : R;
  stage_Bx : R;
  stage_By : R;
  stage_Bz : R;
  stage_energy : R;
  stage_psi : R;
    }.
End Stage.

Module StageFamily.
    Record t := mk {
        stage1 : Stage.t;
  stage2 : Stage.t;
  stage3 : Stage.t;
    }.
End StageFamily.

Module Stages3D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  yStageFamily : StageFamily.t;
  zStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages3D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
  let rho0 := U0.(State.rho) in
  let rho1 := U1.(State.rho) in
  let rho2 := U2.(State.rho) in
  let momx0 := U0.(State.momx) in
  let momx1 := U1.(State.momx) in
  let momx2 := U2.(State.momx) in
  let momy0 := U0.(State.momy) in
  let momy1 := U1.(State.momy) in
  let momy2 := U2.(State.momy) in
  let momz0 := U0.(State.momz) in
  let momz1 := U1.(State.momz) in
  let momz2 := U2.(State.momz) in
  let Bx0 := U0.(State.Bx) in
  let Bx1 := U1.(State.Bx) in
  let Bx2 := U2.(State.Bx) in
  let By0 := U0.(State.By) in
  let By1 := U1.(State.By) in
  let By2 := U2.(State.By) in
  let Bz0 := U0.(State.Bz) in
  let Bz1 := U1.(State.Bz) in
  let Bz2 := U2.(State.Bz) in
  let energy0 := U0.(State.energy) in
  let energy1 := U1.(State.energy) in
  let energy2 := U2.(State.energy) in
  let psi0 := U0.(State.psi) in
  let psi1 := U1.(State.psi) in
  let psi2 := U2.(State.psi) in
  let rho0_rhs := U0_RHS.(State.rho) in
  let rho1_rhs := U1_RHS.(State.rho) in
  let rho2_rhs := U2_RHS.(State.rho) in
  let momx0_rhs := U0_RHS.(State.momx) in
  let momx1_rhs := U1_RHS.(State.momx) in
  let momx2_rhs := U2_RHS.(State.momx) in
  let momy0_rhs := U0_RHS.(State.momy) in
  let momy1_rhs := U1_RHS.(State.momy) in
  let momy2_rhs := U2_RHS.(State.momy) in
  let momz0_rhs := U0_RHS.(State.momz) in
  let momz1_rhs := U1_RHS.(State.momz) in
  let momz2_rhs := U2_RHS.(State.momz) in
  let Bx0_rhs := U0_RHS.(State.Bx) in
  let Bx1_rhs := U1_RHS.(State.Bx) in
  let Bx2_rhs := U2_RHS.(State.Bx) in
  let By0_rhs := U0_RHS.(State.By) in
  let By1_rhs := U1_RHS.(State.By) in
  let By2_rhs := U2_RHS.(State.By) in
  let Bz0_rhs := U0_RHS.(State.Bz) in
  let Bz1_rhs := U1_RHS.(State.Bz) in
  let Bz2_rhs := U2_RHS.(State.Bz) in
  let energy0_rhs := U0_RHS.(State.energy) in
  let energy1_rhs := U1_RHS.(State.energy) in
  let energy2_rhs := U2_RHS.(State.energy) in
  let psi0_rhs := U0_RHS.(State.psi) in
  let psi1_rhs := U1_RHS.(State.psi) in
  let psi2_rhs := U2_RHS.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_rho := (rho0 + (dt * rho0_rhs));
        Stage.stage_momx := (momx0 + (dt * momx0_rhs));
        Stage.stage_momy := (momy0 + (dt * momy0_rhs));
        Stage.stage_momz := (momz0 + (dt * momz0_rhs));
        Stage.stage_Bx := (Bx0 + (dt * Bx0_rhs));
        Stage.stage_By := (By0 + (dt * By0_rhs));
        Stage.stage_Bz := (Bz0 + (dt * Bz0_rhs));
        Stage.stage_energy := (energy0 + (dt * energy0_rhs));
        Stage.stage_psi := (psi0 + (dt * psi0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_rho := (((3 / 4 : R) * rho0) + ((1 / 4 : R) * (rho1 + (dt * rho1_rhs))));
        Stage.stage_momx := (((3 / 4 : R) * momx0) + ((1 / 4 : R) * (momx1 + (dt * momx1_rhs))));
        Stage.stage_momy := (((3 / 4 : R) * momy0) + ((1 / 4 : R) * (momy1 + (dt * momy1_rhs))));
        Stage.stage_momz := (((3 / 4 : R) * momz0) + ((1 / 4 : R) * (momz1 + (dt * momz1_rhs))));
        Stage.stage_Bx := (((3 / 4 : R) * Bx0) + ((1 / 4 : R) * (Bx1 + (dt * Bx1_rhs))));
        Stage.stage_By := (((3 / 4 : R) * By0) + ((1 / 4 : R) * (By1 + (dt * By1_rhs))));
        Stage.stage_Bz := (((3 / 4 : R) * Bz0) + ((1 / 4 : R) * (Bz1 + (dt * Bz1_rhs))));
        Stage.stage_energy := (((3 / 4 : R) * energy0) + ((1 / 4 : R) * (energy1 + (dt * energy1_rhs))));
        Stage.stage_psi := (((3 / 4 : R) * psi0) + ((1 / 4 : R) * (psi1 + (dt * psi1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_rho := (((1 / 3) * rho0) + ((2 / 3) * (rho2 + (dt * rho2_rhs))));
        Stage.stage_momx := (((1 / 3) * momx0) + ((2 / 3) * (momx2 + (dt * momx2_rhs))));
        Stage.stage_momy := (((1 / 3) * momy0) + ((2 / 3) * (momy2 + (dt * momy2_rhs))));
        Stage.stage_momz := (((1 / 3) * momz0) + ((2 / 3) * (momz2 + (dt * momz2_rhs))));
        Stage.stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))));
        Stage.stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))));
        Stage.stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))));
        Stage.stage_energy := (((1 / 3) * energy0) + ((2 / 3) * (energy2 + (dt * energy2_rhs))));
        Stage.stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))));
      |};
  |}.

Definition yStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
  let rho0 := U0.(State.rho) in
  let rho1 := U1.(State.rho) in
  let rho2 := U2.(State.rho) in
  let momx0 := U0.(State.momx) in
  let momx1 := U1.(State.momx) in
  let momx2 := U2.(State.momx) in
  let momy0 := U0.(State.momy) in
  let momy1 := U1.(State.momy) in
  let momy2 := U2.(State.momy) in
  let momz0 := U0.(State.momz) in
  let momz1 := U1.(State.momz) in
  let momz2 := U2.(State.momz) in
  let Bx0 := U0.(State.Bx) in
  let Bx1 := U1.(State.Bx) in
  let Bx2 := U2.(State.Bx) in
  let By0 := U0.(State.By) in
  let By1 := U1.(State.By) in
  let By2 := U2.(State.By) in
  let Bz0 := U0.(State.Bz) in
  let Bz1 := U1.(State.Bz) in
  let Bz2 := U2.(State.Bz) in
  let energy0 := U0.(State.energy) in
  let energy1 := U1.(State.energy) in
  let energy2 := U2.(State.energy) in
  let psi0 := U0.(State.psi) in
  let psi1 := U1.(State.psi) in
  let psi2 := U2.(State.psi) in
  let rho0_rhs := U0_RHS.(State.rho) in
  let rho1_rhs := U1_RHS.(State.rho) in
  let rho2_rhs := U2_RHS.(State.rho) in
  let momx0_rhs := U0_RHS.(State.momx) in
  let momx1_rhs := U1_RHS.(State.momx) in
  let momx2_rhs := U2_RHS.(State.momx) in
  let momy0_rhs := U0_RHS.(State.momy) in
  let momy1_rhs := U1_RHS.(State.momy) in
  let momy2_rhs := U2_RHS.(State.momy) in
  let momz0_rhs := U0_RHS.(State.momz) in
  let momz1_rhs := U1_RHS.(State.momz) in
  let momz2_rhs := U2_RHS.(State.momz) in
  let Bx0_rhs := U0_RHS.(State.Bx) in
  let Bx1_rhs := U1_RHS.(State.Bx) in
  let Bx2_rhs := U2_RHS.(State.Bx) in
  let By0_rhs := U0_RHS.(State.By) in
  let By1_rhs := U1_RHS.(State.By) in
  let By2_rhs := U2_RHS.(State.By) in
  let Bz0_rhs := U0_RHS.(State.Bz) in
  let Bz1_rhs := U1_RHS.(State.Bz) in
  let Bz2_rhs := U2_RHS.(State.Bz) in
  let energy0_rhs := U0_RHS.(State.energy) in
  let energy1_rhs := U1_RHS.(State.energy) in
  let energy2_rhs := U2_RHS.(State.energy) in
  let psi0_rhs := U0_RHS.(State.psi) in
  let psi1_rhs := U1_RHS.(State.psi) in
  let psi2_rhs := U2_RHS.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_rho := (rho0 + (dt * rho0_rhs));
        Stage.stage_momx := (momx0 + (dt * momx0_rhs));
        Stage.stage_momy := (momy0 + (dt * momy0_rhs));
        Stage.stage_momz := (momz0 + (dt * momz0_rhs));
        Stage.stage_Bx := (Bx0 + (dt * Bx0_rhs));
        Stage.stage_By := (By0 + (dt * By0_rhs));
        Stage.stage_Bz := (Bz0 + (dt * Bz0_rhs));
        Stage.stage_energy := (energy0 + (dt * energy0_rhs));
        Stage.stage_psi := (psi0 + (dt * psi0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_rho := (((3 / 4 : R) * rho0) + ((1 / 4 : R) * (rho1 + (dt * rho1_rhs))));
        Stage.stage_momx := (((3 / 4 : R) * momx0) + ((1 / 4 : R) * (momx1 + (dt * momx1_rhs))));
        Stage.stage_momy := (((3 / 4 : R) * momy0) + ((1 / 4 : R) * (momy1 + (dt * momy1_rhs))));
        Stage.stage_momz := (((3 / 4 : R) * momz0) + ((1 / 4 : R) * (momz1 + (dt * momz1_rhs))));
        Stage.stage_Bx := (((3 / 4 : R) * Bx0) + ((1 / 4 : R) * (Bx1 + (dt * Bx1_rhs))));
        Stage.stage_By := (((3 / 4 : R) * By0) + ((1 / 4 : R) * (By1 + (dt * By1_rhs))));
        Stage.stage_Bz := (((3 / 4 : R) * Bz0) + ((1 / 4 : R) * (Bz1 + (dt * Bz1_rhs))));
        Stage.stage_energy := (((3 / 4 : R) * energy0) + ((1 / 4 : R) * (energy1 + (dt * energy1_rhs))));
        Stage.stage_psi := (((3 / 4 : R) * psi0) + ((1 / 4 : R) * (psi1 + (dt * psi1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_rho := (((1 / 3) * rho0) + ((2 / 3) * (rho2 + (dt * rho2_rhs))));
        Stage.stage_momx := (((1 / 3) * momx0) + ((2 / 3) * (momx2 + (dt * momx2_rhs))));
        Stage.stage_momy := (((1 / 3) * momy0) + ((2 / 3) * (momy2 + (dt * momy2_rhs))));
        Stage.stage_momz := (((1 / 3) * momz0) + ((2 / 3) * (momz2 + (dt * momz2_rhs))));
        Stage.stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))));
        Stage.stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))));
        Stage.stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))));
        Stage.stage_energy := (((1 / 3) * energy0) + ((2 / 3) * (energy2 + (dt * energy2_rhs))));
        Stage.stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))));
      |};
  |}.

Definition zStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
  let rho0 := U0.(State.rho) in
  let rho1 := U1.(State.rho) in
  let rho2 := U2.(State.rho) in
  let momx0 := U0.(State.momx) in
  let momx1 := U1.(State.momx) in
  let momx2 := U2.(State.momx) in
  let momy0 := U0.(State.momy) in
  let momy1 := U1.(State.momy) in
  let momy2 := U2.(State.momy) in
  let momz0 := U0.(State.momz) in
  let momz1 := U1.(State.momz) in
  let momz2 := U2.(State.momz) in
  let Bx0 := U0.(State.Bx) in
  let Bx1 := U1.(State.Bx) in
  let Bx2 := U2.(State.Bx) in
  let By0 := U0.(State.By) in
  let By1 := U1.(State.By) in
  let By2 := U2.(State.By) in
  let Bz0 := U0.(State.Bz) in
  let Bz1 := U1.(State.Bz) in
  let Bz2 := U2.(State.Bz) in
  let energy0 := U0.(State.energy) in
  let energy1 := U1.(State.energy) in
  let energy2 := U2.(State.energy) in
  let psi0 := U0.(State.psi) in
  let psi1 := U1.(State.psi) in
  let psi2 := U2.(State.psi) in
  let rho0_rhs := U0_RHS.(State.rho) in
  let rho1_rhs := U1_RHS.(State.rho) in
  let rho2_rhs := U2_RHS.(State.rho) in
  let momx0_rhs := U0_RHS.(State.momx) in
  let momx1_rhs := U1_RHS.(State.momx) in
  let momx2_rhs := U2_RHS.(State.momx) in
  let momy0_rhs := U0_RHS.(State.momy) in
  let momy1_rhs := U1_RHS.(State.momy) in
  let momy2_rhs := U2_RHS.(State.momy) in
  let momz0_rhs := U0_RHS.(State.momz) in
  let momz1_rhs := U1_RHS.(State.momz) in
  let momz2_rhs := U2_RHS.(State.momz) in
  let Bx0_rhs := U0_RHS.(State.Bx) in
  let Bx1_rhs := U1_RHS.(State.Bx) in
  let Bx2_rhs := U2_RHS.(State.Bx) in
  let By0_rhs := U0_RHS.(State.By) in
  let By1_rhs := U1_RHS.(State.By) in
  let By2_rhs := U2_RHS.(State.By) in
  let Bz0_rhs := U0_RHS.(State.Bz) in
  let Bz1_rhs := U1_RHS.(State.Bz) in
  let Bz2_rhs := U2_RHS.(State.Bz) in
  let energy0_rhs := U0_RHS.(State.energy) in
  let energy1_rhs := U1_RHS.(State.energy) in
  let energy2_rhs := U2_RHS.(State.energy) in
  let psi0_rhs := U0_RHS.(State.psi) in
  let psi1_rhs := U1_RHS.(State.psi) in
  let psi2_rhs := U2_RHS.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_rho := (rho0 + (dt * rho0_rhs));
        Stage.stage_momx := (momx0 + (dt * momx0_rhs));
        Stage.stage_momy := (momy0 + (dt * momy0_rhs));
        Stage.stage_momz := (momz0 + (dt * momz0_rhs));
        Stage.stage_Bx := (Bx0 + (dt * Bx0_rhs));
        Stage.stage_By := (By0 + (dt * By0_rhs));
        Stage.stage_Bz := (Bz0 + (dt * Bz0_rhs));
        Stage.stage_energy := (energy0 + (dt * energy0_rhs));
        Stage.stage_psi := (psi0 + (dt * psi0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_rho := (((3 / 4 : R) * rho0) + ((1 / 4 : R) * (rho1 + (dt * rho1_rhs))));
        Stage.stage_momx := (((3 / 4 : R) * momx0) + ((1 / 4 : R) * (momx1 + (dt * momx1_rhs))));
        Stage.stage_momy := (((3 / 4 : R) * momy0) + ((1 / 4 : R) * (momy1 + (dt * momy1_rhs))));
        Stage.stage_momz := (((3 / 4 : R) * momz0) + ((1 / 4 : R) * (momz1 + (dt * momz1_rhs))));
        Stage.stage_Bx := (((3 / 4 : R) * Bx0) + ((1 / 4 : R) * (Bx1 + (dt * Bx1_rhs))));
        Stage.stage_By := (((3 / 4 : R) * By0) + ((1 / 4 : R) * (By1 + (dt * By1_rhs))));
        Stage.stage_Bz := (((3 / 4 : R) * Bz0) + ((1 / 4 : R) * (Bz1 + (dt * Bz1_rhs))));
        Stage.stage_energy := (((3 / 4 : R) * energy0) + ((1 / 4 : R) * (energy1 + (dt * energy1_rhs))));
        Stage.stage_psi := (((3 / 4 : R) * psi0) + ((1 / 4 : R) * (psi1 + (dt * psi1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_rho := (((1 / 3) * rho0) + ((2 / 3) * (rho2 + (dt * rho2_rhs))));
        Stage.stage_momx := (((1 / 3) * momx0) + ((2 / 3) * (momx2 + (dt * momx2_rhs))));
        Stage.stage_momy := (((1 / 3) * momy0) + ((2 / 3) * (momy2 + (dt * momy2_rhs))));
        Stage.stage_momz := (((1 / 3) * momz0) + ((2 / 3) * (momz2 + (dt * momz2_rhs))));
        Stage.stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))));
        Stage.stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))));
        Stage.stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))));
        Stage.stage_energy := (((1 / 3) * energy0) + ((2 / 3) * (energy2 + (dt * energy2_rhs))));
        Stage.stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))));
      |};
  |}.

Definition sourceStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
  let rho0 := U0.(State.rho) in
  let rho1 := U1.(State.rho) in
  let rho2 := U2.(State.rho) in
  let momx0 := U0.(State.momx) in
  let momx1 := U1.(State.momx) in
  let momx2 := U2.(State.momx) in
  let momy0 := U0.(State.momy) in
  let momy1 := U1.(State.momy) in
  let momy2 := U2.(State.momy) in
  let momz0 := U0.(State.momz) in
  let momz1 := U1.(State.momz) in
  let momz2 := U2.(State.momz) in
  let Bx0 := U0.(State.Bx) in
  let Bx1 := U1.(State.Bx) in
  let Bx2 := U2.(State.Bx) in
  let By0 := U0.(State.By) in
  let By1 := U1.(State.By) in
  let By2 := U2.(State.By) in
  let Bz0 := U0.(State.Bz) in
  let Bz1 := U1.(State.Bz) in
  let Bz2 := U2.(State.Bz) in
  let energy0 := U0.(State.energy) in
  let energy1 := U1.(State.energy) in
  let energy2 := U2.(State.energy) in
  let psi0 := U0.(State.psi) in
  let psi1 := U1.(State.psi) in
  let psi2 := U2.(State.psi) in
  let rho0_rhs := U0_RHS.(State.rho) in
  let rho1_rhs := U1_RHS.(State.rho) in
  let rho2_rhs := U2_RHS.(State.rho) in
  let momx0_rhs := U0_RHS.(State.momx) in
  let momx1_rhs := U1_RHS.(State.momx) in
  let momx2_rhs := U2_RHS.(State.momx) in
  let momy0_rhs := U0_RHS.(State.momy) in
  let momy1_rhs := U1_RHS.(State.momy) in
  let momy2_rhs := U2_RHS.(State.momy) in
  let momz0_rhs := U0_RHS.(State.momz) in
  let momz1_rhs := U1_RHS.(State.momz) in
  let momz2_rhs := U2_RHS.(State.momz) in
  let Bx0_rhs := U0_RHS.(State.Bx) in
  let Bx1_rhs := U1_RHS.(State.Bx) in
  let Bx2_rhs := U2_RHS.(State.Bx) in
  let By0_rhs := U0_RHS.(State.By) in
  let By1_rhs := U1_RHS.(State.By) in
  let By2_rhs := U2_RHS.(State.By) in
  let Bz0_rhs := U0_RHS.(State.Bz) in
  let Bz1_rhs := U1_RHS.(State.Bz) in
  let Bz2_rhs := U2_RHS.(State.Bz) in
  let energy0_rhs := U0_RHS.(State.energy) in
  let energy1_rhs := U1_RHS.(State.energy) in
  let energy2_rhs := U2_RHS.(State.energy) in
  let psi0_rhs := U0_RHS.(State.psi) in
  let psi1_rhs := U1_RHS.(State.psi) in
  let psi2_rhs := U2_RHS.(State.psi) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_rho := (rho0 + (dt * rho0_rhs));
        Stage.stage_momx := (momx0 + (dt * momx0_rhs));
        Stage.stage_momy := (momy0 + (dt * momy0_rhs));
        Stage.stage_momz := (momz0 + (dt * momz0_rhs));
        Stage.stage_Bx := (Bx0 + (dt * Bx0_rhs));
        Stage.stage_By := (By0 + (dt * By0_rhs));
        Stage.stage_Bz := (Bz0 + (dt * Bz0_rhs));
        Stage.stage_energy := (energy0 + (dt * energy0_rhs));
        Stage.stage_psi := (psi0 + (dt * psi0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_rho := (((3 / 4 : R) * rho0) + ((1 / 4 : R) * (rho1 + (dt * rho1_rhs))));
        Stage.stage_momx := (((3 / 4 : R) * momx0) + ((1 / 4 : R) * (momx1 + (dt * momx1_rhs))));
        Stage.stage_momy := (((3 / 4 : R) * momy0) + ((1 / 4 : R) * (momy1 + (dt * momy1_rhs))));
        Stage.stage_momz := (((3 / 4 : R) * momz0) + ((1 / 4 : R) * (momz1 + (dt * momz1_rhs))));
        Stage.stage_Bx := (((3 / 4 : R) * Bx0) + ((1 / 4 : R) * (Bx1 + (dt * Bx1_rhs))));
        Stage.stage_By := (((3 / 4 : R) * By0) + ((1 / 4 : R) * (By1 + (dt * By1_rhs))));
        Stage.stage_Bz := (((3 / 4 : R) * Bz0) + ((1 / 4 : R) * (Bz1 + (dt * Bz1_rhs))));
        Stage.stage_energy := (((3 / 4 : R) * energy0) + ((1 / 4 : R) * (energy1 + (dt * energy1_rhs))));
        Stage.stage_psi := (((3 / 4 : R) * psi0) + ((1 / 4 : R) * (psi1 + (dt * psi1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_rho := (((1 / 3) * rho0) + ((2 / 3) * (rho2 + (dt * rho2_rhs))));
        Stage.stage_momx := (((1 / 3) * momx0) + ((2 / 3) * (momx2 + (dt * momx2_rhs))));
        Stage.stage_momy := (((1 / 3) * momy0) + ((2 / 3) * (momy2 + (dt * momy2_rhs))));
        Stage.stage_momz := (((1 / 3) * momz0) + ((2 / 3) * (momz2 + (dt * momz2_rhs))));
        Stage.stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))));
        Stage.stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))));
        Stage.stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))));
        Stage.stage_energy := (((1 / 3) * energy0) + ((2 / 3) * (energy2 + (dt * energy2_rhs))));
        Stage.stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))));
      |};
  |}.

Definition stages (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t) (U0 : State.t) (U1 : State.t) (U2 : State.t)
    (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : Stages3D.t :=
  {|
    Stages3D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages3D.yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages3D.zStageFamily := zStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages3D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
  |}.

Theorem xStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_rho)) = U.(State.rho) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_rho)) = U.(State.rho) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_rho)) = U.(State.rho) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_momx)) = U.(State.momx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_momx)) = U.(State.momx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_momx)) = U.(State.momx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_momy)) = U.(State.momy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_momy)) = U.(State.momy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_momy)) = U.(State.momy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_momz)) = U.(State.momz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_momz)) = U.(State.momz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_momz)) = U.(State.momz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_energy)) = U.(State.energy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_energy)) = U.(State.energy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_energy)) = U.(State.energy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_rho)) = U.(State.rho) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_rho)) = U.(State.rho) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_rho)) = U.(State.rho) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_momx)) = U.(State.momx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_momx)) = U.(State.momx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_momx)) = U.(State.momx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_momy)) = U.(State.momy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_momy)) = U.(State.momy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_momy)) = U.(State.momy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_momz)) = U.(State.momz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_momz)) = U.(State.momz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_momz)) = U.(State.momz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_energy)) = U.(State.energy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_energy)) = U.(State.energy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_energy)) = U.(State.energy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem zStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_rho)) = U.(State.rho) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_rho)) = U.(State.rho) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_rho)) = U.(State.rho) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_momx)) = U.(State.momx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_momx)) = U.(State.momx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_momx)) = U.(State.momx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_momy)) = U.(State.momy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_momy)) = U.(State.momy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_momy)) = U.(State.momy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_momz)) = U.(State.momz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_momz)) = U.(State.momz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_momz)) = U.(State.momz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_energy)) = U.(State.energy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_energy)) = U.(State.energy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_energy)) = U.(State.energy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem sourceStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_rho)) = U.(State.rho) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_rho)) = U.(State.rho) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_rho)) = U.(State.rho) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_momx)) = U.(State.momx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_momx)) = U.(State.momx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_momx)) = U.(State.momx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_momy)) = U.(State.momy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_momy)) = U.(State.momy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_momy)) = U.(State.momy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_momz)) = U.(State.momz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_momz)) = U.(State.momz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_momz)) = U.(State.momz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_energy)) = U.(State.energy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_energy)) = U.(State.energy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_energy)) = U.(State.energy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem xStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.rho := 0;
        State.momx := 0;
        State.momy := 0;
        State.momz := 0;
        State.Bx := 0;
        State.By := 0;
        State.Bz := 0;
        State.energy := 0;
        State.psi := 0;
      |} in
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_rho)) = U.(State.rho) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_rho)) = U.(State.rho) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_rho)) = U.(State.rho) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_momx)) = U.(State.momx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_momx)) = U.(State.momx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_momx)) = U.(State.momx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_momy)) = U.(State.momy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_momy)) = U.(State.momy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_momy)) = U.(State.momy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_momz)) = U.(State.momz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_momz)) = U.(State.momz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_momz)) = U.(State.momz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_energy)) = U.(State.energy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_energy)) = U.(State.energy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_energy)) = U.(State.energy) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.rho := 0;
        State.momx := 0;
        State.momy := 0;
        State.momz := 0;
        State.Bx := 0;
        State.By := 0;
        State.Bz := 0;
        State.energy := 0;
        State.psi := 0;
      |} in
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_rho)) = U.(State.rho) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_rho)) = U.(State.rho) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_rho)) = U.(State.rho) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_momx)) = U.(State.momx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_momx)) = U.(State.momx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_momx)) = U.(State.momx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_momy)) = U.(State.momy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_momy)) = U.(State.momy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_momy)) = U.(State.momy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_momz)) = U.(State.momz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_momz)) = U.(State.momz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_momz)) = U.(State.momz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_energy)) = U.(State.energy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_energy)) = U.(State.energy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_energy)) = U.(State.energy) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem zStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.rho := 0;
        State.momx := 0;
        State.momy := 0;
        State.momz := 0;
        State.Bx := 0;
        State.By := 0;
        State.Bz := 0;
        State.energy := 0;
        State.psi := 0;
      |} in
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_rho)) = U.(State.rho) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_rho)) = U.(State.rho) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_rho)) = U.(State.rho) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_momx)) = U.(State.momx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_momx)) = U.(State.momx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_momx)) = U.(State.momx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_momy)) = U.(State.momy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_momy)) = U.(State.momy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_momy)) = U.(State.momy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_momz)) = U.(State.momz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_momz)) = U.(State.momz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_momz)) = U.(State.momz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_energy)) = U.(State.energy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_energy)) = U.(State.energy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_energy)) = U.(State.energy) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem sourceStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.rho := 0;
        State.momx := 0;
        State.momy := 0;
        State.momz := 0;
        State.Bx := 0;
        State.By := 0;
        State.Bz := 0;
        State.energy := 0;
        State.psi := 0;
      |} in
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_rho)) = U.(State.rho) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_rho)) = U.(State.rho) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_rho)) = U.(State.rho) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_momx)) = U.(State.momx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_momx)) = U.(State.momx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_momx)) = U.(State.momx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_momy)) = U.(State.momy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_momy)) = U.(State.momy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_momy)) = U.(State.momy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_momz)) = U.(State.momz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_momz)) = U.(State.momz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_momz)) = U.(State.momz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_energy)) = U.(State.energy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_energy)) = U.(State.energy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_energy)) = U.(State.energy) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End hyperbolic_ideal_mhd_3d_ssp_rk3.