(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module hyperbolic_ideal_mhd_2d.

Module Coordinates.
    Record t := mk {
          x : R;
  y : R;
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

Module Fluxes2D.
    Record t := mk {
          xFlux : Flux.t;
  yFlux : Flux.t;
    }.
End Fluxes2D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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
  let expr3 := (Bx * Bx) in
  let expr4 := (By * By) in
  let expr5 := ((1 / 2 : R) * (expr3 + expr4 + (Bz * Bz))) in
  let expr6 := (((gas_gamma - 1) * (energy - (((1 / 2 : R) * (expr1 + expr2 + ((momz * momz) / rho))) + expr5))) +
    expr5) in
  let expr7 := (momx / rho) in
  let expr8 := (By * expr7) in
  let expr9 := (momy / rho) in
  let expr10 := (Bx * expr9) in
  let expr11 := (momz / rho) in
  let expr12 := (energy + expr6) in
  let expr13 := ((Bx * expr7) + (By * expr9) + (Bz * expr11)) in
  let expr14 := (ch * ch) in
  {|
    Flux.flux_rho := momx;
    Flux.flux_momx := ((expr1 + expr6) - expr3);
    Flux.flux_momy := (((momx * momy) / rho) - (Bx * By));
    Flux.flux_momz := (((momx * momz) / rho) - (Bx * Bz));
    Flux.flux_Bx := psi;
    Flux.flux_By := (expr8 - expr10);
    Flux.flux_Bz := ((Bz * expr7) - (Bx * expr11));
    Flux.flux_energy := ((expr12 * expr7) - (Bx * expr13));
    Flux.flux_psi := (expr14 * Bx);
  |}.

Definition yFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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
  let expr3 := (Bx * Bx) in
  let expr4 := (By * By) in
  let expr5 := ((1 / 2 : R) * (expr3 + expr4 + (Bz * Bz))) in
  let expr6 := (((gas_gamma - 1) * (energy - (((1 / 2 : R) * (expr1 + expr2 + ((momz * momz) / rho))) + expr5))) +
    expr5) in
  let expr7 := (momx / rho) in
  let expr8 := (By * expr7) in
  let expr9 := (momy / rho) in
  let expr10 := (Bx * expr9) in
  let expr11 := (momz / rho) in
  let expr12 := (energy + expr6) in
  let expr13 := ((Bx * expr7) + (By * expr9) + (Bz * expr11)) in
  let expr14 := (ch * ch) in
  {|
    Flux.flux_rho := momy;
    Flux.flux_momx := (((momy * momx) / rho) - (By * Bx));
    Flux.flux_momy := ((expr2 + expr6) - expr4);
    Flux.flux_momz := (((momy * momz) / rho) - (By * Bz));
    Flux.flux_Bx := (expr10 - expr8);
    Flux.flux_By := psi;
    Flux.flux_Bz := ((Bz * expr9) - (By * expr11));
    Flux.flux_energy := ((expr12 * expr9) - (By * expr13));
    Flux.flux_psi := (expr14 * By);
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes2D.t :=
  {|
    Fluxes2D.xFlux := xFluxExprs C P U;
    Fluxes2D.yFlux := yFluxExprs C P U;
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

Module WaveSpeedEstimate2D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
  yWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate2D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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
  let expr5 := (expr3 + expr4 + (Bz * Bz)) in
  let expr6 := ((sqrt expr5) / (sqrt rho)) in
  let expr7 := (expr6 * expr6) in
  let expr8 := (sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : R) * (((momx * momx) / rho) + ((momy * momy)
    / rho) + ((momz * momz) / rho))) + ((1 / 2 : R) * expr5))))) / rho)) in
  let expr9 := (expr8 * expr8) in
  let expr10 := (expr7 + expr9) in
  let expr11 := (expr10 * expr10) in
  let expr12 := (sqrt (expr3 / rho)) in
  let expr13 := (sqrt (expr11 - (4 * expr12 * expr12 * expr8 * expr8))) in
  let expr14 := (sqrt ((1 / 2 : R) * (expr7 + expr9 + expr13))) in
  let expr15 := (sqrt ((1 / 2 : R) * (expr10 - expr13))) in
  let expr16 := (momy / rho) in
  let expr17 := (sqrt (expr4 / rho)) in
  let expr18 := (sqrt (expr11 - (4 * expr17 * expr17 * expr8 * expr8))) in
  let expr19 := (sqrt ((1 / 2 : R) * (expr7 + expr9 + expr18))) in
  let expr20 := (sqrt ((1 / 2 : R) * (expr10 - expr18))) in
  {|
    WaveSpeed.mu1 := expr1;
    WaveSpeed.mu2 := (expr2 - expr14);
    WaveSpeed.mu3 := (expr2 - expr15);
    WaveSpeed.mu4 := (expr2 - expr12);
    WaveSpeed.mu5 := expr2;
    WaveSpeed.mu6 := (expr2 + expr12);
    WaveSpeed.mu7 := (expr2 + expr15);
    WaveSpeed.mu8 := (expr2 + expr14);
    WaveSpeed.mu9 := ch;
  |}.

Definition yWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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
  let expr5 := (expr3 + expr4 + (Bz * Bz)) in
  let expr6 := ((sqrt expr5) / (sqrt rho)) in
  let expr7 := (expr6 * expr6) in
  let expr8 := (sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : R) * (((momx * momx) / rho) + ((momy * momy)
    / rho) + ((momz * momz) / rho))) + ((1 / 2 : R) * expr5))))) / rho)) in
  let expr9 := (expr8 * expr8) in
  let expr10 := (expr7 + expr9) in
  let expr11 := (expr10 * expr10) in
  let expr12 := (sqrt (expr3 / rho)) in
  let expr13 := (sqrt (expr11 - (4 * expr12 * expr12 * expr8 * expr8))) in
  let expr14 := (sqrt ((1 / 2 : R) * (expr7 + expr9 + expr13))) in
  let expr15 := (sqrt ((1 / 2 : R) * (expr10 - expr13))) in
  let expr16 := (momy / rho) in
  let expr17 := (sqrt (expr4 / rho)) in
  let expr18 := (sqrt (expr11 - (4 * expr17 * expr17 * expr8 * expr8))) in
  let expr19 := (sqrt ((1 / 2 : R) * (expr7 + expr9 + expr18))) in
  let expr20 := (sqrt ((1 / 2 : R) * (expr10 - expr18))) in
  {|
    WaveSpeed.mu1 := expr1;
    WaveSpeed.mu2 := (expr16 - expr19);
    WaveSpeed.mu3 := (expr16 - expr20);
    WaveSpeed.mu4 := (expr16 - expr17);
    WaveSpeed.mu5 := expr16;
    WaveSpeed.mu6 := (expr16 + expr17);
    WaveSpeed.mu7 := (expr16 + expr20);
    WaveSpeed.mu8 := (expr16 + expr19);
    WaveSpeed.mu9 := ch;
  |}.

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate2D.t :=
  {|
    WaveSpeedEstimate2D.xWaveSpeed := xWaveSpeedExprs C P U;
    WaveSpeedEstimate2D.yWaveSpeed := yWaveSpeedExprs C P U;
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

Module FluxJacobians2D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
  yFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians2D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians2D.t :=
  {|
    FluxJacobians2D.xFluxJacobian := xFluxJacobianExprs C P U;
    FluxJacobians2D.yFluxJacobian := yFluxJacobianExprs C P U;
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

Module FluxJacobianEigendecomposition2D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
  yFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition2D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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
  let expr5 := (expr3 + expr4 + (Bz * Bz)) in
  let expr6 := ((sqrt expr5) / (sqrt rho)) in
  let expr7 := (expr6 * expr6) in
  let expr8 := (sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : R) * (((momx * momx) / rho) + ((momy * momy)
    / rho) + ((momz * momz) / rho))) + ((1 / 2 : R) * expr5))))) / rho)) in
  let expr9 := (expr8 * expr8) in
  let expr10 := (expr7 + expr9) in
  let expr11 := (expr10 * expr10) in
  let expr12 := (sqrt (expr3 / rho)) in
  let expr13 := (sqrt (expr11 - (4 * expr12 * expr12 * expr8 * expr8))) in
  let expr14 := (sqrt ((1 / 2 : R) * (expr7 + expr9 + expr13))) in
  let expr15 := (sqrt ((1 / 2 : R) * (expr10 - expr13))) in
  let expr16 := (momy / rho) in
  let expr17 := (sqrt (expr4 / rho)) in
  let expr18 := (sqrt (expr11 - (4 * expr17 * expr17 * expr8 * expr8))) in
  let expr19 := (sqrt ((1 / 2 : R) * (expr7 + expr9 + expr18))) in
  let expr20 := (sqrt ((1 / 2 : R) * (expr10 - expr18))) in
  {|
    FluxJacobianEigen.lambda1 := expr1;
    FluxJacobianEigen.lambda2 := (expr2 - expr14);
    FluxJacobianEigen.lambda3 := (expr2 - expr15);
    FluxJacobianEigen.lambda4 := (expr2 - expr12);
    FluxJacobianEigen.lambda5 := expr2;
    FluxJacobianEigen.lambda6 := (expr2 + expr12);
    FluxJacobianEigen.lambda7 := (expr2 + expr15);
    FluxJacobianEigen.lambda8 := (expr2 + expr14);
    FluxJacobianEigen.lambda9 := ch;
  |}.

