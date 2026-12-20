(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module hyperbolic_ideal_mhd_1d.

Module Coordinates.
    Record t := mk {
          x : R;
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

Module Fluxes1D.
    Record t := mk {
          xFlux : Flux.t;
    }.
End Fluxes1D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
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
  let expr2 := (Bx * Bx) in
  let expr3 := ((1 / 2 : R) * (expr2 + (By * By) + (Bz * Bz))) in
  let expr4 := (((gas_gamma - 1) * (energy - (((1 / 2 : R) * (expr1 + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    expr3))) + expr3) in
  let expr5 := (momx / rho) in
  let expr6 := (momy / rho) in
  let expr7 := (momz / rho) in
  {|
    Flux.flux_rho := momx;
    Flux.flux_momx := ((expr1 + expr4) - expr2);
    Flux.flux_momy := (((momx * momy) / rho) - (Bx * By));
    Flux.flux_momz := (((momx * momz) / rho) - (Bx * Bz));
    Flux.flux_Bx := psi;
    Flux.flux_By := ((By * expr5) - (Bx * expr6));
    Flux.flux_Bz := ((Bz * expr5) - (Bx * expr7));
    Flux.flux_energy := (((energy + expr4) * expr5) - (Bx * ((Bx * expr5) + (By * expr6) + (Bz * expr7))));
    Flux.flux_psi := ((ch * ch) * Bx);
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes1D.t :=
  {|
    Fluxes1D.xFlux := xFluxExprs C P U;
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

Module WaveSpeedEstimate1D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate1D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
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
  let expr1 := (momx / rho) in
  let expr2 := (Bx * Bx) in
  let expr3 := (expr2 + (By * By) + (Bz * Bz)) in
  let expr4 := ((sqrt expr3) / (sqrt rho)) in
  let expr5 := (expr4 * expr4) in
  let expr6 := (sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : R) * (((momx * momx) / rho) + ((momy * momy)
    / rho) + ((momz * momz) / rho))) + ((1 / 2 : R) * expr3))))) / rho)) in
  let expr7 := (expr6 * expr6) in
  let expr8 := (expr5 + expr7) in
  let expr9 := (sqrt (expr2 / rho)) in
  let expr10 := (sqrt ((expr8 * expr8) - (4 * expr9 * expr9 * expr6 * expr6))) in
  let expr11 := (sqrt ((1 / 2 : R) * (expr5 + expr7 + expr10))) in
  let expr12 := (sqrt ((1 / 2 : R) * (expr8 - expr10))) in
  {|
    WaveSpeed.mu1 := (-(ch));
    WaveSpeed.mu2 := (expr1 - expr11);
    WaveSpeed.mu3 := (expr1 - expr12);
    WaveSpeed.mu4 := (expr1 - expr9);
    WaveSpeed.mu5 := expr1;
    WaveSpeed.mu6 := (expr1 + expr9);
    WaveSpeed.mu7 := (expr1 + expr12);
    WaveSpeed.mu8 := (expr1 + expr11);
    WaveSpeed.mu9 := ch;
  |}.

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate1D.t :=
  {|
    WaveSpeedEstimate1D.xWaveSpeed := xWaveSpeedExprs C P U;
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

Module FluxJacobians1D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians1D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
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

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians1D.t :=
  {|
    FluxJacobians1D.xFluxJacobian := xFluxJacobianExprs C P U;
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

Module FluxJacobianEigendecomposition1D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition1D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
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
  let expr1 := (momx / rho) in
  let expr2 := (Bx * Bx) in
  let expr3 := (expr2 + (By * By) + (Bz * Bz)) in
  let expr4 := ((sqrt expr3) / (sqrt rho)) in
  let expr5 := (expr4 * expr4) in
  let expr6 := (sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : R) * (((momx * momx) / rho) + ((momy * momy)
    / rho) + ((momz * momz) / rho))) + ((1 / 2 : R) * expr3))))) / rho)) in
  let expr7 := (expr6 * expr6) in
  let expr8 := (expr5 + expr7) in
  let expr9 := (sqrt (expr2 / rho)) in
  let expr10 := (sqrt ((expr8 * expr8) - (4 * expr9 * expr9 * expr6 * expr6))) in
  let expr11 := (sqrt ((1 / 2 : R) * (expr5 + expr7 + expr10))) in
  let expr12 := (sqrt ((1 / 2 : R) * (expr8 - expr10))) in
  {|
    FluxJacobianEigen.lambda1 := (-(ch));
    FluxJacobianEigen.lambda2 := (expr1 - expr11);
    FluxJacobianEigen.lambda3 := (expr1 - expr12);
    FluxJacobianEigen.lambda4 := (expr1 - expr9);
    FluxJacobianEigen.lambda5 := expr1;
    FluxJacobianEigen.lambda6 := (expr1 + expr9);
    FluxJacobianEigen.lambda7 := (expr1 + expr12);
    FluxJacobianEigen.lambda8 := (expr1 + expr11);
    FluxJacobianEigen.lambda9 := ch;
  |}.

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition1D.t :=
  {|
    FluxJacobianEigendecomposition1D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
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

Module DiffusiveFluxes1D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes1D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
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

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes1D.t :=
  {|
    DiffusiveFluxes1D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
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

End hyperbolic_ideal_mhd_1d.

Module hyperbolic_ideal_mhd_1d_hll.

Import hyperbolic_ideal_mhd_1d.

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

Module Waves1D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
    }.
End Waves1D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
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
  let expr5 := (expr4 + (By_L * By_L) + (Bz_L * Bz_L)) in
  let expr6 := ((sqrt expr5) / (sqrt rho_L)) in
  let expr7 := (expr6 * expr6) in
  let expr8 := (gas_gamma - 1) in
  let expr9 := ((momx_L * momx_L) / rho_L) in
  let expr10 := ((1 / 2 : R) * expr5) in
  let expr11 := (expr8 * (energy_L - (((1 / 2 : R) * (expr9 + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + expr10))) in
  let expr12 := (sqrt ((gas_gamma * expr11) / rho_L)) in
  let expr13 := (expr12 * expr12) in
  let expr14 := (expr7 + expr13) in
  let expr15 := (sqrt (expr4 / rho_L)) in
  let expr16 := (sqrt ((1 / 2 : R) * (expr7 + expr13 + (sqrt ((expr14 * expr14) - (4 * expr15 * expr15 * expr12 *
    expr12)))))) in
  let expr17 := (momx_R / rho_R) in
  let expr18 := (Bx_R * Bx_R) in
  let expr19 := (expr18 + (By_R * By_R) + (Bz_R * Bz_R)) in
  let expr20 := ((sqrt expr19) / (sqrt rho_R)) in
  let expr21 := (expr20 * expr20) in
  let expr22 := ((momx_R * momx_R) / rho_R) in
  let expr23 := ((1 / 2 : R) * expr19) in
  let expr24 := (expr8 * (energy_R - (((1 / 2 : R) * (expr22 + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) /
    rho_R))) + expr23))) in
  let expr25 := (sqrt ((gas_gamma * expr24) / rho_R)) in
  let expr26 := (expr25 * expr25) in
  let expr27 := (expr21 + expr26) in
  let expr28 := (sqrt (expr18 / rho_R)) in
  let expr29 := (sqrt ((1 / 2 : R) * (expr21 + expr26 + (sqrt ((expr27 * expr27) - (4 * expr28 * expr28 * expr25 *
    expr25)))))) in
  let expr30 := (Rmin (expr3 - expr16) (expr17 - expr29)) in
  let expr31 := (Rmax (expr3 + expr16) (expr17 + expr29)) in
  let expr32 := (expr30 + expr31) in
  let expr33 := (momx_R - momx_L) in
  let expr34 := (expr31 - expr30) in
  let expr35 := ((((1 / 2 : R) * (expr32 * expr1)) - expr33) / expr34) in
  let expr36 := ((1 / 2 : R) * expr33) in
  let expr37 := (expr24 + expr23) in
  let expr38 := (expr11 + expr10) in
  let expr39 := ((((1 / 2 : R) * (expr32 * expr33)) - (((expr22 + expr37) - expr18) - ((expr9 + expr38) - expr4))) /
    expr34) in
  let expr40 := (momy_R - momy_L) in
  let expr41 := ((1 / 2 : R) * expr40) in
  let expr42 := ((((1 / 2 : R) * (expr32 * expr40)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L *
    momy_L) / rho_L) - (Bx_L * By_L)))) / expr34) in
  let expr43 := (momz_R - momz_L) in
  let expr44 := ((1 / 2 : R) * expr43) in
  let expr45 := ((((1 / 2 : R) * (expr32 * expr43)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L *
    momz_L) / rho_L) - (Bx_L * Bz_L)))) / expr34) in
  let expr46 := (Bx_R - Bx_L) in
  let expr47 := ((1 / 2 : R) * expr46) in
  let expr48 := (psi_R - psi_L) in
  let expr49 := ((((1 / 2 : R) * (expr32 * expr46)) - expr48) / expr34) in
  let expr50 := (By_R - By_L) in
  let expr51 := ((1 / 2 : R) * expr50) in
  let expr52 := (momy_R / rho_R) in
  let expr53 := (momy_L / rho_L) in
  let expr54 := ((((1 / 2 : R) * (expr32 * expr50)) - (((By_R * expr17) - (Bx_R * expr52)) - ((By_L * expr3) - (Bx_L *
    expr53)))) / expr34) in
  let expr55 := (Bz_R - Bz_L) in
  let expr56 := ((1 / 2 : R) * expr55) in
  let expr57 := (momz_R / rho_R) in
  let expr58 := (momz_L / rho_L) in
  let expr59 := ((((1 / 2 : R) * (expr32 * expr55)) - (((Bz_R * expr17) - (Bx_R * expr57)) - ((Bz_L * expr3) - (Bx_L *
    expr58)))) / expr34) in
  let expr60 := (energy_R - energy_L) in
  let expr61 := ((1 / 2 : R) * expr60) in
  let expr62 := ((((1 / 2 : R) * (expr32 * expr60)) - ((((energy_R + expr37) * expr17) - (Bx_R * ((Bx_R * expr17) +
    (By_R * expr52) + (Bz_R * expr57)))) - (((energy_L + expr38) * expr3) - (Bx_L * ((Bx_L * expr3) + (By_L * expr53) +
    (Bz_L * expr58)))))) / expr34) in
  let expr63 := ((1 / 2 : R) * expr48) in
  let expr64 := (ch * ch) in
  let expr65 := ((((1 / 2 : R) * (expr32 * expr48)) - ((expr64 * Bx_R) - (expr64 * Bx_L))) / expr34) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_rho := (expr2 + expr35);
        Wave.wave_momx := (expr36 + expr39);
        Wave.wave_momy := (expr41 + expr42);
        Wave.wave_momz := (expr44 + expr45);
        Wave.wave_Bx := (expr47 + expr49);
        Wave.wave_By := (expr51 + expr54);
        Wave.wave_Bz := (expr56 + expr59);
        Wave.wave_energy := (expr61 + expr62);
        Wave.wave_psi := (expr63 + expr65);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_rho := (expr2 - expr35);
        Wave.wave_momx := (expr36 - expr39);
        Wave.wave_momy := (expr41 - expr42);
        Wave.wave_momz := (expr44 - expr45);
        Wave.wave_Bx := (expr47 - expr49);
        Wave.wave_By := (expr51 - expr54);
        Wave.wave_Bz := (expr56 - expr59);
        Wave.wave_energy := (expr61 - expr62);
        Wave.wave_psi := (expr63 - expr65);
      |};
  |}.