Definition yFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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
  let expr5 := (expr3 + expr4 + (Bz * Bz)) in
  let expr6 := ((sqrt expr5) / (sqrt rho)) in
  let expr7 := (expr6 * expr6) in
  let expr8 := (sqrt ((gas_gamma * ((gas_gamma - 1) * (energy - (((1 / 2 : R) * (((momx * momx) / rho) + ((momy * momy)
    / rho) + ((momz * momz) / rho))) + ((1 / 2 : R) * expr5))))) / rho)) in
  let expr9 := (expr8 * expr8) in
  let expr10 := (expr7 + expr9) in
  let expr11 := (expr10 * expr10) in
  let expr12 := (sqrt (expr3 / rho)) in
  let expr13 := (sqrt (expr11 - (4 * expr12 * expr12 * expr8 * expr8))) in
  let expr14 := (sqrt ((1 / 2 : R) * (expr7 + expr9 + expr13))) in
  let expr15 := (sqrt ((1 / 2 : R) * (expr10 - expr13))) in
  let expr16 := (momy / rho) in
  let expr17 := (sqrt (expr4 / rho)) in
  let expr18 := (sqrt (expr11 - (4 * expr17 * expr17 * expr8 * expr8))) in
  let expr19 := (sqrt ((1 / 2 : R) * (expr7 + expr9 + expr18))) in
  let expr20 := (sqrt ((1 / 2 : R) * (expr10 - expr18))) in
  {|
    FluxJacobianEigen.lambda1 := expr1;
    FluxJacobianEigen.lambda2 := (expr16 - expr19);
    FluxJacobianEigen.lambda3 := (expr16 - expr20);
    FluxJacobianEigen.lambda4 := (expr16 - expr17);
    FluxJacobianEigen.lambda5 := expr16;
    FluxJacobianEigen.lambda6 := (expr16 + expr17);
    FluxJacobianEigen.lambda7 := (expr16 + expr20);
    FluxJacobianEigen.lambda8 := (expr16 + expr19);
    FluxJacobianEigen.lambda9 := ch;
  |}.

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition2D.t :=
  {|
    FluxJacobianEigendecomposition2D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition2D.yFluxJacobianEigen := yFluxJacobianEigenExprs C P U;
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

Module DiffusiveFluxes2D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
  yDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes2D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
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

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes2D.t :=
  {|
    DiffusiveFluxes2D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes2D.yDiffusiveFlux := yDiffusiveFluxExprs C P U DU;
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

End hyperbolic_ideal_mhd_2d.

Module hyperbolic_ideal_mhd_2d_hll.

Import hyperbolic_ideal_mhd_2d.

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

Module Waves2D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
  yWaveFamily : WaveFamily.t;
    }.
End Waves2D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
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
  let expr6 := (expr4 + expr5 + (Bz_L * Bz_L)) in
  let expr7 := ((sqrt expr6) / (sqrt rho_L)) in
  let expr8 := (expr7 * expr7) in
  let expr9 := (gas_gamma - 1) in
  let expr10 := ((momx_L * momx_L) / rho_L) in
  let expr11 := ((momy_L * momy_L) / rho_L) in
  let expr12 := ((1 / 2 : R) * expr6) in
  let expr13 := (expr9 * (energy_L - (((1 / 2 : R) * (expr10 + expr11 + ((momz_L * momz_L) / rho_L))) + expr12))) in
  let expr14 := (sqrt ((gas_gamma * expr13) / rho_L)) in
  let expr15 := (expr14 * expr14) in
  let expr16 := (expr8 + expr15) in
  let expr17 := (expr16 * expr16) in
  let expr18 := (sqrt (expr4 / rho_L)) in
  let expr19 := (sqrt ((1 / 2 : R) * (expr8 + expr15 + (sqrt (expr17 - (4 * expr18 * expr18 * expr14 * expr14)))))) in
  let expr20 := (momx_R / rho_R) in
  let expr21 := (Bx_R * Bx_R) in
  let expr22 := (By_R * By_R) in
  let expr23 := (expr21 + expr22 + (Bz_R * Bz_R)) in
  let expr24 := ((sqrt expr23) / (sqrt rho_R)) in
  let expr25 := (expr24 * expr24) in
  let expr26 := ((momx_R * momx_R) / rho_R) in
  let expr27 := ((momy_R * momy_R) / rho_R) in
  let expr28 := ((1 / 2 : R) * expr23) in
  let expr29 := (expr9 * (energy_R - (((1 / 2 : R) * (expr26 + expr27 + ((momz_R * momz_R) / rho_R))) + expr28))) in
  let expr30 := (sqrt ((gas_gamma * expr29) / rho_R)) in
  let expr31 := (expr30 * expr30) in
  let expr32 := (expr25 + expr31) in
  let expr33 := (expr32 * expr32) in
  let expr34 := (sqrt (expr21 / rho_R)) in
  let expr35 := (sqrt ((1 / 2 : R) * (expr25 + expr31 + (sqrt (expr33 - (4 * expr34 * expr34 * expr30 * expr30)))))) in
  let expr36 := (Rmin (expr3 - expr19) (expr20 - expr35)) in
  let expr37 := (Rmax (expr3 + expr19) (expr20 + expr35)) in
  let expr38 := (expr36 + expr37) in
  let expr39 := (momx_R - momx_L) in
  let expr40 := (expr37 - expr36) in
  let expr41 := ((((1 / 2 : R) * (expr38 * expr1)) - expr39) / expr40) in
  let expr42 := ((1 / 2 : R) * expr39) in
  let expr43 := (expr29 + expr28) in
  let expr44 := (expr13 + expr12) in
  let expr45 := ((((1 / 2 : R) * (expr38 * expr39)) - (((expr26 + expr43) - expr21) - ((expr10 + expr44) - expr4))) /
    expr40) in
  let expr46 := (momy_R - momy_L) in
  let expr47 := ((1 / 2 : R) * expr46) in
  let expr48 := ((((1 / 2 : R) * (expr38 * expr46)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L *
    momy_L) / rho_L) - (Bx_L * By_L)))) / expr40) in
  let expr49 := (momz_R - momz_L) in
  let expr50 := ((1 / 2 : R) * expr49) in
  let expr51 := ((((1 / 2 : R) * (expr38 * expr49)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L *
    momz_L) / rho_L) - (Bx_L * Bz_L)))) / expr40) in
  let expr52 := (Bx_R - Bx_L) in
  let expr53 := ((1 / 2 : R) * expr52) in
  let expr54 := (psi_R - psi_L) in
  let expr55 := ((((1 / 2 : R) * (expr38 * expr52)) - expr54) / expr40) in
  let expr56 := (By_R - By_L) in
  let expr57 := ((1 / 2 : R) * expr56) in
  let expr58 := (By_R * expr20) in
  let expr59 := (momy_R / rho_R) in
  let expr60 := (Bx_R * expr59) in
  let expr61 := (By_L * expr3) in
  let expr62 := (momy_L / rho_L) in
  let expr63 := (Bx_L * expr62) in
  let expr64 := ((((1 / 2 : R) * (expr38 * expr56)) - ((expr58 - expr60) - (expr61 - expr63))) / expr40) in
  let expr65 := (Bz_R - Bz_L) in
  let expr66 := ((1 / 2 : R) * expr65) in
  let expr67 := (momz_R / rho_R) in
  let expr68 := (momz_L / rho_L) in
  let expr69 := ((((1 / 2 : R) * (expr38 * expr65)) - (((Bz_R * expr20) - (Bx_R * expr67)) - ((Bz_L * expr3) - (Bx_L *
    expr68)))) / expr40) in
  let expr70 := (energy_R - energy_L) in
  let expr71 := ((1 / 2 : R) * expr70) in
  let expr72 := (energy_R + expr43) in
  let expr73 := ((Bx_R * expr20) + (By_R * expr59) + (Bz_R * expr67)) in
  let expr74 := (energy_L + expr44) in
  let expr75 := ((Bx_L * expr3) + (By_L * expr62) + (Bz_L * expr68)) in
  let expr76 := ((((1 / 2 : R) * (expr38 * expr70)) - (((expr72 * expr20) - (Bx_R * expr73)) - ((expr74 * expr3) - (Bx_L
    * expr75)))) / expr40) in
  let expr77 := ((1 / 2 : R) * expr54) in
  let expr78 := (ch * ch) in
  let expr79 := ((((1 / 2 : R) * (expr38 * expr54)) - ((expr78 * Bx_R) - (expr78 * Bx_L))) / expr40) in
  let expr80 := (sqrt (expr5 / rho_L)) in
  let expr81 := (sqrt ((1 / 2 : R) * (expr8 + expr15 + (sqrt (expr17 - (4 * expr80 * expr80 * expr14 * expr14)))))) in
  let expr82 := (sqrt (expr22 / rho_R)) in
  let expr83 := (sqrt ((1 / 2 : R) * (expr25 + expr31 + (sqrt (expr33 - (4 * expr82 * expr82 * expr30 * expr30)))))) in
  let expr84 := (Rmin (expr62 - expr81) (expr59 - expr83)) in
  let expr85 := (Rmax (expr62 + expr81) (expr59 + expr83)) in
  let expr86 := (expr84 + expr85) in
  let expr87 := (expr85 - expr84) in
  let expr88 := ((((1 / 2 : R) * (expr86 * expr1)) - expr46) / expr87) in
  let expr89 := ((((1 / 2 : R) * (expr86 * expr39)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L *
    momx_L) / rho_L) - (By_L * Bx_L)))) / expr87) in
  let expr90 := ((((1 / 2 : R) * (expr86 * expr46)) - (((expr27 + expr43) - expr22) - ((expr11 + expr44) - expr5))) /
    expr87) in
  let expr91 := ((((1 / 2 : R) * (expr86 * expr49)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L *
    momz_L) / rho_L) - (By_L * Bz_L)))) / expr87) in
  let expr92 := ((((1 / 2 : R) * (expr86 * expr52)) - ((expr60 - expr58) - (expr63 - expr61))) / expr87) in
  let expr93 := ((((1 / 2 : R) * (expr86 * expr56)) - expr54) / expr87) in
  let expr94 := ((((1 / 2 : R) * (expr86 * expr65)) - (((Bz_R * expr59) - (By_R * expr67)) - ((Bz_L * expr62) - (By_L *
    expr68)))) / expr87) in
  let expr95 := ((((1 / 2 : R) * (expr86 * expr70)) - (((expr72 * expr59) - (By_R * expr73)) - ((expr74 * expr62) -
    (By_L * expr75)))) / expr87) in
  let expr96 := ((((1 / 2 : R) * (expr86 * expr54)) - ((expr78 * By_R) - (expr78 * By_L))) / expr87) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_rho := (expr2 + expr41);
        Wave.wave_momx := (expr42 + expr45);
        Wave.wave_momy := (expr47 + expr48);
        Wave.wave_momz := (expr50 + expr51);
        Wave.wave_Bx := (expr53 + expr55);
        Wave.wave_By := (expr57 + expr64);
        Wave.wave_Bz := (expr66 + expr69);
        Wave.wave_energy := (expr71 + expr76);
        Wave.wave_psi := (expr77 + expr79);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_rho := (expr2 - expr41);
        Wave.wave_momx := (expr42 - expr45);
        Wave.wave_momy := (expr47 - expr48);
        Wave.wave_momz := (expr50 - expr51);
        Wave.wave_Bx := (expr53 - expr55);
        Wave.wave_By := (expr57 - expr64);
        Wave.wave_Bz := (expr66 - expr69);
        Wave.wave_energy := (expr71 - expr76);
        Wave.wave_psi := (expr77 - expr79);
      |};
  |}.

Definition yWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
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
  let expr6 := (expr4 + expr5 + (Bz_L * Bz_L)) in
  let expr7 := ((sqrt expr6) / (sqrt rho_L)) in
  let expr8 := (expr7 * expr7) in
  let expr9 := (gas_gamma - 1) in
  let expr10 := ((momx_L * momx_L) / rho_L) in
  let expr11 := ((momy_L * momy_L) / rho_L) in
  let expr12 := ((1 / 2 : R) * expr6) in
  let expr13 := (expr9 * (energy_L - (((1 / 2 : R) * (expr10 + expr11 + ((momz_L * momz_L) / rho_L))) + expr12))) in
  let expr14 := (sqrt ((gas_gamma * expr13) / rho_L)) in
  let expr15 := (expr14 * expr14) in
  let expr16 := (expr8 + expr15) in
  let expr17 := (expr16 * expr16) in
  let expr18 := (sqrt (expr4 / rho_L)) in
  let expr19 := (sqrt ((1 / 2 : R) * (expr8 + expr15 + (sqrt (expr17 - (4 * expr18 * expr18 * expr14 * expr14)))))) in
  let expr20 := (momx_R / rho_R) in
  let expr21 := (Bx_R * Bx_R) in
  let expr22 := (By_R * By_R) in
  let expr23 := (expr21 + expr22 + (Bz_R * Bz_R)) in
  let expr24 := ((sqrt expr23) / (sqrt rho_R)) in
  let expr25 := (expr24 * expr24) in
  let expr26 := ((momx_R * momx_R) / rho_R) in
  let expr27 := ((momy_R * momy_R) / rho_R) in
  let expr28 := ((1 / 2 : R) * expr23) in
  let expr29 := (expr9 * (energy_R - (((1 / 2 : R) * (expr26 + expr27 + ((momz_R * momz_R) / rho_R))) + expr28))) in
  let expr30 := (sqrt ((gas_gamma * expr29) / rho_R)) in
  let expr31 := (expr30 * expr30) in
  let expr32 := (expr25 + expr31) in
  let expr33 := (expr32 * expr32) in
  let expr34 := (sqrt (expr21 / rho_R)) in
  let expr35 := (sqrt ((1 / 2 : R) * (expr25 + expr31 + (sqrt (expr33 - (4 * expr34 * expr34 * expr30 * expr30)))))) in
  let expr36 := (Rmin (expr3 - expr19) (expr20 - expr35)) in
  let expr37 := (Rmax (expr3 + expr19) (expr20 + expr35)) in
  let expr38 := (expr36 + expr37) in
  let expr39 := (momx_R - momx_L) in
  let expr40 := (expr37 - expr36) in
  let expr41 := ((((1 / 2 : R) * (expr38 * expr1)) - expr39) / expr40) in
  let expr42 := ((1 / 2 : R) * expr39) in
  let expr43 := (expr29 + expr28) in
  let expr44 := (expr13 + expr12) in
  let expr45 := ((((1 / 2 : R) * (expr38 * expr39)) - (((expr26 + expr43) - expr21) - ((expr10 + expr44) - expr4))) /
    expr40) in
  let expr46 := (momy_R - momy_L) in
  let expr47 := ((1 / 2 : R) * expr46) in
  let expr48 := ((((1 / 2 : R) * (expr38 * expr46)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L *
    momy_L) / rho_L) - (Bx_L * By_L)))) / expr40) in
  let expr49 := (momz_R - momz_L) in
  let expr50 := ((1 / 2 : R) * expr49) in
  let expr51 := ((((1 / 2 : R) * (expr38 * expr49)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L *
    momz_L) / rho_L) - (Bx_L * Bz_L)))) / expr40) in
  let expr52 := (Bx_R - Bx_L) in
  let expr53 := ((1 / 2 : R) * expr52) in
  let expr54 := (psi_R - psi_L) in
  let expr55 := ((((1 / 2 : R) * (expr38 * expr52)) - expr54) / expr40) in
  let expr56 := (By_R - By_L) in
  let expr57 := ((1 / 2 : R) * expr56) in
  let expr58 := (By_R * expr20) in
  let expr59 := (momy_R / rho_R) in
  let expr60 := (Bx_R * expr59) in
  let expr61 := (By_L * expr3) in
  let expr62 := (momy_L / rho_L) in
  let expr63 := (Bx_L * expr62) in
  let expr64 := ((((1 / 2 : R) * (expr38 * expr56)) - ((expr58 - expr60) - (expr61 - expr63))) / expr40) in
  let expr65 := (Bz_R - Bz_L) in
  let expr66 := ((1 / 2 : R) * expr65) in
  let expr67 := (momz_R / rho_R) in
  let expr68 := (momz_L / rho_L) in
  let expr69 := ((((1 / 2 : R) * (expr38 * expr65)) - (((Bz_R * expr20) - (Bx_R * expr67)) - ((Bz_L * expr3) - (Bx_L *
    expr68)))) / expr40) in
  let expr70 := (energy_R - energy_L) in
  let expr71 := ((1 / 2 : R) * expr70) in
  let expr72 := (energy_R + expr43) in
  let expr73 := ((Bx_R * expr20) + (By_R * expr59) + (Bz_R * expr67)) in
  let expr74 := (energy_L + expr44) in
  let expr75 := ((Bx_L * expr3) + (By_L * expr62) + (Bz_L * expr68)) in
  let expr76 := ((((1 / 2 : R) * (expr38 * expr70)) - (((expr72 * expr20) - (Bx_R * expr73)) - ((expr74 * expr3) - (Bx_L
    * expr75)))) / expr40) in
  let expr77 := ((1 / 2 : R) * expr54) in
  let expr78 := (ch * ch) in
  let expr79 := ((((1 / 2 : R) * (expr38 * expr54)) - ((expr78 * Bx_R) - (expr78 * Bx_L))) / expr40) in
  let expr80 := (sqrt (expr5 / rho_L)) in
  let expr81 := (sqrt ((1 / 2 : R) * (expr8 + expr15 + (sqrt (expr17 - (4 * expr80 * expr80 * expr14 * expr14)))))) in
  let expr82 := (sqrt (expr22 / rho_R)) in
  let expr83 := (sqrt ((1 / 2 : R) * (expr25 + expr31 + (sqrt (expr33 - (4 * expr82 * expr82 * expr30 * expr30)))))) in
  let expr84 := (Rmin (expr62 - expr81) (expr59 - expr83)) in
  let expr85 := (Rmax (expr62 + expr81) (expr59 + expr83)) in
  let expr86 := (expr84 + expr85) in
  let expr87 := (expr85 - expr84) in
  let expr88 := ((((1 / 2 : R) * (expr86 * expr1)) - expr46) / expr87) in
  let expr89 := ((((1 / 2 : R) * (expr86 * expr39)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L *
    momx_L) / rho_L) - (By_L * Bx_L)))) / expr87) in
  let expr90 := ((((1 / 2 : R) * (expr86 * expr46)) - (((expr27 + expr43) - expr22) - ((expr11 + expr44) - expr5))) /
    expr87) in
  let expr91 := ((((1 / 2 : R) * (expr86 * expr49)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L *
    momz_L) / rho_L) - (By_L * Bz_L)))) / expr87) in
  let expr92 := ((((1 / 2 : R) * (expr86 * expr52)) - ((expr60 - expr58) - (expr63 - expr61))) / expr87) in
  let expr93 := ((((1 / 2 : R) * (expr86 * expr56)) - expr54) / expr87) in
  let expr94 := ((((1 / 2 : R) * (expr86 * expr65)) - (((Bz_R * expr59) - (By_R * expr67)) - ((Bz_L * expr62) - (By_L *
    expr68)))) / expr87) in
  let expr95 := ((((1 / 2 : R) * (expr86 * expr70)) - (((expr72 * expr59) - (By_R * expr73)) - ((expr74 * expr62) -
    (By_L * expr75)))) / expr87) in
  let expr96 := ((((1 / 2 : R) * (expr86 * expr54)) - ((expr78 * By_R) - (expr78 * By_L))) / expr87) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_rho := (expr2 + expr88);
        Wave.wave_momx := (expr42 + expr89);
        Wave.wave_momy := (expr47 + expr90);
        Wave.wave_momz := (expr50 + expr91);
        Wave.wave_Bx := (expr53 + expr92);
        Wave.wave_By := (expr57 + expr93);
        Wave.wave_Bz := (expr66 + expr94);
        Wave.wave_energy := (expr71 + expr95);
        Wave.wave_psi := (expr77 + expr96);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_rho := (expr2 - expr88);
        Wave.wave_momx := (expr42 - expr89);
        Wave.wave_momy := (expr47 - expr90);
        Wave.wave_momz := (expr50 - expr91);
        Wave.wave_Bx := (expr53 - expr92);
        Wave.wave_By := (expr57 - expr93);
        Wave.wave_Bz := (expr66 - expr94);
        Wave.wave_energy := (expr71 - expr95);
        Wave.wave_psi := (expr77 - expr96);
      |};
  |}.