Definition waves (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves1D.t :=
  {|
    Waves1D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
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

Module StateJumps1D.
    Record t := mk {
          xStateJump : StateJump.t;
    }.
End StateJumps1D.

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

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps1D.t :=
  {|
    StateJumps1D.xStateJump := xStateJumpExprs UL UR;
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

Module WaveSums1D.
    Record t := mk {
          xWaveSum : WaveSum.t;
    }.
End WaveSums1D.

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

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums1D.t :=
  {|
    WaveSums1D.xWaveSum := xWaveSumExprs CL CR UL UR P;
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

Module SpeedFamily.
    Record t := mk {
          speed1 : R;
  speed2 : R;
    }.
End SpeedFamily.

Module Speeds1D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
    }.
End Speeds1D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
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
  let expr3 := (expr2 + (By_L * By_L) + (Bz_L * Bz_L)) in
  let expr4 := ((sqrt expr3) / (sqrt rho_L)) in
  let expr5 := (expr4 * expr4) in
  let expr6 := (gas_gamma - 1) in
  let expr7 := (sqrt ((gas_gamma * (expr6 * (energy_L - (((1 / 2 : R) * (((momx_L * momx_L) / rho_L) + ((momy_L *
    momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : R) * expr3))))) / rho_L)) in
  let expr8 := (expr7 * expr7) in
  let expr9 := (expr5 + expr8) in
  let expr10 := (sqrt (expr2 / rho_L)) in
  let expr11 := (sqrt ((1 / 2 : R) * (expr5 + expr8 + (sqrt ((expr9 * expr9) - (4 * expr10 * expr10 * expr7 *
    expr7)))))) in
  let expr12 := (momx_R / rho_R) in
  let expr13 := (Bx_R * Bx_R) in
  let expr14 := (expr13 + (By_R * By_R) + (Bz_R * Bz_R)) in
  let expr15 := ((sqrt expr14) / (sqrt rho_R)) in
  let expr16 := (expr15 * expr15) in
  let expr17 := (sqrt ((gas_gamma * (expr6 * (energy_R - (((1 / 2 : R) * (((momx_R * momx_R) / rho_R) + ((momy_R *
    momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : R) * expr14))))) / rho_R)) in
  let expr18 := (expr17 * expr17) in
  let expr19 := (expr16 + expr18) in
  let expr20 := (sqrt (expr13 / rho_R)) in
  let expr21 := (sqrt ((1 / 2 : R) * (expr16 + expr18 + (sqrt ((expr19 * expr19) - (4 * expr20 * expr20 * expr17 *
    expr17)))))) in
  {|
    SpeedFamily.speed1 := (Rmin (expr1 - expr11) (expr12 - expr21));
    SpeedFamily.speed2 := (Rmax (expr1 + expr11) (expr12 + expr21));
  |}.

Definition speeds (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds1D.t :=
  {|
    Speeds1D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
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

Module Fluctuations1D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
    }.
End Fluctuations1D.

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

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations1D.t :=
  {|
    Fluctuations1D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations1D.t :=
  {|
    Fluctuations1D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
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

Module FluxJumps1D.
    Record t := mk {
          xFluxJump : FluxJump.t;
    }.
End FluxJumps1D.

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

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps1D.t :=
  {|
    FluxJumps1D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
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

Module FluctuationSums1D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums1D.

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

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums1D.t :=
  {|
    FluctuationSums1D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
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
      let expr3 := (expr2 + (By_L * By_L) + (Bz_L * Bz_L)) in
      let expr4 := ((sqrt expr3) / (sqrt rho_L)) in
      let expr5 := (expr4 * expr4) in
      let expr6 := (gas_gamma - 1) in
      let expr7 := (sqrt ((gas_gamma * (expr6 * (energy_L - (((1 / 2 : R) * (((momx_L * momx_L) / rho_L) + ((momy_L *
        momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : R) * expr3))))) / rho_L)) in
      let expr8 := (expr7 * expr7) in
      let expr9 := (expr5 + expr8) in
      let expr10 := (sqrt (expr2 / rho_L)) in
      let expr11 := (sqrt ((1 / 2 : R) * (expr5 + expr8 + (sqrt ((expr9 * expr9) - (4 * expr10 * expr10 * expr7 *
        expr7)))))) in
      let expr12 := (momx_R / rho_R) in
      let expr13 := (Bx_R * Bx_R) in
      let expr14 := (expr13 + (By_R * By_R) + (Bz_R * Bz_R)) in
      let expr15 := ((sqrt expr14) / (sqrt rho_R)) in
      let expr16 := (expr15 * expr15) in
      let expr17 := (sqrt ((gas_gamma * (expr6 * (energy_R - (((1 / 2 : R) * (((momx_R * momx_R) / rho_R) + ((momy_R *
        momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : R) * expr14))))) / rho_R)) in
      let expr18 := (expr17 * expr17) in
      let expr19 := (expr16 + expr18) in
      let expr20 := (sqrt (expr13 / rho_R)) in
      let expr21 := (sqrt ((1 / 2 : R) * (expr16 + expr18 + (sqrt ((expr19 * expr19) - (4 * expr20 * expr20 * expr17 *
        expr17)))))) in
      ((Rmax (expr1 + expr11) (expr12 + expr21)) - (Rmin (expr1 - expr11) (expr12 - expr21)) <> 0))) :    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_rho) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_rho)) /\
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

End hyperbolic_ideal_mhd_1d_hll.

Module hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d.

Import hyperbolic_ideal_mhd_1d.

Ltac add_new h :=
  let T := type of h in
  lazymatch goal with
  | _ : T |- _ => fail
  | _ => pose proof h
  end.

Ltac bound_h_family :=
  repeat match goal with
  | |- context[Rabs ?x] => add_new (Rabs_pos x)
  | _ : context[Rabs ?x] |- _ => add_new (Rabs_pos x)
  | |- context[Rmax ?x ?y] => add_new (Rmax_l x y) || add_new (Rmax_r x y)
  | _ : context[Rmax ?x ?y] |- _ => add_new (Rmax_l x y) || add_new (Rmax_r x y)
  | |- context[Rmin ?x ?y] => add_new (Rmin_l x y) || add_new (Rmin_r x y)
  | _ : context[Rmin ?x ?y] |- _  => add_new (Rmin_l x y) || add_new (Rmin_r x y)
  | |- context[sqrt ?x]  => add_new (sqrt_pos x)
  | _ : context[sqrt ?x] |- _ => add_new (sqrt_pos x)
  | |- context[sqrt ?x] =>
    lazymatch goal with
    | _ : 0 < sqrt x |- _ => fail
    | _ => assert (0 < sqrt x) by (apply sqrt_lt_R0; lra)
    end
  | _ : context[sqrt ?x] |- _ =>
    lazymatch goal with
    | _ : 0 < sqrt x |- _ => fail
    | _ => assert (0 < sqrt x) by (apply sqrt_lt_R0; lra)
    end
  end.

Ltac merge_inv_args :=
  unfold Rdiv;
  repeat match goal with
  | |- context [Rinv ?a] =>
      lazymatch a with IZR _ => fail | _ => idtac end;
      match goal with
      | |- context [Rinv ?b] =>
          tryif constr_eq a b then fail else idtac;
          lazymatch b with IZR _ => fail | _ => idtac end;
          replace (Rinv b) with (Rinv a) by (f_equal; ring)
      end
  end.

Ltac abstract_invs :=
  unfold Rdiv;
  repeat match goal with
  | |- context [Rinv ?t] =>
      lazymatch t with
      | IZR _ => fail
      | _ => let i := fresh "inv" in
             set (i := Rinv t) in *; clearbody i
      end
  end.

Module ModalState.
    Record t := mk {
          dg_state_rho_0 : R;
  dg_state_rho_1 : R;
  dg_state_rho_2 : R;
  dg_state_momx_0 : R;
  dg_state_momx_1 : R;
  dg_state_momx_2 : R;
  dg_state_momy_0 : R;
  dg_state_momy_1 : R;
  dg_state_momy_2 : R;
  dg_state_momz_0 : R;
  dg_state_momz_1 : R;
  dg_state_momz_2 : R;
  dg_state_Bx_0 : R;
  dg_state_Bx_1 : R;
  dg_state_Bx_2 : R;
  dg_state_By_0 : R;
  dg_state_By_1 : R;
  dg_state_By_2 : R;
  dg_state_Bz_0 : R;
  dg_state_Bz_1 : R;
  dg_state_Bz_2 : R;
  dg_state_energy_0 : R;
  dg_state_energy_1 : R;
  dg_state_energy_2 : R;
  dg_state_psi_0 : R;
  dg_state_psi_1 : R;
  dg_state_psi_2 : R;
    }.
End ModalState.

Module ModalBasis.
    Record t := mk {
          dg_basis_0 : R;
  dg_basis_1 : R;
  dg_basis_2 : R;
    }.
End ModalBasis.

Module ModalBasis1D.
    Record t := mk {
          xModalBasis : ModalBasis.t;
    }.
End ModalBasis1D.

Definition xModalBasisExprs (xi : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := xi;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * xi * xi) - 1))
  |}.

Definition modalBasis (xi : R) : ModalBasis1D.t :=
  {|
    ModalBasis1D.xModalBasis := xModalBasisExprs xi;
  |}.

Module ModalReconstruction.
    Record t := mk {
          dg_reconstruction_rho : R;
  dg_reconstruction_momx : R;
  dg_reconstruction_momy : R;
  dg_reconstruction_momz : R;
  dg_reconstruction_Bx : R;
  dg_reconstruction_By : R;
  dg_reconstruction_Bz : R;
  dg_reconstruction_energy : R;
  dg_reconstruction_psi : R;
    }.
End ModalReconstruction.

Module ModalReconstruction1D.
    Record t := mk {
          xModalReconstruction : ModalReconstruction.t;
    }.
End ModalReconstruction1D.

Definition xLeftModalReconstructionExprs (xi : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    ModalReconstruction.dg_reconstruction_rho := ((rho_0 - rho_1) + rho_2);
    ModalReconstruction.dg_reconstruction_momx := ((momx_0 - momx_1) + momx_2);
    ModalReconstruction.dg_reconstruction_momy := ((momy_0 - momy_1) + momy_2);
    ModalReconstruction.dg_reconstruction_momz := ((momz_0 - momz_1) + momz_2);
    ModalReconstruction.dg_reconstruction_Bx := ((Bx_0 - Bx_1) + Bx_2);
    ModalReconstruction.dg_reconstruction_By := ((By_0 - By_1) + By_2);
    ModalReconstruction.dg_reconstruction_Bz := ((Bz_0 - Bz_1) + Bz_2);
    ModalReconstruction.dg_reconstruction_energy := ((energy_0 - energy_1) + energy_2);
    ModalReconstruction.dg_reconstruction_psi := ((psi_0 - psi_1) + psi_2)
  |}.

Definition xRightModalReconstructionExprs (xi : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    ModalReconstruction.dg_reconstruction_rho := ((rho_0 + rho_1) + rho_2);
    ModalReconstruction.dg_reconstruction_momx := ((momx_0 + momx_1) + momx_2);
    ModalReconstruction.dg_reconstruction_momy := ((momy_0 + momy_1) + momy_2);
    ModalReconstruction.dg_reconstruction_momz := ((momz_0 + momz_1) + momz_2);
    ModalReconstruction.dg_reconstruction_Bx := ((Bx_0 + Bx_1) + Bx_2);
    ModalReconstruction.dg_reconstruction_By := ((By_0 + By_1) + By_2);
    ModalReconstruction.dg_reconstruction_Bz := ((Bz_0 + Bz_1) + Bz_2);
    ModalReconstruction.dg_reconstruction_energy := ((energy_0 + energy_1) + energy_2);
    ModalReconstruction.dg_reconstruction_psi := ((psi_0 + psi_1) + psi_2)
  |}.

Definition leftModalReconstruction (xi : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction1D.t :=
  {|
    ModalReconstruction1D.xModalReconstruction := xLeftModalReconstructionExprs xi C P U_DG
  |}.

Definition rightModalReconstruction (xi : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction1D.t :=
  {|
    ModalReconstruction1D.xModalReconstruction := xRightModalReconstructionExprs xi C P U_DG
  |}.

Theorem xLeftModalReconstructionConsistent (xi : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_rho)) = U.(State.rho) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_momx)) = U.(State.momx) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_momy)) = U.(State.momy) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_momz)) = U.(State.momz) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_energy)) = U.(State.energy) /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem xRightModalReconstructionConsistent (xi : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
      |} in
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_rho)) = U.(State.rho) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_momx)) = U.(State.momx) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_momy)) = U.(State.momy) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_momz)) = U.(State.momz) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_energy)) = U.(State.energy) /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem xLeftModalReconstructionLinearityPreservation (xi : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := D;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := D;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := D;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := D;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := D;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := D;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := D;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := D;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := D;
        ModalState.dg_state_psi_2 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_rho)) = U.(State.rho) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_momx)) = U.(State.momx) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_momy)) = U.(State.momy) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_momz)) = U.(State.momz) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_energy)) = U.(State.energy) - D /\
    ((xLeftModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) - D.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem xRightModalReconstructionLinearityPreservation (xi : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := D;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := D;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := D;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := D;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := D;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := D;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := D;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := D;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := D;
        ModalState.dg_state_psi_2 := 0;
      |} in
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_rho)) = U.(State.rho) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_momx)) = U.(State.momx) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_momy)) = U.(State.momy) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_momz)) = U.(State.momz) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_energy)) = U.(State.energy) + D /\
    ((xRightModalReconstructionExprs xi C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) + D.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Module VolumeIntegral.
    Record t := mk {
          dg_volume_integral_rho_0 : R;
  dg_volume_integral_rho_1 : R;
  dg_volume_integral_rho_2 : R;
  dg_volume_integral_momx_0 : R;
  dg_volume_integral_momx_1 : R;
  dg_volume_integral_momx_2 : R;
  dg_volume_integral_momy_0 : R;
  dg_volume_integral_momy_1 : R;
  dg_volume_integral_momy_2 : R;
  dg_volume_integral_momz_0 : R;
  dg_volume_integral_momz_1 : R;
  dg_volume_integral_momz_2 : R;
  dg_volume_integral_Bx_0 : R;
  dg_volume_integral_Bx_1 : R;
  dg_volume_integral_Bx_2 : R;
  dg_volume_integral_By_0 : R;
  dg_volume_integral_By_1 : R;
  dg_volume_integral_By_2 : R;
  dg_volume_integral_Bz_0 : R;
  dg_volume_integral_Bz_1 : R;
  dg_volume_integral_Bz_2 : R;
  dg_volume_integral_energy_0 : R;
  dg_volume_integral_energy_1 : R;
  dg_volume_integral_energy_2 : R;
  dg_volume_integral_psi_0 : R;
  dg_volume_integral_psi_1 : R;
  dg_volume_integral_psi_2 : R;
    }.
End VolumeIntegral.

Module VolumeIntegral1D.
    Record t := mk {
          xVolumeIntegral : VolumeIntegral.t;
    }.
End VolumeIntegral1D.

Definition xVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let expr1 := (5 / 9) in
  let expr2 := (sqrt (3 / 5)) in
  let expr3 := (expr2 * momx_1) in
  let expr4 := ((2 / 5 : R) * momx_2) in
  let expr5 := ((momx_0 - expr3) + expr4) in
  let expr6 := (8 / 9) in
  let expr7 := (momx_0 - ((1 / 2 : R) * momx_2)) in
  let expr8 := ((momx_0 + expr3) + expr4) in
  let expr9 := (expr2 * rho_1) in
  let expr10 := ((2 / 5 : R) * rho_2) in
  let expr11 := ((rho_0 - expr9) + expr10) in
  let expr12 := ((expr5 * expr5) / expr11) in
  let expr13 := (gas_gamma - 1) in
  let expr14 := (expr2 * energy_1) in
  let expr15 := ((2 / 5 : R) * energy_2) in
  let expr16 := ((energy_0 - expr14) + expr15) in
  let expr17 := (expr2 * momy_1) in
  let expr18 := ((2 / 5 : R) * momy_2) in
  let expr19 := ((momy_0 - expr17) + expr18) in
  let expr20 := (expr2 * momz_1) in
  let expr21 := ((2 / 5 : R) * momz_2) in
  let expr22 := ((momz_0 - expr20) + expr21) in
  let expr23 := (expr2 * Bx_1) in
  let expr24 := ((2 / 5 : R) * Bx_2) in
  let expr25 := ((Bx_0 - expr23) + expr24) in
  let expr26 := (expr25 * expr25) in
  let expr27 := (expr2 * By_1) in
  let expr28 := ((2 / 5 : R) * By_2) in
  let expr29 := ((By_0 - expr27) + expr28) in
  let expr30 := (expr2 * Bz_1) in
  let expr31 := ((2 / 5 : R) * Bz_2) in
  let expr32 := ((Bz_0 - expr30) + expr31) in
  let expr33 := ((1 / 2 : R) * (expr26 + (expr29 * expr29) + (expr32 * expr32))) in
  let expr34 := ((expr13 * (expr16 - (((1 / 2 : R) * (expr12 + ((expr19 * expr19) / expr11) + ((expr22 * expr22) /
    expr11))) + expr33))) + expr33) in
  let expr35 := ((expr12 + expr34) - expr26) in
  let expr36 := (rho_0 - ((1 / 2 : R) * rho_2)) in
  let expr37 := ((expr7 * expr7) / expr36) in
  let expr38 := (energy_0 - ((1 / 2 : R) * energy_2)) in
  let expr39 := (momy_0 - ((1 / 2 : R) * momy_2)) in
  let expr40 := (momz_0 - ((1 / 2 : R) * momz_2)) in
  let expr41 := (Bx_0 - ((1 / 2 : R) * Bx_2)) in
  let expr42 := (expr41 * expr41) in
  let expr43 := (By_0 - ((1 / 2 : R) * By_2)) in
  let expr44 := (Bz_0 - ((1 / 2 : R) * Bz_2)) in
  let expr45 := ((1 / 2 : R) * (expr42 + (expr43 * expr43) + (expr44 * expr44))) in
  let expr46 := ((expr13 * (expr38 - (((1 / 2 : R) * (expr37 + ((expr39 * expr39) / expr36) + ((expr40 * expr40) /
    expr36))) + expr45))) + expr45) in
  let expr47 := ((rho_0 + expr9) + expr10) in
  let expr48 := ((expr8 * expr8) / expr47) in
  let expr49 := ((energy_0 + expr14) + expr15) in
  let expr50 := ((momy_0 + expr17) + expr18) in
  let expr51 := ((momz_0 + expr20) + expr21) in
  let expr52 := ((Bx_0 + expr23) + expr24) in
  let expr53 := (expr52 * expr52) in
  let expr54 := ((By_0 + expr27) + expr28) in
  let expr55 := ((Bz_0 + expr30) + expr31) in
  let expr56 := ((1 / 2 : R) * (expr53 + (expr54 * expr54) + (expr55 * expr55))) in
  let expr57 := ((expr13 * (expr49 - (((1 / 2 : R) * (expr48 + ((expr50 * expr50) / expr47) + ((expr51 * expr51) /
    expr47))) + expr56))) + expr56) in
  let expr58 := ((expr48 + expr57) - expr53) in
  let expr59 := (((expr5 * expr19) / expr11) - (expr25 * expr29)) in
  let expr60 := (((expr8 * expr50) / expr47) - (expr52 * expr54)) in
  let expr61 := (((expr5 * expr22) / expr11) - (expr25 * expr32)) in
  let expr62 := (((expr8 * expr51) / expr47) - (expr52 * expr55)) in
  let expr63 := (expr2 * psi_1) in
  let expr64 := ((2 / 5 : R) * psi_2) in
  let expr65 := ((psi_0 - expr63) + expr64) in
  let expr66 := ((psi_0 + expr63) + expr64) in
  let expr67 := (expr5 / expr11) in
  let expr68 := (expr19 / expr11) in
  let expr69 := ((expr29 * expr67) - (expr25 * expr68)) in
  let expr70 := (expr7 / expr36) in
  let expr71 := (expr39 / expr36) in
  let expr72 := (expr8 / expr47) in
  let expr73 := (expr50 / expr47) in
  let expr74 := ((expr54 * expr72) - (expr52 * expr73)) in
  let expr75 := (expr22 / expr11) in
  let expr76 := ((expr32 * expr67) - (expr25 * expr75)) in
  let expr77 := (expr40 / expr36) in
  let expr78 := (expr51 / expr47) in
  let expr79 := ((expr55 * expr72) - (expr52 * expr78)) in
  let expr80 := (((expr16 + expr34) * expr67) - (expr25 * ((expr25 * expr67) + (expr29 * expr68) + (expr32 * expr75))))
    in
  let expr81 := (((expr49 + expr57) * expr72) - (expr52 * ((expr52 * expr72) + (expr54 * expr73) + (expr55 * expr78))))
    in
  let expr82 := (ch * ch) in
  let expr83 := (expr82 * expr25) in
  let expr84 := (expr82 * expr52) in
  let expr85 := ((5 / 3) * expr2) in
  {|
    VolumeIntegral.dg_volume_integral_rho_0 := 0;
    VolumeIntegral.dg_volume_integral_rho_1 := (((expr1 * expr5) + (expr6 * expr7)) + (expr1 * expr8));
    VolumeIntegral.dg_volume_integral_rho_2 := (expr85 * (expr8 - expr5));
    VolumeIntegral.dg_volume_integral_momx_0 := 0;
    VolumeIntegral.dg_volume_integral_momx_1 := (((expr1 * expr35) + (expr6 * ((expr37 + expr46) - expr42))) + (expr1 *
      expr58));
    VolumeIntegral.dg_volume_integral_momx_2 := (expr85 * (expr58 - expr35));
    VolumeIntegral.dg_volume_integral_momy_0 := 0;
    VolumeIntegral.dg_volume_integral_momy_1 := (((expr1 * expr59) + (expr6 * (((expr7 * expr39) / expr36) - (expr41 *
      expr43)))) + (expr1 * expr60));
    VolumeIntegral.dg_volume_integral_momy_2 := (expr85 * (expr60 - expr59));
    VolumeIntegral.dg_volume_integral_momz_0 := 0;
    VolumeIntegral.dg_volume_integral_momz_1 := (((expr1 * expr61) + (expr6 * (((expr7 * expr40) / expr36) - (expr41 *
      expr44)))) + (expr1 * expr62));
    VolumeIntegral.dg_volume_integral_momz_2 := (expr85 * (expr62 - expr61));
    VolumeIntegral.dg_volume_integral_Bx_0 := 0;
    VolumeIntegral.dg_volume_integral_Bx_1 := (((expr1 * expr65) + (expr6 * (psi_0 - ((1 / 2 : R) * psi_2)))) + (expr1 *
      expr66));
    VolumeIntegral.dg_volume_integral_Bx_2 := (expr85 * (expr66 - expr65));
    VolumeIntegral.dg_volume_integral_By_0 := 0;
    VolumeIntegral.dg_volume_integral_By_1 := (((expr1 * expr69) + (expr6 * ((expr43 * expr70) - (expr41 * expr71)))) +
      (expr1 * expr74));
    VolumeIntegral.dg_volume_integral_By_2 := (expr85 * (expr74 - expr69));
    VolumeIntegral.dg_volume_integral_Bz_0 := 0;
    VolumeIntegral.dg_volume_integral_Bz_1 := (((expr1 * expr76) + (expr6 * ((expr44 * expr70) - (expr41 * expr77)))) +
      (expr1 * expr79));
    VolumeIntegral.dg_volume_integral_Bz_2 := (expr85 * (expr79 - expr76));
    VolumeIntegral.dg_volume_integral_energy_0 := 0;
    VolumeIntegral.dg_volume_integral_energy_1 := (((expr1 * expr80) + (expr6 * (((expr38 + expr46) * expr70) - (expr41
      * ((expr41 * expr70) + (expr43 * expr71) + (expr44 * expr77)))))) + (expr1 * expr81));
    VolumeIntegral.dg_volume_integral_energy_2 := (expr85 * (expr81 - expr80));
    VolumeIntegral.dg_volume_integral_psi_0 := 0;
    VolumeIntegral.dg_volume_integral_psi_1 := (((expr1 * expr83) + (expr6 * (expr82 * expr41))) + (expr1 * expr84));
    VolumeIntegral.dg_volume_integral_psi_2 := (expr85 * (expr84 - expr83));
  |}.

Definition volumeIntegrals (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral1D.t :=
  {|
    VolumeIntegral1D.xVolumeIntegral := xVolumeIntegralExprs C P U_DG;
  |}.

Theorem xVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_rho_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momx_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momy_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momz_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_energy_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_0)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem xVolumeIntegralLinearityPreservation (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_rho_1)) = 2 * (xFluxExprs C P U).(Flux.flux_rho) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momx_1)) = 2 * (xFluxExprs C P U).(Flux.flux_momx) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momy_1)) = 2 * (xFluxExprs C P U).(Flux.flux_momy) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momz_1)) = 2 * (xFluxExprs C P U).(Flux.flux_momz) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_1)) = 2 * (xFluxExprs C P U).(Flux.flux_Bx) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_1)) = 2 * (xFluxExprs C P U).(Flux.flux_By) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_1)) = 2 * (xFluxExprs C P U).(Flux.flux_Bz) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_energy_1)) = 2 * (xFluxExprs C P U).(Flux.flux_energy) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_1)) = 2 * (xFluxExprs C P U).(Flux.flux_psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

End hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d.

  Module hyperbolic_ideal_mhd_1d_ssp_rk3.

Import hyperbolic_ideal_mhd_1d.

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

Module Stages1D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages1D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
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
    (P : Parameters.t) (dt : R) : Stages1D.t :=
  {|
    Stages1D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages1D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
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

End hyperbolic_ideal_mhd_1d_ssp_rk3.