Definition waves (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves2D.t :=
  {|
    Waves2D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
    Waves2D.yWaveFamily := yWaveFamilyExprs CL CR UL UR P;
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

Module StateJumps2D.
    Record t := mk {
          xStateJump : StateJump.t;
  yStateJump : StateJump.t;
    }.
End StateJumps2D.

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

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps2D.t :=
  {|
    StateJumps2D.xStateJump := xStateJumpExprs UL UR;
    StateJumps2D.yStateJump := yStateJumpExprs UL UR;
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

Module WaveSums2D.
    Record t := mk {
          xWaveSum : WaveSum.t;
  yWaveSum : WaveSum.t;
    }.
End WaveSums2D.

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

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums2D.t :=
  {|
    WaveSums2D.xWaveSum := xWaveSumExprs CL CR UL UR P;
    WaveSums2D.yWaveSum := yWaveSumExprs CL CR UL UR P;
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

Module SpeedFamily.
    Record t := mk {
          speed1 : R;
  speed2 : R;
    }.
End SpeedFamily.

Module Speeds2D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
  ySpeedFamily : SpeedFamily.t;
    }.
End Speeds2D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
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
  let expr4 := (expr2 + expr3 + (Bz_L * Bz_L)) in
  let expr5 := ((sqrt expr4) / (sqrt rho_L)) in
  let expr6 := (expr5 * expr5) in
  let expr7 := (gas_gamma - 1) in
  let expr8 := (sqrt ((gas_gamma * (expr7 * (energy_L - (((1 / 2 : R) * (((momx_L * momx_L) / rho_L) + ((momy_L *
    momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : R) * expr4))))) / rho_L)) in
  let expr9 := (expr8 * expr8) in
  let expr10 := (expr6 + expr9) in
  let expr11 := (expr10 * expr10) in
  let expr12 := (sqrt (expr2 / rho_L)) in
  let expr13 := (sqrt ((1 / 2 : R) * (expr6 + expr9 + (sqrt (expr11 - (4 * expr12 * expr12 * expr8 * expr8)))))) in
  let expr14 := (momx_R / rho_R) in
  let expr15 := (Bx_R * Bx_R) in
  let expr16 := (By_R * By_R) in
  let expr17 := (expr15 + expr16 + (Bz_R * Bz_R)) in
  let expr18 := ((sqrt expr17) / (sqrt rho_R)) in
  let expr19 := (expr18 * expr18) in
  let expr20 := (sqrt ((gas_gamma * (expr7 * (energy_R - (((1 / 2 : R) * (((momx_R * momx_R) / rho_R) + ((momy_R *
    momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : R) * expr17))))) / rho_R)) in
  let expr21 := (expr20 * expr20) in
  let expr22 := (expr19 + expr21) in
  let expr23 := (expr22 * expr22) in
  let expr24 := (sqrt (expr15 / rho_R)) in
  let expr25 := (sqrt ((1 / 2 : R) * (expr19 + expr21 + (sqrt (expr23 - (4 * expr24 * expr24 * expr20 * expr20)))))) in
  let expr26 := (momy_L / rho_L) in
  let expr27 := (sqrt (expr3 / rho_L)) in
  let expr28 := (sqrt ((1 / 2 : R) * (expr6 + expr9 + (sqrt (expr11 - (4 * expr27 * expr27 * expr8 * expr8)))))) in
  let expr29 := (momy_R / rho_R) in
  let expr30 := (sqrt (expr16 / rho_R)) in
  let expr31 := (sqrt ((1 / 2 : R) * (expr19 + expr21 + (sqrt (expr23 - (4 * expr30 * expr30 * expr20 * expr20)))))) in
  {|
    SpeedFamily.speed1 := (Rmin (expr1 - expr13) (expr14 - expr25));
    SpeedFamily.speed2 := (Rmax (expr1 + expr13) (expr14 + expr25));
  |}.

Definition ySpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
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
  let expr4 := (expr2 + expr3 + (Bz_L * Bz_L)) in
  let expr5 := ((sqrt expr4) / (sqrt rho_L)) in
  let expr6 := (expr5 * expr5) in
  let expr7 := (gas_gamma - 1) in
  let expr8 := (sqrt ((gas_gamma * (expr7 * (energy_L - (((1 / 2 : R) * (((momx_L * momx_L) / rho_L) + ((momy_L *
    momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : R) * expr4))))) / rho_L)) in
  let expr9 := (expr8 * expr8) in
  let expr10 := (expr6 + expr9) in
  let expr11 := (expr10 * expr10) in
  let expr12 := (sqrt (expr2 / rho_L)) in
  let expr13 := (sqrt ((1 / 2 : R) * (expr6 + expr9 + (sqrt (expr11 - (4 * expr12 * expr12 * expr8 * expr8)))))) in
  let expr14 := (momx_R / rho_R) in
  let expr15 := (Bx_R * Bx_R) in
  let expr16 := (By_R * By_R) in
  let expr17 := (expr15 + expr16 + (Bz_R * Bz_R)) in
  let expr18 := ((sqrt expr17) / (sqrt rho_R)) in
  let expr19 := (expr18 * expr18) in
  let expr20 := (sqrt ((gas_gamma * (expr7 * (energy_R - (((1 / 2 : R) * (((momx_R * momx_R) / rho_R) + ((momy_R *
    momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : R) * expr17))))) / rho_R)) in
  let expr21 := (expr20 * expr20) in
  let expr22 := (expr19 + expr21) in
  let expr23 := (expr22 * expr22) in
  let expr24 := (sqrt (expr15 / rho_R)) in
  let expr25 := (sqrt ((1 / 2 : R) * (expr19 + expr21 + (sqrt (expr23 - (4 * expr24 * expr24 * expr20 * expr20)))))) in
  let expr26 := (momy_L / rho_L) in
  let expr27 := (sqrt (expr3 / rho_L)) in
  let expr28 := (sqrt ((1 / 2 : R) * (expr6 + expr9 + (sqrt (expr11 - (4 * expr27 * expr27 * expr8 * expr8)))))) in
  let expr29 := (momy_R / rho_R) in
  let expr30 := (sqrt (expr16 / rho_R)) in
  let expr31 := (sqrt ((1 / 2 : R) * (expr19 + expr21 + (sqrt (expr23 - (4 * expr30 * expr30 * expr20 * expr20)))))) in
  {|
    SpeedFamily.speed1 := (Rmin (expr26 - expr28) (expr29 - expr31));
    SpeedFamily.speed2 := (Rmax (expr26 + expr28) (expr29 + expr31));
  |}.

Definition speeds (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds2D.t :=
  {|
    Speeds2D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
    Speeds2D.ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P;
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

Module Fluctuations2D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
  yFluctuation : Fluctuation.t;
    }.
End Fluctuations2D.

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

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations2D.t :=
  {|
    Fluctuations2D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
    Fluctuations2D.yFluctuation := yLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations2D.t :=
  {|
    Fluctuations2D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
    Fluctuations2D.yFluctuation := yRightFluctuationExprs CL CR UL UR P;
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

Module FluxJumps2D.
    Record t := mk {
          xFluxJump : FluxJump.t;
  yFluxJump : FluxJump.t;
    }.
End FluxJumps2D.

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

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps2D.t :=
  {|
    FluxJumps2D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
    FluxJumps2D.yFluxJump := yFluxJumpExprs CL CR UL UR P;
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

Module FluctuationSums2D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
  yFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums2D.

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

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums2D.t :=
  {|
    FluctuationSums2D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
    FluctuationSums2D.yFluctuationSum := yFluctuationSumExprs CL CR UL UR P;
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
      let expr4 := (expr2 + expr3 + (Bz_L * Bz_L)) in
      let expr5 := ((sqrt expr4) / (sqrt rho_L)) in
      let expr6 := (expr5 * expr5) in
      let expr7 := (gas_gamma - 1) in
      let expr8 := (sqrt ((gas_gamma * (expr7 * (energy_L - (((1 / 2 : R) * (((momx_L * momx_L) / rho_L) + ((momy_L *
        momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : R) * expr4))))) / rho_L)) in
      let expr9 := (expr8 * expr8) in
      let expr10 := (expr6 + expr9) in
      let expr11 := (expr10 * expr10) in
      let expr12 := (sqrt (expr2 / rho_L)) in
      let expr13 := (sqrt ((1 / 2 : R) * (expr6 + expr9 + (sqrt (expr11 - (4 * expr12 * expr12 * expr8 * expr8)))))) in
      let expr14 := (momx_R / rho_R) in
      let expr15 := (Bx_R * Bx_R) in
      let expr16 := (By_R * By_R) in
      let expr17 := (expr15 + expr16 + (Bz_R * Bz_R)) in
      let expr18 := ((sqrt expr17) / (sqrt rho_R)) in
      let expr19 := (expr18 * expr18) in
      let expr20 := (sqrt ((gas_gamma * (expr7 * (energy_R - (((1 / 2 : R) * (((momx_R * momx_R) / rho_R) + ((momy_R *
        momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : R) * expr17))))) / rho_R)) in
      let expr21 := (expr20 * expr20) in
      let expr22 := (expr19 + expr21) in
      let expr23 := (expr22 * expr22) in
      let expr24 := (sqrt (expr15 / rho_R)) in
      let expr25 := (sqrt ((1 / 2 : R) * (expr19 + expr21 + (sqrt (expr23 - (4 * expr24 * expr24 * expr20 * expr20))))))
        in
      let expr26 := (momy_L / rho_L) in
      let expr27 := (sqrt (expr3 / rho_L)) in
      let expr28 := (sqrt ((1 / 2 : R) * (expr6 + expr9 + (sqrt (expr11 - (4 * expr27 * expr27 * expr8 * expr8)))))) in
      let expr29 := (momy_R / rho_R) in
      let expr30 := (sqrt (expr16 / rho_R)) in
      let expr31 := (sqrt ((1 / 2 : R) * (expr19 + expr21 + (sqrt (expr23 - (4 * expr30 * expr30 * expr20 * expr20))))))
        in
      ((Rmax (expr1 + expr13) (expr14 + expr25)) - (Rmin (expr1 - expr13) (expr14 - expr25)) <> 0))) :    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_rho) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_rho)) /\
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
      let expr4 := (expr2 + expr3 + (Bz_L * Bz_L)) in
      let expr5 := ((sqrt expr4) / (sqrt rho_L)) in
      let expr6 := (expr5 * expr5) in
      let expr7 := (gas_gamma - 1) in
      let expr8 := (sqrt ((gas_gamma * (expr7 * (energy_L - (((1 / 2 : R) * (((momx_L * momx_L) / rho_L) + ((momy_L *
        momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + ((1 / 2 : R) * expr4))))) / rho_L)) in
      let expr9 := (expr8 * expr8) in
      let expr10 := (expr6 + expr9) in
      let expr11 := (expr10 * expr10) in
      let expr12 := (sqrt (expr2 / rho_L)) in
      let expr13 := (sqrt ((1 / 2 : R) * (expr6 + expr9 + (sqrt (expr11 - (4 * expr12 * expr12 * expr8 * expr8)))))) in
      let expr14 := (momx_R / rho_R) in
      let expr15 := (Bx_R * Bx_R) in
      let expr16 := (By_R * By_R) in
      let expr17 := (expr15 + expr16 + (Bz_R * Bz_R)) in
      let expr18 := ((sqrt expr17) / (sqrt rho_R)) in
      let expr19 := (expr18 * expr18) in
      let expr20 := (sqrt ((gas_gamma * (expr7 * (energy_R - (((1 / 2 : R) * (((momx_R * momx_R) / rho_R) + ((momy_R *
        momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + ((1 / 2 : R) * expr17))))) / rho_R)) in
      let expr21 := (expr20 * expr20) in
      let expr22 := (expr19 + expr21) in
      let expr23 := (expr22 * expr22) in
      let expr24 := (sqrt (expr15 / rho_R)) in
      let expr25 := (sqrt ((1 / 2 : R) * (expr19 + expr21 + (sqrt (expr23 - (4 * expr24 * expr24 * expr20 * expr20))))))
        in
      let expr26 := (momy_L / rho_L) in
      let expr27 := (sqrt (expr3 / rho_L)) in
      let expr28 := (sqrt ((1 / 2 : R) * (expr6 + expr9 + (sqrt (expr11 - (4 * expr27 * expr27 * expr8 * expr8)))))) in
      let expr29 := (momy_R / rho_R) in
      let expr30 := (sqrt (expr16 / rho_R)) in
      let expr31 := (sqrt ((1 / 2 : R) * (expr19 + expr21 + (sqrt (expr23 - (4 * expr30 * expr30 * expr20 * expr20))))))
        in
      ((Rmax (expr26 + expr28) (expr29 + expr31)) - (Rmin (expr26 - expr28) (expr29 - expr31)) <> 0))) :    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_rho) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_rho)) /\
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

End hyperbolic_ideal_mhd_2d_hll.

Module hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d.

Import hyperbolic_ideal_mhd_2d.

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
  dg_state_rho_3 : R;
  dg_state_momx_0 : R;
  dg_state_momx_1 : R;
  dg_state_momx_2 : R;
  dg_state_momx_3 : R;
  dg_state_momy_0 : R;
  dg_state_momy_1 : R;
  dg_state_momy_2 : R;
  dg_state_momy_3 : R;
  dg_state_momz_0 : R;
  dg_state_momz_1 : R;
  dg_state_momz_2 : R;
  dg_state_momz_3 : R;
  dg_state_Bx_0 : R;
  dg_state_Bx_1 : R;
  dg_state_Bx_2 : R;
  dg_state_Bx_3 : R;
  dg_state_By_0 : R;
  dg_state_By_1 : R;
  dg_state_By_2 : R;
  dg_state_By_3 : R;
  dg_state_Bz_0 : R;
  dg_state_Bz_1 : R;
  dg_state_Bz_2 : R;
  dg_state_Bz_3 : R;
  dg_state_energy_0 : R;
  dg_state_energy_1 : R;
  dg_state_energy_2 : R;
  dg_state_energy_3 : R;
  dg_state_psi_0 : R;
  dg_state_psi_1 : R;
  dg_state_psi_2 : R;
  dg_state_psi_3 : R;
    }.
End ModalState.

Module ModalBasis.
    Record t := mk {
          dg_basis_0 : R;
  dg_basis_1 : R;
    }.
End ModalBasis.

Module ModalBasis2D.
    Record t := mk {
          xModalBasis : ModalBasis.t;
  yModalBasis : ModalBasis.t;
    }.
End ModalBasis2D.

Definition xModalBasisExprs (xi : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := xi
  |}.

Definition yModalBasisExprs (eta : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := eta
  |}.

Definition modalBasis (xi : R) (eta : R) : ModalBasis2D.t :=
  {|
    ModalBasis2D.xModalBasis := xModalBasisExprs xi;
    ModalBasis2D.yModalBasis := yModalBasisExprs eta;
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

Module ModalReconstruction2D.
    Record t := mk {
          xModalReconstruction : ModalReconstruction.t;
  yModalReconstruction : ModalReconstruction.t;
    }.
End ModalReconstruction2D.

Definition xLeftModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let rho_3 := U_DG.(ModalState.dg_state_rho_3) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momx_3 := U_DG.(ModalState.dg_state_momx_3) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momy_3 := U_DG.(ModalState.dg_state_momy_3) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let momz_3 := U_DG.(ModalState.dg_state_momz_3) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let energy_3 := U_DG.(ModalState.dg_state_energy_3) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    ModalReconstruction.dg_reconstruction_rho := ((rho_0 - rho_1) + (eta * (rho_2 - rho_3)));
    ModalReconstruction.dg_reconstruction_momx := ((momx_0 - momx_1) + (eta * (momx_2 - momx_3)));
    ModalReconstruction.dg_reconstruction_momy := ((momy_0 - momy_1) + (eta * (momy_2 - momy_3)));
    ModalReconstruction.dg_reconstruction_momz := ((momz_0 - momz_1) + (eta * (momz_2 - momz_3)));
    ModalReconstruction.dg_reconstruction_Bx := ((Bx_0 - Bx_1) + (eta * (Bx_2 - Bx_3)));
    ModalReconstruction.dg_reconstruction_By := ((By_0 - By_1) + (eta * (By_2 - By_3)));
    ModalReconstruction.dg_reconstruction_Bz := ((Bz_0 - Bz_1) + (eta * (Bz_2 - Bz_3)));
    ModalReconstruction.dg_reconstruction_energy := ((energy_0 - energy_1) + (eta * (energy_2 - energy_3)));
    ModalReconstruction.dg_reconstruction_psi := ((psi_0 - psi_1) + (eta * (psi_2 - psi_3)))
  |}.

Definition yLeftModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let rho_3 := U_DG.(ModalState.dg_state_rho_3) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momx_3 := U_DG.(ModalState.dg_state_momx_3) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momy_3 := U_DG.(ModalState.dg_state_momy_3) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let momz_3 := U_DG.(ModalState.dg_state_momz_3) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let energy_3 := U_DG.(ModalState.dg_state_energy_3) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    ModalReconstruction.dg_reconstruction_rho := ((rho_0 - rho_2) + (xi * (rho_1 - rho_3)));
    ModalReconstruction.dg_reconstruction_momx := ((momx_0 - momx_2) + (xi * (momx_1 - momx_3)));
    ModalReconstruction.dg_reconstruction_momy := ((momy_0 - momy_2) + (xi * (momy_1 - momy_3)));
    ModalReconstruction.dg_reconstruction_momz := ((momz_0 - momz_2) + (xi * (momz_1 - momz_3)));
    ModalReconstruction.dg_reconstruction_Bx := ((Bx_0 - Bx_2) + (xi * (Bx_1 - Bx_3)));
    ModalReconstruction.dg_reconstruction_By := ((By_0 - By_2) + (xi * (By_1 - By_3)));
    ModalReconstruction.dg_reconstruction_Bz := ((Bz_0 - Bz_2) + (xi * (Bz_1 - Bz_3)));
    ModalReconstruction.dg_reconstruction_energy := ((energy_0 - energy_2) + (xi * (energy_1 - energy_3)));
    ModalReconstruction.dg_reconstruction_psi := ((psi_0 - psi_2) + (xi * (psi_1 - psi_3)))
  |}.

Definition xRightModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let rho_3 := U_DG.(ModalState.dg_state_rho_3) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momx_3 := U_DG.(ModalState.dg_state_momx_3) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momy_3 := U_DG.(ModalState.dg_state_momy_3) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let momz_3 := U_DG.(ModalState.dg_state_momz_3) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let energy_3 := U_DG.(ModalState.dg_state_energy_3) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    ModalReconstruction.dg_reconstruction_rho := ((rho_0 + rho_1) + (eta * (rho_2 + rho_3)));
    ModalReconstruction.dg_reconstruction_momx := ((momx_0 + momx_1) + (eta * (momx_2 + momx_3)));
    ModalReconstruction.dg_reconstruction_momy := ((momy_0 + momy_1) + (eta * (momy_2 + momy_3)));
    ModalReconstruction.dg_reconstruction_momz := ((momz_0 + momz_1) + (eta * (momz_2 + momz_3)));
    ModalReconstruction.dg_reconstruction_Bx := ((Bx_0 + Bx_1) + (eta * (Bx_2 + Bx_3)));
    ModalReconstruction.dg_reconstruction_By := ((By_0 + By_1) + (eta * (By_2 + By_3)));
    ModalReconstruction.dg_reconstruction_Bz := ((Bz_0 + Bz_1) + (eta * (Bz_2 + Bz_3)));
    ModalReconstruction.dg_reconstruction_energy := ((energy_0 + energy_1) + (eta * (energy_2 + energy_3)));
    ModalReconstruction.dg_reconstruction_psi := ((psi_0 + psi_1) + (eta * (psi_2 + psi_3)))
  |}.

Definition yRightModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let rho_3 := U_DG.(ModalState.dg_state_rho_3) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momx_3 := U_DG.(ModalState.dg_state_momx_3) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momy_3 := U_DG.(ModalState.dg_state_momy_3) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let momz_3 := U_DG.(ModalState.dg_state_momz_3) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let energy_3 := U_DG.(ModalState.dg_state_energy_3) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    ModalReconstruction.dg_reconstruction_rho := ((rho_0 + rho_2) + (xi * (rho_1 + rho_3)));
    ModalReconstruction.dg_reconstruction_momx := ((momx_0 + momx_2) + (xi * (momx_1 + momx_3)));
    ModalReconstruction.dg_reconstruction_momy := ((momy_0 + momy_2) + (xi * (momy_1 + momy_3)));
    ModalReconstruction.dg_reconstruction_momz := ((momz_0 + momz_2) + (xi * (momz_1 + momz_3)));
    ModalReconstruction.dg_reconstruction_Bx := ((Bx_0 + Bx_2) + (xi * (Bx_1 + Bx_3)));
    ModalReconstruction.dg_reconstruction_By := ((By_0 + By_2) + (xi * (By_1 + By_3)));
    ModalReconstruction.dg_reconstruction_Bz := ((Bz_0 + Bz_2) + (xi * (Bz_1 + Bz_3)));
    ModalReconstruction.dg_reconstruction_energy := ((energy_0 + energy_2) + (xi * (energy_1 + energy_3)));
    ModalReconstruction.dg_reconstruction_psi := ((psi_0 + psi_2) + (xi * (psi_1 + psi_3)))
  |}.

Definition leftModalReconstruction (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction2D.t :=
  {|
    ModalReconstruction2D.xModalReconstruction := xLeftModalReconstructionExprs xi eta C P U_DG;
    ModalReconstruction2D.yModalReconstruction := yLeftModalReconstructionExprs xi eta C P U_DG
  |}.

Definition rightModalReconstruction (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction2D.t :=
  {|
    ModalReconstruction2D.xModalReconstruction := xRightModalReconstructionExprs xi eta C P U_DG;
    ModalReconstruction2D.yModalReconstruction := yRightModalReconstructionExprs xi eta C P U_DG
  |}.

Theorem xLeftModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_rho_3 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_rho)) = U.(State.rho) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momx)) = U.(State.momx) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momy)) = U.(State.momy) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momz)) = U.(State.momz) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_energy)) = U.(State.energy) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi).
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

Theorem yLeftModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_rho_3 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
      |} in
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_rho)) = U.(State.rho) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momx)) = U.(State.momx) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momy)) = U.(State.momy) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momz)) = U.(State.momz) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_energy)) = U.(State.energy) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi).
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

Theorem xRightModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_rho_3 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
      |} in
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_rho)) = U.(State.rho) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momx)) = U.(State.momx) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momy)) = U.(State.momy) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momz)) = U.(State.momz) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_energy)) = U.(State.energy) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi).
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

Theorem yRightModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_rho_3 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
      |} in
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_rho)) = U.(State.rho) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momx)) = U.(State.momx) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momy)) = U.(State.momy) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momz)) = U.(State.momz) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_energy)) = U.(State.energy) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi).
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

Theorem xLeftModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := D;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_rho_3 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := D;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := D;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := D;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := D;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := D;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := D;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := D;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := D;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_rho)) = U.(State.rho) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momx)) = U.(State.momx) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momy)) = U.(State.momy) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momz)) = U.(State.momz) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_energy)) = U.(State.energy) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) - D.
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

Theorem yLeftModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := D;
        ModalState.dg_state_rho_3 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := D;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := D;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := D;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := D;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := D;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := D;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := D;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := D;
        ModalState.dg_state_psi_3 := 0;
      |} in
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_rho)) = U.(State.rho) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momx)) = U.(State.momx) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momy)) = U.(State.momy) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momz)) = U.(State.momz) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_energy)) = U.(State.energy) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) - D.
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

Theorem xRightModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := D;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_rho_3 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := D;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := D;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := D;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := D;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := D;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := D;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := D;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := D;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
      |} in
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_rho)) = U.(State.rho) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momx)) = U.(State.momx) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momy)) = U.(State.momy) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momz)) = U.(State.momz) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_energy)) = U.(State.energy) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) + D.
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

Theorem yRightModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := D;
        ModalState.dg_state_rho_3 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := D;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := D;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := D;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := D;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := D;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := D;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := D;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := D;
        ModalState.dg_state_psi_3 := 0;
      |} in
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_rho)) = U.(State.rho) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momx)) = U.(State.momx) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momy)) = U.(State.momy) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_momz)) = U.(State.momz) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_energy)) = U.(State.energy) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) + D.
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
  dg_volume_integral_rho_3 : R;
  dg_volume_integral_momx_0 : R;
  dg_volume_integral_momx_1 : R;
  dg_volume_integral_momx_2 : R;
  dg_volume_integral_momx_3 : R;
  dg_volume_integral_momy_0 : R;
  dg_volume_integral_momy_1 : R;
  dg_volume_integral_momy_2 : R;
  dg_volume_integral_momy_3 : R;
  dg_volume_integral_momz_0 : R;
  dg_volume_integral_momz_1 : R;
  dg_volume_integral_momz_2 : R;
  dg_volume_integral_momz_3 : R;
  dg_volume_integral_Bx_0 : R;
  dg_volume_integral_Bx_1 : R;
  dg_volume_integral_Bx_2 : R;
  dg_volume_integral_Bx_3 : R;
  dg_volume_integral_By_0 : R;
  dg_volume_integral_By_1 : R;
  dg_volume_integral_By_2 : R;
  dg_volume_integral_By_3 : R;
  dg_volume_integral_Bz_0 : R;
  dg_volume_integral_Bz_1 : R;
  dg_volume_integral_Bz_2 : R;
  dg_volume_integral_Bz_3 : R;
  dg_volume_integral_energy_0 : R;
  dg_volume_integral_energy_1 : R;
  dg_volume_integral_energy_2 : R;
  dg_volume_integral_energy_3 : R;
  dg_volume_integral_psi_0 : R;
  dg_volume_integral_psi_1 : R;
  dg_volume_integral_psi_2 : R;
  dg_volume_integral_psi_3 : R;
    }.
End VolumeIntegral.

Module VolumeIntegral2D.
    Record t := mk {
          xVolumeIntegral : VolumeIntegral.t;
  yVolumeIntegral : VolumeIntegral.t;
    }.
End VolumeIntegral2D.

Definition xVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let rho_3 := U_DG.(ModalState.dg_state_rho_3) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momx_3 := U_DG.(ModalState.dg_state_momx_3) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momy_3 := U_DG.(ModalState.dg_state_momy_3) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let momz_3 := U_DG.(ModalState.dg_state_momz_3) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let energy_3 := U_DG.(ModalState.dg_state_energy_3) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let expr1 := (1 / (sqrt 3)) in
  let expr2 := (expr1 * momx_1) in
  let expr3 := (momx_0 - expr2) in
  let expr4 := (expr1 * momx_2) in
  let expr5 := (1 / 3) in
  let expr6 := (expr5 * momx_3) in
  let expr7 := ((expr3 - expr4) + expr6) in
  let expr8 := (((momx_0 - expr4) + expr2) - expr6) in
  let expr9 := (expr7 + expr8) in
  let expr10 := ((expr3 + expr4) - expr6) in
  let expr11 := (((momx_0 + expr2) + expr4) + expr6) in
  let expr12 := (expr1 * rho_1) in
  let expr13 := (rho_0 - expr12) in
  let expr14 := (expr1 * rho_2) in
  let expr15 := (expr5 * rho_3) in
  let expr16 := ((expr13 - expr14) + expr15) in
  let expr17 := ((expr7 * expr7) / expr16) in
  let expr18 := (gas_gamma - 1) in
  let expr19 := (expr1 * energy_1) in
  let expr20 := (energy_0 - expr19) in
  let expr21 := (expr1 * energy_2) in
  let expr22 := (expr5 * energy_3) in
  let expr23 := ((expr20 - expr21) + expr22) in
  let expr24 := (expr1 * momy_1) in
  let expr25 := (momy_0 - expr24) in
  let expr26 := (expr1 * momy_2) in
  let expr27 := (expr5 * momy_3) in
  let expr28 := ((expr25 - expr26) + expr27) in
  let expr29 := ((expr28 * expr28) / expr16) in
  let expr30 := (expr1 * momz_1) in
  let expr31 := (momz_0 - expr30) in
  let expr32 := (expr1 * momz_2) in
  let expr33 := (expr5 * momz_3) in
  let expr34 := ((expr31 - expr32) + expr33) in
  let expr35 := (expr1 * Bx_1) in
  let expr36 := (Bx_0 - expr35) in
  let expr37 := (expr1 * Bx_2) in
  let expr38 := (expr5 * Bx_3) in
  let expr39 := ((expr36 - expr37) + expr38) in
  let expr40 := (expr39 * expr39) in
  let expr41 := (expr1 * By_1) in
  let expr42 := (By_0 - expr41) in
  let expr43 := (expr1 * By_2) in
  let expr44 := (expr5 * By_3) in
  let expr45 := ((expr42 - expr43) + expr44) in
  let expr46 := (expr45 * expr45) in
  let expr47 := (expr1 * Bz_1) in
  let expr48 := (Bz_0 - expr47) in
  let expr49 := (expr1 * Bz_2) in
  let expr50 := (expr5 * Bz_3) in
  let expr51 := ((expr48 - expr49) + expr50) in
  let expr52 := ((1 / 2 : R) * (expr40 + expr46 + (expr51 * expr51))) in
  let expr53 := ((expr18 * (expr23 - (((1 / 2 : R) * (expr17 + expr29 + ((expr34 * expr34) / expr16))) + expr52))) +
    expr52) in
  let expr54 := (((rho_0 - expr14) + expr12) - expr15) in
  let expr55 := ((expr8 * expr8) / expr54) in
  let expr56 := (((energy_0 - expr21) + expr19) - expr22) in
  let expr57 := (((momy_0 - expr26) + expr24) - expr27) in
  let expr58 := ((expr57 * expr57) / expr54) in
  let expr59 := (((momz_0 - expr32) + expr30) - expr33) in
  let expr60 := (((Bx_0 - expr37) + expr35) - expr38) in
  let expr61 := (expr60 * expr60) in
  let expr62 := (((By_0 - expr43) + expr41) - expr44) in
  let expr63 := (expr62 * expr62) in
  let expr64 := (((Bz_0 - expr49) + expr47) - expr50) in
  let expr65 := ((1 / 2 : R) * (expr61 + expr63 + (expr64 * expr64))) in
  let expr66 := ((expr18 * (expr56 - (((1 / 2 : R) * (expr55 + expr58 + ((expr59 * expr59) / expr54))) + expr65))) +
    expr65) in
  let expr67 := (((expr17 + expr53) - expr40) + ((expr55 + expr66) - expr61)) in
  let expr68 := ((expr13 + expr14) - expr15) in
  let expr69 := ((expr10 * expr10) / expr68) in
  let expr70 := ((expr20 + expr21) - expr22) in
  let expr71 := ((expr25 + expr26) - expr27) in
  let expr72 := ((expr71 * expr71) / expr68) in
  let expr73 := ((expr31 + expr32) - expr33) in
  let expr74 := ((expr36 + expr37) - expr38) in
  let expr75 := (expr74 * expr74) in
  let expr76 := ((expr42 + expr43) - expr44) in
  let expr77 := (expr76 * expr76) in
  let expr78 := ((expr48 + expr49) - expr50) in
  let expr79 := ((1 / 2 : R) * (expr75 + expr77 + (expr78 * expr78))) in
  let expr80 := ((expr18 * (expr70 - (((1 / 2 : R) * (expr69 + expr72 + ((expr73 * expr73) / expr68))) + expr79))) +
    expr79) in
  let expr81 := ((expr69 + expr80) - expr75) in
  let expr82 := (((rho_0 + expr12) + expr14) + expr15) in
  let expr83 := ((expr11 * expr11) / expr82) in
  let expr84 := (((energy_0 + expr19) + expr21) + expr22) in
  let expr85 := (((momy_0 + expr24) + expr26) + expr27) in
  let expr86 := ((expr85 * expr85) / expr82) in
  let expr87 := (((momz_0 + expr30) + expr32) + expr33) in
  let expr88 := (((Bx_0 + expr35) + expr37) + expr38) in
  let expr89 := (expr88 * expr88) in
  let expr90 := (((By_0 + expr41) + expr43) + expr44) in
  let expr91 := (expr90 * expr90) in
  let expr92 := (((Bz_0 + expr47) + expr49) + expr50) in
  let expr93 := ((1 / 2 : R) * (expr89 + expr91 + (expr92 * expr92))) in
  let expr94 := ((expr18 * (expr84 - (((1 / 2 : R) * (expr83 + expr86 + ((expr87 * expr87) / expr82))) + expr93))) +
    expr93) in
  let expr95 := ((expr83 + expr94) - expr89) in
  let expr96 := ((((expr7 * expr28) / expr16) - (expr39 * expr45)) + (((expr8 * expr57) / expr54) - (expr60 * expr62)))
    in
  let expr97 := (((expr10 * expr71) / expr68) - (expr74 * expr76)) in
  let expr98 := (((expr11 * expr85) / expr82) - (expr88 * expr90)) in
  let expr99 := ((((expr7 * expr34) / expr16) - (expr39 * expr51)) + (((expr8 * expr59) / expr54) - (expr60 * expr64)))
    in
  let expr100 := (((expr10 * expr73) / expr68) - (expr74 * expr78)) in
  let expr101 := (((expr11 * expr87) / expr82) - (expr88 * expr92)) in
  let expr102 := (expr1 * psi_1) in
  let expr103 := (psi_0 - expr102) in
  let expr104 := (expr1 * psi_2) in
  let expr105 := (expr5 * psi_3) in
  let expr106 := ((expr103 - expr104) + expr105) in
  let expr107 := (((psi_0 - expr104) + expr102) - expr105) in
  let expr108 := (expr106 + expr107) in
  let expr109 := ((expr103 + expr104) - expr105) in
  let expr110 := (((psi_0 + expr102) + expr104) + expr105) in
  let expr111 := ((expr108 + expr109) + expr110) in
  let expr112 := (expr7 / expr16) in
  let expr113 := (expr45 * expr112) in
  let expr114 := (expr28 / expr16) in
  let expr115 := (expr39 * expr114) in
  let expr116 := (expr8 / expr54) in
  let expr117 := (expr62 * expr116) in
  let expr118 := (expr57 / expr54) in
  let expr119 := (expr60 * expr118) in
  let expr120 := ((expr113 - expr115) + (expr117 - expr119)) in
  let expr121 := (expr10 / expr68) in
  let expr122 := (expr76 * expr121) in
  let expr123 := (expr71 / expr68) in
  let expr124 := (expr74 * expr123) in
  let expr125 := (expr122 - expr124) in
  let expr126 := (expr11 / expr82) in
  let expr127 := (expr90 * expr126) in
  let expr128 := (expr85 / expr82) in
  let expr129 := (expr88 * expr128) in
  let expr130 := (expr127 - expr129) in
  let expr131 := (expr34 / expr16) in
  let expr132 := (expr59 / expr54) in
  let expr133 := (((expr51 * expr112) - (expr39 * expr131)) + ((expr64 * expr116) - (expr60 * expr132))) in
  let expr134 := (expr73 / expr68) in
  let expr135 := ((expr78 * expr121) - (expr74 * expr134)) in
  let expr136 := (expr87 / expr82) in
  let expr137 := ((expr92 * expr126) - (expr88 * expr136)) in
  let expr138 := (expr23 + expr53) in
  let expr139 := ((expr39 * expr112) + (expr45 * expr114) + (expr51 * expr131)) in
  let expr140 := (expr56 + expr66) in
  let expr141 := ((expr60 * expr116) + (expr62 * expr118) + (expr64 * expr132)) in
  let expr142 := (((expr138 * expr112) - (expr39 * expr139)) + ((expr140 * expr116) - (expr60 * expr141))) in
  let expr143 := (expr70 + expr80) in
  let expr144 := ((expr74 * expr121) + (expr76 * expr123) + (expr78 * expr134)) in
  let expr145 := ((expr143 * expr121) - (expr74 * expr144)) in
  let expr146 := (expr84 + expr94) in
  let expr147 := ((expr88 * expr126) + (expr90 * expr128) + (expr92 * expr136)) in
  let expr148 := ((expr146 * expr126) - (expr88 * expr147)) in
  let expr149 := (ch * ch) in
  let expr150 := ((expr149 * expr39) + (expr149 * expr60)) in
  let expr151 := (expr149 * expr74) in
  let expr152 := (expr149 * expr88) in
  let expr153 := (((expr28 * expr7) / expr16) - (expr45 * expr39)) in
  let expr154 := (((expr57 * expr8) / expr54) - (expr62 * expr60)) in
  let expr155 := (((expr71 * expr10) / expr68) - (expr76 * expr74)) in
  let expr156 := (((expr85 * expr11) / expr82) - (expr90 * expr88)) in
  let expr157 := ((expr29 + expr53) - expr46) in
  let expr158 := ((expr58 + expr66) - expr63) in
  let expr159 := ((expr72 + expr80) - expr77) in
  let expr160 := ((expr86 + expr94) - expr91) in
  let expr161 := (((expr28 * expr34) / expr16) - (expr45 * expr51)) in
  let expr162 := (((expr57 * expr59) / expr54) - (expr62 * expr64)) in
  let expr163 := (((expr71 * expr73) / expr68) - (expr76 * expr78)) in
  let expr164 := (((expr85 * expr87) / expr82) - (expr90 * expr92)) in
  let expr165 := (expr115 - expr113) in
  let expr166 := (expr119 - expr117) in
  let expr167 := (expr124 - expr122) in
  let expr168 := (expr129 - expr127) in
  let expr169 := ((expr51 * expr114) - (expr45 * expr131)) in
  let expr170 := ((expr64 * expr118) - (expr62 * expr132)) in
  let expr171 := ((expr78 * expr123) - (expr76 * expr134)) in
  let expr172 := ((expr92 * expr128) - (expr90 * expr136)) in
  let expr173 := ((expr138 * expr114) - (expr45 * expr139)) in
  let expr174 := ((expr140 * expr118) - (expr62 * expr141)) in
  let expr175 := ((expr143 * expr123) - (expr76 * expr144)) in
  let expr176 := ((expr146 * expr128) - (expr90 * expr147)) in
  let expr177 := (expr149 * expr45) in
  let expr178 := (expr149 * expr62) in
  let expr179 := (expr149 * expr76) in
  let expr180 := (expr149 * expr90) in
  {|
    VolumeIntegral.dg_volume_integral_rho_0 := 0;
    VolumeIntegral.dg_volume_integral_rho_1 := ((expr9 + expr10) + expr11);
    VolumeIntegral.dg_volume_integral_rho_2 := 0;
    VolumeIntegral.dg_volume_integral_rho_3 := (expr1 * ((expr10 + expr11) - expr9));
    VolumeIntegral.dg_volume_integral_momx_0 := 0;
    VolumeIntegral.dg_volume_integral_momx_1 := ((expr67 + expr81) + expr95);
    VolumeIntegral.dg_volume_integral_momx_2 := 0;
    VolumeIntegral.dg_volume_integral_momx_3 := (expr1 * ((expr81 + expr95) - expr67));
    VolumeIntegral.dg_volume_integral_momy_0 := 0;
    VolumeIntegral.dg_volume_integral_momy_1 := ((expr96 + expr97) + expr98);
    VolumeIntegral.dg_volume_integral_momy_2 := 0;
    VolumeIntegral.dg_volume_integral_momy_3 := (expr1 * ((expr97 + expr98) - expr96));
    VolumeIntegral.dg_volume_integral_momz_0 := 0;
    VolumeIntegral.dg_volume_integral_momz_1 := ((expr99 + expr100) + expr101);
    VolumeIntegral.dg_volume_integral_momz_2 := 0;
    VolumeIntegral.dg_volume_integral_momz_3 := (expr1 * ((expr100 + expr101) - expr99));
    VolumeIntegral.dg_volume_integral_Bx_0 := 0;
    VolumeIntegral.dg_volume_integral_Bx_1 := expr111;
    VolumeIntegral.dg_volume_integral_Bx_2 := 0;
    VolumeIntegral.dg_volume_integral_Bx_3 := (expr1 * ((expr109 + expr110) - expr108));
    VolumeIntegral.dg_volume_integral_By_0 := 0;
    VolumeIntegral.dg_volume_integral_By_1 := ((expr120 + expr125) + expr130);
    VolumeIntegral.dg_volume_integral_By_2 := 0;
    VolumeIntegral.dg_volume_integral_By_3 := (expr1 * ((expr125 + expr130) - expr120));
    VolumeIntegral.dg_volume_integral_Bz_0 := 0;
    VolumeIntegral.dg_volume_integral_Bz_1 := ((expr133 + expr135) + expr137);
    VolumeIntegral.dg_volume_integral_Bz_2 := 0;
    VolumeIntegral.dg_volume_integral_Bz_3 := (expr1 * ((expr135 + expr137) - expr133));
    VolumeIntegral.dg_volume_integral_energy_0 := 0;
    VolumeIntegral.dg_volume_integral_energy_1 := ((expr142 + expr145) + expr148);
    VolumeIntegral.dg_volume_integral_energy_2 := 0;
    VolumeIntegral.dg_volume_integral_energy_3 := (expr1 * ((expr145 + expr148) - expr142));
    VolumeIntegral.dg_volume_integral_psi_0 := 0;
    VolumeIntegral.dg_volume_integral_psi_1 := ((expr150 + expr151) + expr152);
    VolumeIntegral.dg_volume_integral_psi_2 := 0;
    VolumeIntegral.dg_volume_integral_psi_3 := (expr1 * ((expr151 + expr152) - expr150));
  |}.

Definition yVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let rho_3 := U_DG.(ModalState.dg_state_rho_3) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momx_3 := U_DG.(ModalState.dg_state_momx_3) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momy_3 := U_DG.(ModalState.dg_state_momy_3) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let momz_3 := U_DG.(ModalState.dg_state_momz_3) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let energy_3 := U_DG.(ModalState.dg_state_energy_3) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let expr1 := (1 / (sqrt 3)) in
  let expr2 := (expr1 * momx_1) in
  let expr3 := (momx_0 - expr2) in
  let expr4 := (expr1 * momx_2) in
  let expr5 := (1 / 3) in
  let expr6 := (expr5 * momx_3) in
  let expr7 := ((expr3 - expr4) + expr6) in
  let expr8 := (((momx_0 - expr4) + expr2) - expr6) in
  let expr9 := (expr7 + expr8) in
  let expr10 := ((expr3 + expr4) - expr6) in
  let expr11 := (((momx_0 + expr2) + expr4) + expr6) in
  let expr12 := (expr1 * rho_1) in
  let expr13 := (rho_0 - expr12) in
  let expr14 := (expr1 * rho_2) in
  let expr15 := (expr5 * rho_3) in
  let expr16 := ((expr13 - expr14) + expr15) in
  let expr17 := ((expr7 * expr7) / expr16) in
  let expr18 := (gas_gamma - 1) in
  let expr19 := (expr1 * energy_1) in
  let expr20 := (energy_0 - expr19) in
  let expr21 := (expr1 * energy_2) in
  let expr22 := (expr5 * energy_3) in
  let expr23 := ((expr20 - expr21) + expr22) in
  let expr24 := (expr1 * momy_1) in
  let expr25 := (momy_0 - expr24) in
  let expr26 := (expr1 * momy_2) in
  let expr27 := (expr5 * momy_3) in
  let expr28 := ((expr25 - expr26) + expr27) in
  let expr29 := ((expr28 * expr28) / expr16) in
  let expr30 := (expr1 * momz_1) in
  let expr31 := (momz_0 - expr30) in
  let expr32 := (expr1 * momz_2) in
  let expr33 := (expr5 * momz_3) in
  let expr34 := ((expr31 - expr32) + expr33) in
  let expr35 := (expr1 * Bx_1) in
  let expr36 := (Bx_0 - expr35) in
  let expr37 := (expr1 * Bx_2) in
  let expr38 := (expr5 * Bx_3) in
  let expr39 := ((expr36 - expr37) + expr38) in
  let expr40 := (expr39 * expr39) in
  let expr41 := (expr1 * By_1) in
  let expr42 := (By_0 - expr41) in
  let expr43 := (expr1 * By_2) in
  let expr44 := (expr5 * By_3) in
  let expr45 := ((expr42 - expr43) + expr44) in
  let expr46 := (expr45 * expr45) in
  let expr47 := (expr1 * Bz_1) in
  let expr48 := (Bz_0 - expr47) in
  let expr49 := (expr1 * Bz_2) in
  let expr50 := (expr5 * Bz_3) in
  let expr51 := ((expr48 - expr49) + expr50) in
  let expr52 := ((1 / 2 : R) * (expr40 + expr46 + (expr51 * expr51))) in
  let expr53 := ((expr18 * (expr23 - (((1 / 2 : R) * (expr17 + expr29 + ((expr34 * expr34) / expr16))) + expr52))) +
    expr52) in
  let expr54 := (((rho_0 - expr14) + expr12) - expr15) in
  let expr55 := ((expr8 * expr8) / expr54) in
  let expr56 := (((energy_0 - expr21) + expr19) - expr22) in
  let expr57 := (((momy_0 - expr26) + expr24) - expr27) in
  let expr58 := ((expr57 * expr57) / expr54) in
  let expr59 := (((momz_0 - expr32) + expr30) - expr33) in
  let expr60 := (((Bx_0 - expr37) + expr35) - expr38) in
  let expr61 := (expr60 * expr60) in
  let expr62 := (((By_0 - expr43) + expr41) - expr44) in
  let expr63 := (expr62 * expr62) in
  let expr64 := (((Bz_0 - expr49) + expr47) - expr50) in
  let expr65 := ((1 / 2 : R) * (expr61 + expr63 + (expr64 * expr64))) in
  let expr66 := ((expr18 * (expr56 - (((1 / 2 : R) * (expr55 + expr58 + ((expr59 * expr59) / expr54))) + expr65))) +
    expr65) in
  let expr67 := (((expr17 + expr53) - expr40) + ((expr55 + expr66) - expr61)) in
  let expr68 := ((expr13 + expr14) - expr15) in
  let expr69 := ((expr10 * expr10) / expr68) in
  let expr70 := ((expr20 + expr21) - expr22) in
  let expr71 := ((expr25 + expr26) - expr27) in
  let expr72 := ((expr71 * expr71) / expr68) in
  let expr73 := ((expr31 + expr32) - expr33) in
  let expr74 := ((expr36 + expr37) - expr38) in
  let expr75 := (expr74 * expr74) in
  let expr76 := ((expr42 + expr43) - expr44) in
  let expr77 := (expr76 * expr76) in
  let expr78 := ((expr48 + expr49) - expr50) in
  let expr79 := ((1 / 2 : R) * (expr75 + expr77 + (expr78 * expr78))) in
  let expr80 := ((expr18 * (expr70 - (((1 / 2 : R) * (expr69 + expr72 + ((expr73 * expr73) / expr68))) + expr79))) +
    expr79) in
  let expr81 := ((expr69 + expr80) - expr75) in
  let expr82 := (((rho_0 + expr12) + expr14) + expr15) in
  let expr83 := ((expr11 * expr11) / expr82) in
  let expr84 := (((energy_0 + expr19) + expr21) + expr22) in
  let expr85 := (((momy_0 + expr24) + expr26) + expr27) in
  let expr86 := ((expr85 * expr85) / expr82) in
  let expr87 := (((momz_0 + expr30) + expr32) + expr33) in
  let expr88 := (((Bx_0 + expr35) + expr37) + expr38) in
  let expr89 := (expr88 * expr88) in
  let expr90 := (((By_0 + expr41) + expr43) + expr44) in
  let expr91 := (expr90 * expr90) in
  let expr92 := (((Bz_0 + expr47) + expr49) + expr50) in
  let expr93 := ((1 / 2 : R) * (expr89 + expr91 + (expr92 * expr92))) in
  let expr94 := ((expr18 * (expr84 - (((1 / 2 : R) * (expr83 + expr86 + ((expr87 * expr87) / expr82))) + expr93))) +
    expr93) in
  let expr95 := ((expr83 + expr94) - expr89) in
  let expr96 := ((((expr7 * expr28) / expr16) - (expr39 * expr45)) + (((expr8 * expr57) / expr54) - (expr60 * expr62)))
    in
  let expr97 := (((expr10 * expr71) / expr68) - (expr74 * expr76)) in
  let expr98 := (((expr11 * expr85) / expr82) - (expr88 * expr90)) in
  let expr99 := ((((expr7 * expr34) / expr16) - (expr39 * expr51)) + (((expr8 * expr59) / expr54) - (expr60 * expr64)))
    in
  let expr100 := (((expr10 * expr73) / expr68) - (expr74 * expr78)) in
  let expr101 := (((expr11 * expr87) / expr82) - (expr88 * expr92)) in
  let expr102 := (expr1 * psi_1) in
  let expr103 := (psi_0 - expr102) in
  let expr104 := (expr1 * psi_2) in
  let expr105 := (expr5 * psi_3) in
  let expr106 := ((expr103 - expr104) + expr105) in
  let expr107 := (((psi_0 - expr104) + expr102) - expr105) in
  let expr108 := (expr106 + expr107) in
  let expr109 := ((expr103 + expr104) - expr105) in
  let expr110 := (((psi_0 + expr102) + expr104) + expr105) in
  let expr111 := ((expr108 + expr109) + expr110) in
  let expr112 := (expr7 / expr16) in
  let expr113 := (expr45 * expr112) in
  let expr114 := (expr28 / expr16) in
  let expr115 := (expr39 * expr114) in
  let expr116 := (expr8 / expr54) in
  let expr117 := (expr62 * expr116) in
  let expr118 := (expr57 / expr54) in
  let expr119 := (expr60 * expr118) in
  let expr120 := ((expr113 - expr115) + (expr117 - expr119)) in
  let expr121 := (expr10 / expr68) in
  let expr122 := (expr76 * expr121) in
  let expr123 := (expr71 / expr68) in
  let expr124 := (expr74 * expr123) in
  let expr125 := (expr122 - expr124) in
  let expr126 := (expr11 / expr82) in
  let expr127 := (expr90 * expr126) in
  let expr128 := (expr85 / expr82) in
  let expr129 := (expr88 * expr128) in
  let expr130 := (expr127 - expr129) in
  let expr131 := (expr34 / expr16) in
  let expr132 := (expr59 / expr54) in
  let expr133 := (((expr51 * expr112) - (expr39 * expr131)) + ((expr64 * expr116) - (expr60 * expr132))) in
  let expr134 := (expr73 / expr68) in
  let expr135 := ((expr78 * expr121) - (expr74 * expr134)) in
  let expr136 := (expr87 / expr82) in
  let expr137 := ((expr92 * expr126) - (expr88 * expr136)) in
  let expr138 := (expr23 + expr53) in
  let expr139 := ((expr39 * expr112) + (expr45 * expr114) + (expr51 * expr131)) in
  let expr140 := (expr56 + expr66) in
  let expr141 := ((expr60 * expr116) + (expr62 * expr118) + (expr64 * expr132)) in
  let expr142 := (((expr138 * expr112) - (expr39 * expr139)) + ((expr140 * expr116) - (expr60 * expr141))) in
  let expr143 := (expr70 + expr80) in
  let expr144 := ((expr74 * expr121) + (expr76 * expr123) + (expr78 * expr134)) in
  let expr145 := ((expr143 * expr121) - (expr74 * expr144)) in
  let expr146 := (expr84 + expr94) in
  let expr147 := ((expr88 * expr126) + (expr90 * expr128) + (expr92 * expr136)) in
  let expr148 := ((expr146 * expr126) - (expr88 * expr147)) in
  let expr149 := (ch * ch) in
  let expr150 := ((expr149 * expr39) + (expr149 * expr60)) in
  let expr151 := (expr149 * expr74) in
  let expr152 := (expr149 * expr88) in
  let expr153 := (((expr28 * expr7) / expr16) - (expr45 * expr39)) in
  let expr154 := (((expr57 * expr8) / expr54) - (expr62 * expr60)) in
  let expr155 := (((expr71 * expr10) / expr68) - (expr76 * expr74)) in
  let expr156 := (((expr85 * expr11) / expr82) - (expr90 * expr88)) in
  let expr157 := ((expr29 + expr53) - expr46) in
  let expr158 := ((expr58 + expr66) - expr63) in
  let expr159 := ((expr72 + expr80) - expr77) in
  let expr160 := ((expr86 + expr94) - expr91) in
  let expr161 := (((expr28 * expr34) / expr16) - (expr45 * expr51)) in
  let expr162 := (((expr57 * expr59) / expr54) - (expr62 * expr64)) in
  let expr163 := (((expr71 * expr73) / expr68) - (expr76 * expr78)) in
  let expr164 := (((expr85 * expr87) / expr82) - (expr90 * expr92)) in
  let expr165 := (expr115 - expr113) in
  let expr166 := (expr119 - expr117) in
  let expr167 := (expr124 - expr122) in
  let expr168 := (expr129 - expr127) in
  let expr169 := ((expr51 * expr114) - (expr45 * expr131)) in
  let expr170 := ((expr64 * expr118) - (expr62 * expr132)) in
  let expr171 := ((expr78 * expr123) - (expr76 * expr134)) in
  let expr172 := ((expr92 * expr128) - (expr90 * expr136)) in
  let expr173 := ((expr138 * expr114) - (expr45 * expr139)) in
  let expr174 := ((expr140 * expr118) - (expr62 * expr141)) in
  let expr175 := ((expr143 * expr123) - (expr76 * expr144)) in
  let expr176 := ((expr146 * expr128) - (expr90 * expr147)) in
  let expr177 := (expr149 * expr45) in
  let expr178 := (expr149 * expr62) in
  let expr179 := (expr149 * expr76) in
  let expr180 := (expr149 * expr90) in
  {|
    VolumeIntegral.dg_volume_integral_rho_0 := 0;
    VolumeIntegral.dg_volume_integral_rho_1 := 0;
    VolumeIntegral.dg_volume_integral_rho_2 := (((expr28 + expr57) + expr71) + expr85);
    VolumeIntegral.dg_volume_integral_rho_3 := (expr1 * ((expr57 + expr85) - (expr28 + expr71)));
    VolumeIntegral.dg_volume_integral_momx_0 := 0;
    VolumeIntegral.dg_volume_integral_momx_1 := 0;
    VolumeIntegral.dg_volume_integral_momx_2 := (((expr153 + expr154) + expr155) + expr156);
    VolumeIntegral.dg_volume_integral_momx_3 := (expr1 * ((expr154 + expr156) - (expr153 + expr155)));
    VolumeIntegral.dg_volume_integral_momy_0 := 0;
    VolumeIntegral.dg_volume_integral_momy_1 := 0;
    VolumeIntegral.dg_volume_integral_momy_2 := (((expr157 + expr158) + expr159) + expr160);
    VolumeIntegral.dg_volume_integral_momy_3 := (expr1 * ((expr158 + expr160) - (expr157 + expr159)));
    VolumeIntegral.dg_volume_integral_momz_0 := 0;
    VolumeIntegral.dg_volume_integral_momz_1 := 0;
    VolumeIntegral.dg_volume_integral_momz_2 := (((expr161 + expr162) + expr163) + expr164);
    VolumeIntegral.dg_volume_integral_momz_3 := (expr1 * ((expr162 + expr164) - (expr161 + expr163)));
    VolumeIntegral.dg_volume_integral_Bx_0 := 0;
    VolumeIntegral.dg_volume_integral_Bx_1 := 0;
    VolumeIntegral.dg_volume_integral_Bx_2 := (((expr165 + expr166) + expr167) + expr168);
    VolumeIntegral.dg_volume_integral_Bx_3 := (expr1 * ((expr166 + expr168) - (expr165 + expr167)));
    VolumeIntegral.dg_volume_integral_By_0 := 0;
    VolumeIntegral.dg_volume_integral_By_1 := 0;
    VolumeIntegral.dg_volume_integral_By_2 := expr111;
    VolumeIntegral.dg_volume_integral_By_3 := (expr1 * ((expr107 + expr110) - (expr106 + expr109)));
    VolumeIntegral.dg_volume_integral_Bz_0 := 0;
    VolumeIntegral.dg_volume_integral_Bz_1 := 0;
    VolumeIntegral.dg_volume_integral_Bz_2 := (((expr169 + expr170) + expr171) + expr172);
    VolumeIntegral.dg_volume_integral_Bz_3 := (expr1 * ((expr170 + expr172) - (expr169 + expr171)));
    VolumeIntegral.dg_volume_integral_energy_0 := 0;
    VolumeIntegral.dg_volume_integral_energy_1 := 0;
    VolumeIntegral.dg_volume_integral_energy_2 := (((expr173 + expr174) + expr175) + expr176);
    VolumeIntegral.dg_volume_integral_energy_3 := (expr1 * ((expr174 + expr176) - (expr173 + expr175)));
    VolumeIntegral.dg_volume_integral_psi_0 := 0;
    VolumeIntegral.dg_volume_integral_psi_1 := 0;
    VolumeIntegral.dg_volume_integral_psi_2 := (((expr177 + expr178) + expr179) + expr180);
    VolumeIntegral.dg_volume_integral_psi_3 := (expr1 * ((expr178 + expr180) - (expr177 + expr179)));
  |}.

Definition volumeIntegrals (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral2D.t :=
  {|
    VolumeIntegral2D.xVolumeIntegral := xVolumeIntegralExprs C P U_DG;
    VolumeIntegral2D.yVolumeIntegral := yVolumeIntegralExprs C P U_DG;
  |}.

Theorem xVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_rho_3 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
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

Theorem yVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_rho_3 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
      |} in
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_rho_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momx_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momy_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momz_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_energy_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_0)) = 0.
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
        ModalState.dg_state_rho_3 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_rho_1)) = 4 * (xFluxExprs C P U).(Flux.flux_rho) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momx_1)) = 4 * (xFluxExprs C P U).(Flux.flux_momx) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momy_1)) = 4 * (xFluxExprs C P U).(Flux.flux_momy) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momz_1)) = 4 * (xFluxExprs C P U).(Flux.flux_momz) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Bx) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_1)) = 4 * (xFluxExprs C P U).(Flux.flux_By) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Bz) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_energy_1)) = 4 * (xFluxExprs C P U).(Flux.flux_energy) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_1)) = 4 * (xFluxExprs C P U).(Flux.flux_psi).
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

Theorem yVolumeIntegralLinearityPreservation (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_rho_0 := U.(State.rho);
        ModalState.dg_state_rho_1 := 0;
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_rho_3 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
      |} in
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_rho_2)) = 4 * (yFluxExprs C P U).(Flux.flux_rho) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momx_2)) = 4 * (yFluxExprs C P U).(Flux.flux_momx) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momy_2)) = 4 * (yFluxExprs C P U).(Flux.flux_momy) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momz_2)) = 4 * (yFluxExprs C P U).(Flux.flux_momz) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_2)) = 4 * (yFluxExprs C P U).(Flux.flux_Bx) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_2)) = 4 * (yFluxExprs C P U).(Flux.flux_By) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_2)) = 4 * (yFluxExprs C P U).(Flux.flux_Bz) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_energy_2)) = 4 * (yFluxExprs C P U).(Flux.flux_energy) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_2)) = 4 * (yFluxExprs C P U).(Flux.flux_psi).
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

End hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d.

  Module hyperbolic_ideal_mhd_2d_ssp_rk3.

Import hyperbolic_ideal_mhd_2d.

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

Module Stages2D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  yStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages2D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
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
    (P : Parameters.t) (dt : R) : Stages2D.t :=
  {|
    Stages2D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages2D.yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages2D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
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

End hyperbolic_ideal_mhd_2d_ssp_rk3.