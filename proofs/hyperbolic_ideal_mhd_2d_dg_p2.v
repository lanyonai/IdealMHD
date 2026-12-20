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

Module hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d.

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

End hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d.

Module hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d.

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
  dg_state_rho_4 : R;
  dg_state_rho_5 : R;
  dg_state_rho_6 : R;
  dg_state_rho_7 : R;
  dg_state_rho_8 : R;
  dg_state_momx_0 : R;
  dg_state_momx_1 : R;
  dg_state_momx_2 : R;
  dg_state_momx_3 : R;
  dg_state_momx_4 : R;
  dg_state_momx_5 : R;
  dg_state_momx_6 : R;
  dg_state_momx_7 : R;
  dg_state_momx_8 : R;
  dg_state_momy_0 : R;
  dg_state_momy_1 : R;
  dg_state_momy_2 : R;
  dg_state_momy_3 : R;
  dg_state_momy_4 : R;
  dg_state_momy_5 : R;
  dg_state_momy_6 : R;
  dg_state_momy_7 : R;
  dg_state_momy_8 : R;
  dg_state_momz_0 : R;
  dg_state_momz_1 : R;
  dg_state_momz_2 : R;
  dg_state_momz_3 : R;
  dg_state_momz_4 : R;
  dg_state_momz_5 : R;
  dg_state_momz_6 : R;
  dg_state_momz_7 : R;
  dg_state_momz_8 : R;
  dg_state_Bx_0 : R;
  dg_state_Bx_1 : R;
  dg_state_Bx_2 : R;
  dg_state_Bx_3 : R;
  dg_state_Bx_4 : R;
  dg_state_Bx_5 : R;
  dg_state_Bx_6 : R;
  dg_state_Bx_7 : R;
  dg_state_Bx_8 : R;
  dg_state_By_0 : R;
  dg_state_By_1 : R;
  dg_state_By_2 : R;
  dg_state_By_3 : R;
  dg_state_By_4 : R;
  dg_state_By_5 : R;
  dg_state_By_6 : R;
  dg_state_By_7 : R;
  dg_state_By_8 : R;
  dg_state_Bz_0 : R;
  dg_state_Bz_1 : R;
  dg_state_Bz_2 : R;
  dg_state_Bz_3 : R;
  dg_state_Bz_4 : R;
  dg_state_Bz_5 : R;
  dg_state_Bz_6 : R;
  dg_state_Bz_7 : R;
  dg_state_Bz_8 : R;
  dg_state_energy_0 : R;
  dg_state_energy_1 : R;
  dg_state_energy_2 : R;
  dg_state_energy_3 : R;
  dg_state_energy_4 : R;
  dg_state_energy_5 : R;
  dg_state_energy_6 : R;
  dg_state_energy_7 : R;
  dg_state_energy_8 : R;
  dg_state_psi_0 : R;
  dg_state_psi_1 : R;
  dg_state_psi_2 : R;
  dg_state_psi_3 : R;
  dg_state_psi_4 : R;
  dg_state_psi_5 : R;
  dg_state_psi_6 : R;
  dg_state_psi_7 : R;
  dg_state_psi_8 : R;
    }.
End ModalState.

Module ModalBasis.
    Record t := mk {
          dg_basis_0 : R;
  dg_basis_1 : R;
  dg_basis_2 : R;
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
    ModalBasis.dg_basis_1 := xi;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * xi * xi) - 1))
  |}.

Definition yModalBasisExprs (eta : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := eta;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * eta * eta) - 1))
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
  let rho_4 := U_DG.(ModalState.dg_state_rho_4) in
  let rho_5 := U_DG.(ModalState.dg_state_rho_5) in
  let rho_6 := U_DG.(ModalState.dg_state_rho_6) in
  let rho_7 := U_DG.(ModalState.dg_state_rho_7) in
  let rho_8 := U_DG.(ModalState.dg_state_rho_8) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momx_3 := U_DG.(ModalState.dg_state_momx_3) in
  let momx_4 := U_DG.(ModalState.dg_state_momx_4) in
  let momx_5 := U_DG.(ModalState.dg_state_momx_5) in
  let momx_6 := U_DG.(ModalState.dg_state_momx_6) in
  let momx_7 := U_DG.(ModalState.dg_state_momx_7) in
  let momx_8 := U_DG.(ModalState.dg_state_momx_8) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momy_3 := U_DG.(ModalState.dg_state_momy_3) in
  let momy_4 := U_DG.(ModalState.dg_state_momy_4) in
  let momy_5 := U_DG.(ModalState.dg_state_momy_5) in
  let momy_6 := U_DG.(ModalState.dg_state_momy_6) in
  let momy_7 := U_DG.(ModalState.dg_state_momy_7) in
  let momy_8 := U_DG.(ModalState.dg_state_momy_8) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let momz_3 := U_DG.(ModalState.dg_state_momz_3) in
  let momz_4 := U_DG.(ModalState.dg_state_momz_4) in
  let momz_5 := U_DG.(ModalState.dg_state_momz_5) in
  let momz_6 := U_DG.(ModalState.dg_state_momz_6) in
  let momz_7 := U_DG.(ModalState.dg_state_momz_7) in
  let momz_8 := U_DG.(ModalState.dg_state_momz_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let energy_3 := U_DG.(ModalState.dg_state_energy_3) in
  let energy_4 := U_DG.(ModalState.dg_state_energy_4) in
  let energy_5 := U_DG.(ModalState.dg_state_energy_5) in
  let energy_6 := U_DG.(ModalState.dg_state_energy_6) in
  let energy_7 := U_DG.(ModalState.dg_state_energy_7) in
  let energy_8 := U_DG.(ModalState.dg_state_energy_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    ModalReconstruction.dg_reconstruction_rho := ((1 * 1 * rho_0) + (-1 * 1 * rho_1) + (((1 / 2 : R) * ((3 * -1 * -1) -
      1)) * 1 * rho_2) + (1 * eta * rho_3) + (-1 * eta * rho_4) + (((1 / 2 : R) * ((3 * -1 * -1) - 1)) * eta * rho_5) +
      (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * rho_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * rho_7) + (((1
      / 2 : R) * ((3 * -1 * -1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * rho_8));
    ModalReconstruction.dg_reconstruction_momx := ((1 * 1 * momx_0) + (-1 * 1 * momx_1) + (((1 / 2 : R) * ((3 * -1 * -1)
      - 1)) * 1 * momx_2) + (1 * eta * momx_3) + (-1 * eta * momx_4) + (((1 / 2 : R) * ((3 * -1 * -1) - 1)) * eta *
      momx_5) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momx_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) *
      momx_7) + (((1 / 2 : R) * ((3 * -1 * -1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momx_8));
    ModalReconstruction.dg_reconstruction_momy := ((1 * 1 * momy_0) + (-1 * 1 * momy_1) + (((1 / 2 : R) * ((3 * -1 * -1)
      - 1)) * 1 * momy_2) + (1 * eta * momy_3) + (-1 * eta * momy_4) + (((1 / 2 : R) * ((3 * -1 * -1) - 1)) * eta *
      momy_5) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momy_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) *
      momy_7) + (((1 / 2 : R) * ((3 * -1 * -1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momy_8));
    ModalReconstruction.dg_reconstruction_momz := ((1 * 1 * momz_0) + (-1 * 1 * momz_1) + (((1 / 2 : R) * ((3 * -1 * -1)
      - 1)) * 1 * momz_2) + (1 * eta * momz_3) + (-1 * eta * momz_4) + (((1 / 2 : R) * ((3 * -1 * -1) - 1)) * eta *
      momz_5) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momz_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) *
      momz_7) + (((1 / 2 : R) * ((3 * -1 * -1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momz_8));
    ModalReconstruction.dg_reconstruction_Bx := ((1 * 1 * Bx_0) + (-1 * 1 * Bx_1) + (((1 / 2 : R) * ((3 * -1 * -1) - 1))
      * 1 * Bx_2) + (1 * eta * Bx_3) + (-1 * eta * Bx_4) + (((1 / 2 : R) * ((3 * -1 * -1) - 1)) * eta * Bx_5) + (1 * ((1
      / 2 : R) * ((3 * eta * eta) - 1)) * Bx_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bx_7) + (((1 / 2 : R) *
      ((3 * -1 * -1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bx_8));
    ModalReconstruction.dg_reconstruction_By := ((1 * 1 * By_0) + (-1 * 1 * By_1) + (((1 / 2 : R) * ((3 * -1 * -1) - 1))
      * 1 * By_2) + (1 * eta * By_3) + (-1 * eta * By_4) + (((1 / 2 : R) * ((3 * -1 * -1) - 1)) * eta * By_5) + (1 * ((1
      / 2 : R) * ((3 * eta * eta) - 1)) * By_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * By_7) + (((1 / 2 : R) *
      ((3 * -1 * -1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * By_8));
    ModalReconstruction.dg_reconstruction_Bz := ((1 * 1 * Bz_0) + (-1 * 1 * Bz_1) + (((1 / 2 : R) * ((3 * -1 * -1) - 1))
      * 1 * Bz_2) + (1 * eta * Bz_3) + (-1 * eta * Bz_4) + (((1 / 2 : R) * ((3 * -1 * -1) - 1)) * eta * Bz_5) + (1 * ((1
      / 2 : R) * ((3 * eta * eta) - 1)) * Bz_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bz_7) + (((1 / 2 : R) *
      ((3 * -1 * -1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bz_8));
    ModalReconstruction.dg_reconstruction_energy := ((1 * 1 * energy_0) + (-1 * 1 * energy_1) + (((1 / 2 : R) * ((3 * -1
      * -1) - 1)) * 1 * energy_2) + (1 * eta * energy_3) + (-1 * eta * energy_4) + (((1 / 2 : R) * ((3 * -1 * -1) - 1))
      * eta * energy_5) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * energy_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta)
      - 1)) * energy_7) + (((1 / 2 : R) * ((3 * -1 * -1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * energy_8));
    ModalReconstruction.dg_reconstruction_psi := ((1 * 1 * psi_0) + (-1 * 1 * psi_1) + (((1 / 2 : R) * ((3 * -1 * -1) -
      1)) * 1 * psi_2) + (1 * eta * psi_3) + (-1 * eta * psi_4) + (((1 / 2 : R) * ((3 * -1 * -1) - 1)) * eta * psi_5) +
      (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * psi_6) + (-1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * psi_7) + (((1
      / 2 : R) * ((3 * -1 * -1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * psi_8))
  |}.

Definition yLeftModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let rho_3 := U_DG.(ModalState.dg_state_rho_3) in
  let rho_4 := U_DG.(ModalState.dg_state_rho_4) in
  let rho_5 := U_DG.(ModalState.dg_state_rho_5) in
  let rho_6 := U_DG.(ModalState.dg_state_rho_6) in
  let rho_7 := U_DG.(ModalState.dg_state_rho_7) in
  let rho_8 := U_DG.(ModalState.dg_state_rho_8) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momx_3 := U_DG.(ModalState.dg_state_momx_3) in
  let momx_4 := U_DG.(ModalState.dg_state_momx_4) in
  let momx_5 := U_DG.(ModalState.dg_state_momx_5) in
  let momx_6 := U_DG.(ModalState.dg_state_momx_6) in
  let momx_7 := U_DG.(ModalState.dg_state_momx_7) in
  let momx_8 := U_DG.(ModalState.dg_state_momx_8) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momy_3 := U_DG.(ModalState.dg_state_momy_3) in
  let momy_4 := U_DG.(ModalState.dg_state_momy_4) in
  let momy_5 := U_DG.(ModalState.dg_state_momy_5) in
  let momy_6 := U_DG.(ModalState.dg_state_momy_6) in
  let momy_7 := U_DG.(ModalState.dg_state_momy_7) in
  let momy_8 := U_DG.(ModalState.dg_state_momy_8) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let momz_3 := U_DG.(ModalState.dg_state_momz_3) in
  let momz_4 := U_DG.(ModalState.dg_state_momz_4) in
  let momz_5 := U_DG.(ModalState.dg_state_momz_5) in
  let momz_6 := U_DG.(ModalState.dg_state_momz_6) in
  let momz_7 := U_DG.(ModalState.dg_state_momz_7) in
  let momz_8 := U_DG.(ModalState.dg_state_momz_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let energy_3 := U_DG.(ModalState.dg_state_energy_3) in
  let energy_4 := U_DG.(ModalState.dg_state_energy_4) in
  let energy_5 := U_DG.(ModalState.dg_state_energy_5) in
  let energy_6 := U_DG.(ModalState.dg_state_energy_6) in
  let energy_7 := U_DG.(ModalState.dg_state_energy_7) in
  let energy_8 := U_DG.(ModalState.dg_state_energy_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    ModalReconstruction.dg_reconstruction_rho := ((1 * 1 * rho_0) + (xi * 1 * rho_1) + (((1 / 2 : R) * ((3 * xi * xi) -
      1)) * 1 * rho_2) + (1 * -1 * rho_3) + (xi * -1 * rho_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * rho_5) + (1
      * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * rho_6) + (xi * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * rho_7) + (((1 / 2 :
      R) * ((3 * xi * xi) - 1)) * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * rho_8));
    ModalReconstruction.dg_reconstruction_momx := ((1 * 1 * momx_0) + (xi * 1 * momx_1) + (((1 / 2 : R) * ((3 * xi * xi)
      - 1)) * 1 * momx_2) + (1 * -1 * momx_3) + (xi * -1 * momx_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * momx_5)
      + (1 * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * momx_6) + (xi * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * momx_7) + (((1
      / 2 : R) * ((3 * xi * xi) - 1)) * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * momx_8));
    ModalReconstruction.dg_reconstruction_momy := ((1 * 1 * momy_0) + (xi * 1 * momy_1) + (((1 / 2 : R) * ((3 * xi * xi)
      - 1)) * 1 * momy_2) + (1 * -1 * momy_3) + (xi * -1 * momy_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * momy_5)
      + (1 * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * momy_6) + (xi * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * momy_7) + (((1
      / 2 : R) * ((3 * xi * xi) - 1)) * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * momy_8));
    ModalReconstruction.dg_reconstruction_momz := ((1 * 1 * momz_0) + (xi * 1 * momz_1) + (((1 / 2 : R) * ((3 * xi * xi)
      - 1)) * 1 * momz_2) + (1 * -1 * momz_3) + (xi * -1 * momz_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * momz_5)
      + (1 * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * momz_6) + (xi * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * momz_7) + (((1
      / 2 : R) * ((3 * xi * xi) - 1)) * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * momz_8));
    ModalReconstruction.dg_reconstruction_Bx := ((1 * 1 * Bx_0) + (xi * 1 * Bx_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1))
      * 1 * Bx_2) + (1 * -1 * Bx_3) + (xi * -1 * Bx_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * Bx_5) + (1 * ((1 /
      2 : R) * ((3 * -1 * -1) - 1)) * Bx_6) + (xi * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * Bx_7) + (((1 / 2 : R) * ((3 *
      xi * xi) - 1)) * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * Bx_8));
    ModalReconstruction.dg_reconstruction_By := ((1 * 1 * By_0) + (xi * 1 * By_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1))
      * 1 * By_2) + (1 * -1 * By_3) + (xi * -1 * By_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * By_5) + (1 * ((1 /
      2 : R) * ((3 * -1 * -1) - 1)) * By_6) + (xi * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * By_7) + (((1 / 2 : R) * ((3 *
      xi * xi) - 1)) * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * By_8));
    ModalReconstruction.dg_reconstruction_Bz := ((1 * 1 * Bz_0) + (xi * 1 * Bz_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1))
      * 1 * Bz_2) + (1 * -1 * Bz_3) + (xi * -1 * Bz_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * Bz_5) + (1 * ((1 /
      2 : R) * ((3 * -1 * -1) - 1)) * Bz_6) + (xi * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * Bz_7) + (((1 / 2 : R) * ((3 *
      xi * xi) - 1)) * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * Bz_8));
    ModalReconstruction.dg_reconstruction_energy := ((1 * 1 * energy_0) + (xi * 1 * energy_1) + (((1 / 2 : R) * ((3 * xi
      * xi) - 1)) * 1 * energy_2) + (1 * -1 * energy_3) + (xi * -1 * energy_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) *
      -1 * energy_5) + (1 * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * energy_6) + (xi * ((1 / 2 : R) * ((3 * -1 * -1) - 1))
      * energy_7) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * energy_8));
    ModalReconstruction.dg_reconstruction_psi := ((1 * 1 * psi_0) + (xi * 1 * psi_1) + (((1 / 2 : R) * ((3 * xi * xi) -
      1)) * 1 * psi_2) + (1 * -1 * psi_3) + (xi * -1 * psi_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * -1 * psi_5) + (1
      * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * psi_6) + (xi * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * psi_7) + (((1 / 2 :
      R) * ((3 * xi * xi) - 1)) * ((1 / 2 : R) * ((3 * -1 * -1) - 1)) * psi_8))
  |}.

Definition xRightModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let rho_3 := U_DG.(ModalState.dg_state_rho_3) in
  let rho_4 := U_DG.(ModalState.dg_state_rho_4) in
  let rho_5 := U_DG.(ModalState.dg_state_rho_5) in
  let rho_6 := U_DG.(ModalState.dg_state_rho_6) in
  let rho_7 := U_DG.(ModalState.dg_state_rho_7) in
  let rho_8 := U_DG.(ModalState.dg_state_rho_8) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momx_3 := U_DG.(ModalState.dg_state_momx_3) in
  let momx_4 := U_DG.(ModalState.dg_state_momx_4) in
  let momx_5 := U_DG.(ModalState.dg_state_momx_5) in
  let momx_6 := U_DG.(ModalState.dg_state_momx_6) in
  let momx_7 := U_DG.(ModalState.dg_state_momx_7) in
  let momx_8 := U_DG.(ModalState.dg_state_momx_8) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momy_3 := U_DG.(ModalState.dg_state_momy_3) in
  let momy_4 := U_DG.(ModalState.dg_state_momy_4) in
  let momy_5 := U_DG.(ModalState.dg_state_momy_5) in
  let momy_6 := U_DG.(ModalState.dg_state_momy_6) in
  let momy_7 := U_DG.(ModalState.dg_state_momy_7) in
  let momy_8 := U_DG.(ModalState.dg_state_momy_8) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let momz_3 := U_DG.(ModalState.dg_state_momz_3) in
  let momz_4 := U_DG.(ModalState.dg_state_momz_4) in
  let momz_5 := U_DG.(ModalState.dg_state_momz_5) in
  let momz_6 := U_DG.(ModalState.dg_state_momz_6) in
  let momz_7 := U_DG.(ModalState.dg_state_momz_7) in
  let momz_8 := U_DG.(ModalState.dg_state_momz_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let energy_3 := U_DG.(ModalState.dg_state_energy_3) in
  let energy_4 := U_DG.(ModalState.dg_state_energy_4) in
  let energy_5 := U_DG.(ModalState.dg_state_energy_5) in
  let energy_6 := U_DG.(ModalState.dg_state_energy_6) in
  let energy_7 := U_DG.(ModalState.dg_state_energy_7) in
  let energy_8 := U_DG.(ModalState.dg_state_energy_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    ModalReconstruction.dg_reconstruction_rho := ((1 * 1 * rho_0) + (1 * 1 * rho_1) + (((1 / 2 : R) * ((3 * 1 * 1) - 1))
      * 1 * rho_2) + (1 * eta * rho_3) + (1 * eta * rho_4) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) * eta * rho_5) + (1 *
      ((1 / 2 : R) * ((3 * eta * eta) - 1)) * rho_6) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * rho_7) + (((1 / 2 :
      R) * ((3 * 1 * 1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * rho_8));
    ModalReconstruction.dg_reconstruction_momx := ((1 * 1 * momx_0) + (1 * 1 * momx_1) + (((1 / 2 : R) * ((3 * 1 * 1) -
      1)) * 1 * momx_2) + (1 * eta * momx_3) + (1 * eta * momx_4) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) * eta * momx_5) +
      (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momx_6) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momx_7) + (((1
      / 2 : R) * ((3 * 1 * 1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momx_8));
    ModalReconstruction.dg_reconstruction_momy := ((1 * 1 * momy_0) + (1 * 1 * momy_1) + (((1 / 2 : R) * ((3 * 1 * 1) -
      1)) * 1 * momy_2) + (1 * eta * momy_3) + (1 * eta * momy_4) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) * eta * momy_5) +
      (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momy_6) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momy_7) + (((1
      / 2 : R) * ((3 * 1 * 1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momy_8));
    ModalReconstruction.dg_reconstruction_momz := ((1 * 1 * momz_0) + (1 * 1 * momz_1) + (((1 / 2 : R) * ((3 * 1 * 1) -
      1)) * 1 * momz_2) + (1 * eta * momz_3) + (1 * eta * momz_4) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) * eta * momz_5) +
      (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momz_6) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momz_7) + (((1
      / 2 : R) * ((3 * 1 * 1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * momz_8));
    ModalReconstruction.dg_reconstruction_Bx := ((1 * 1 * Bx_0) + (1 * 1 * Bx_1) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) *
      1 * Bx_2) + (1 * eta * Bx_3) + (1 * eta * Bx_4) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) * eta * Bx_5) + (1 * ((1 / 2
      : R) * ((3 * eta * eta) - 1)) * Bx_6) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bx_7) + (((1 / 2 : R) * ((3 *
      1 * 1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bx_8));
    ModalReconstruction.dg_reconstruction_By := ((1 * 1 * By_0) + (1 * 1 * By_1) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) *
      1 * By_2) + (1 * eta * By_3) + (1 * eta * By_4) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) * eta * By_5) + (1 * ((1 / 2
      : R) * ((3 * eta * eta) - 1)) * By_6) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * By_7) + (((1 / 2 : R) * ((3 *
      1 * 1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * By_8));
    ModalReconstruction.dg_reconstruction_Bz := ((1 * 1 * Bz_0) + (1 * 1 * Bz_1) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) *
      1 * Bz_2) + (1 * eta * Bz_3) + (1 * eta * Bz_4) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) * eta * Bz_5) + (1 * ((1 / 2
      : R) * ((3 * eta * eta) - 1)) * Bz_6) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bz_7) + (((1 / 2 : R) * ((3 *
      1 * 1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * Bz_8));
    ModalReconstruction.dg_reconstruction_energy := ((1 * 1 * energy_0) + (1 * 1 * energy_1) + (((1 / 2 : R) * ((3 * 1 *
      1) - 1)) * 1 * energy_2) + (1 * eta * energy_3) + (1 * eta * energy_4) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) * eta
      * energy_5) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * energy_6) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1))
      * energy_7) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * energy_8));
    ModalReconstruction.dg_reconstruction_psi := ((1 * 1 * psi_0) + (1 * 1 * psi_1) + (((1 / 2 : R) * ((3 * 1 * 1) - 1))
      * 1 * psi_2) + (1 * eta * psi_3) + (1 * eta * psi_4) + (((1 / 2 : R) * ((3 * 1 * 1) - 1)) * eta * psi_5) + (1 *
      ((1 / 2 : R) * ((3 * eta * eta) - 1)) * psi_6) + (1 * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * psi_7) + (((1 / 2 :
      R) * ((3 * 1 * 1) - 1)) * ((1 / 2 : R) * ((3 * eta * eta) - 1)) * psi_8))
  |}.

Definition yRightModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let rho_3 := U_DG.(ModalState.dg_state_rho_3) in
  let rho_4 := U_DG.(ModalState.dg_state_rho_4) in
  let rho_5 := U_DG.(ModalState.dg_state_rho_5) in
  let rho_6 := U_DG.(ModalState.dg_state_rho_6) in
  let rho_7 := U_DG.(ModalState.dg_state_rho_7) in
  let rho_8 := U_DG.(ModalState.dg_state_rho_8) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momx_3 := U_DG.(ModalState.dg_state_momx_3) in
  let momx_4 := U_DG.(ModalState.dg_state_momx_4) in
  let momx_5 := U_DG.(ModalState.dg_state_momx_5) in
  let momx_6 := U_DG.(ModalState.dg_state_momx_6) in
  let momx_7 := U_DG.(ModalState.dg_state_momx_7) in
  let momx_8 := U_DG.(ModalState.dg_state_momx_8) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momy_3 := U_DG.(ModalState.dg_state_momy_3) in
  let momy_4 := U_DG.(ModalState.dg_state_momy_4) in
  let momy_5 := U_DG.(ModalState.dg_state_momy_5) in
  let momy_6 := U_DG.(ModalState.dg_state_momy_6) in
  let momy_7 := U_DG.(ModalState.dg_state_momy_7) in
  let momy_8 := U_DG.(ModalState.dg_state_momy_8) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let momz_3 := U_DG.(ModalState.dg_state_momz_3) in
  let momz_4 := U_DG.(ModalState.dg_state_momz_4) in
  let momz_5 := U_DG.(ModalState.dg_state_momz_5) in
  let momz_6 := U_DG.(ModalState.dg_state_momz_6) in
  let momz_7 := U_DG.(ModalState.dg_state_momz_7) in
  let momz_8 := U_DG.(ModalState.dg_state_momz_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let energy_3 := U_DG.(ModalState.dg_state_energy_3) in
  let energy_4 := U_DG.(ModalState.dg_state_energy_4) in
  let energy_5 := U_DG.(ModalState.dg_state_energy_5) in
  let energy_6 := U_DG.(ModalState.dg_state_energy_6) in
  let energy_7 := U_DG.(ModalState.dg_state_energy_7) in
  let energy_8 := U_DG.(ModalState.dg_state_energy_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  {|
    ModalReconstruction.dg_reconstruction_rho := ((1 * 1 * rho_0) + (xi * 1 * rho_1) + (((1 / 2 : R) * ((3 * xi * xi) -
      1)) * 1 * rho_2) + (1 * 1 * rho_3) + (xi * 1 * rho_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * 1 * rho_5) + (1 *
      ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * rho_6) + (xi * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * rho_7) + (((1 / 2 : R) *
      ((3 * xi * xi) - 1)) * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * rho_8));
    ModalReconstruction.dg_reconstruction_momx := ((1 * 1 * momx_0) + (xi * 1 * momx_1) + (((1 / 2 : R) * ((3 * xi * xi)
      - 1)) * 1 * momx_2) + (1 * 1 * momx_3) + (xi * 1 * momx_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * 1 * momx_5) +
      (1 * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * momx_6) + (xi * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * momx_7) + (((1 / 2 :
      R) * ((3 * xi * xi) - 1)) * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * momx_8));
    ModalReconstruction.dg_reconstruction_momy := ((1 * 1 * momy_0) + (xi * 1 * momy_1) + (((1 / 2 : R) * ((3 * xi * xi)
      - 1)) * 1 * momy_2) + (1 * 1 * momy_3) + (xi * 1 * momy_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * 1 * momy_5) +
      (1 * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * momy_6) + (xi * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * momy_7) + (((1 / 2 :
      R) * ((3 * xi * xi) - 1)) * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * momy_8));
    ModalReconstruction.dg_reconstruction_momz := ((1 * 1 * momz_0) + (xi * 1 * momz_1) + (((1 / 2 : R) * ((3 * xi * xi)
      - 1)) * 1 * momz_2) + (1 * 1 * momz_3) + (xi * 1 * momz_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * 1 * momz_5) +
      (1 * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * momz_6) + (xi * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * momz_7) + (((1 / 2 :
      R) * ((3 * xi * xi) - 1)) * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * momz_8));
    ModalReconstruction.dg_reconstruction_Bx := ((1 * 1 * Bx_0) + (xi * 1 * Bx_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1))
      * 1 * Bx_2) + (1 * 1 * Bx_3) + (xi * 1 * Bx_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * 1 * Bx_5) + (1 * ((1 / 2 :
      R) * ((3 * 1 * 1) - 1)) * Bx_6) + (xi * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * Bx_7) + (((1 / 2 : R) * ((3 * xi * xi)
      - 1)) * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * Bx_8));
    ModalReconstruction.dg_reconstruction_By := ((1 * 1 * By_0) + (xi * 1 * By_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1))
      * 1 * By_2) + (1 * 1 * By_3) + (xi * 1 * By_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * 1 * By_5) + (1 * ((1 / 2 :
      R) * ((3 * 1 * 1) - 1)) * By_6) + (xi * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * By_7) + (((1 / 2 : R) * ((3 * xi * xi)
      - 1)) * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * By_8));
    ModalReconstruction.dg_reconstruction_Bz := ((1 * 1 * Bz_0) + (xi * 1 * Bz_1) + (((1 / 2 : R) * ((3 * xi * xi) - 1))
      * 1 * Bz_2) + (1 * 1 * Bz_3) + (xi * 1 * Bz_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * 1 * Bz_5) + (1 * ((1 / 2 :
      R) * ((3 * 1 * 1) - 1)) * Bz_6) + (xi * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * Bz_7) + (((1 / 2 : R) * ((3 * xi * xi)
      - 1)) * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * Bz_8));
    ModalReconstruction.dg_reconstruction_energy := ((1 * 1 * energy_0) + (xi * 1 * energy_1) + (((1 / 2 : R) * ((3 * xi
      * xi) - 1)) * 1 * energy_2) + (1 * 1 * energy_3) + (xi * 1 * energy_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * 1
      * energy_5) + (1 * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * energy_6) + (xi * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) *
      energy_7) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * energy_8));
    ModalReconstruction.dg_reconstruction_psi := ((1 * 1 * psi_0) + (xi * 1 * psi_1) + (((1 / 2 : R) * ((3 * xi * xi) -
      1)) * 1 * psi_2) + (1 * 1 * psi_3) + (xi * 1 * psi_4) + (((1 / 2 : R) * ((3 * xi * xi) - 1)) * 1 * psi_5) + (1 *
      ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * psi_6) + (xi * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * psi_7) + (((1 / 2 : R) *
      ((3 * xi * xi) - 1)) * ((1 / 2 : R) * ((3 * 1 * 1) - 1)) * psi_8))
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
        ModalState.dg_state_rho_4 := 0;
        ModalState.dg_state_rho_5 := 0;
        ModalState.dg_state_rho_6 := 0;
        ModalState.dg_state_rho_7 := 0;
        ModalState.dg_state_rho_8 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momx_4 := 0;
        ModalState.dg_state_momx_5 := 0;
        ModalState.dg_state_momx_6 := 0;
        ModalState.dg_state_momx_7 := 0;
        ModalState.dg_state_momx_8 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momy_4 := 0;
        ModalState.dg_state_momy_5 := 0;
        ModalState.dg_state_momy_6 := 0;
        ModalState.dg_state_momy_7 := 0;
        ModalState.dg_state_momy_8 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_momz_4 := 0;
        ModalState.dg_state_momz_5 := 0;
        ModalState.dg_state_momz_6 := 0;
        ModalState.dg_state_momz_7 := 0;
        ModalState.dg_state_momz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_energy_4 := 0;
        ModalState.dg_state_energy_5 := 0;
        ModalState.dg_state_energy_6 := 0;
        ModalState.dg_state_energy_7 := 0;
        ModalState.dg_state_energy_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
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
        ModalState.dg_state_rho_4 := 0;
        ModalState.dg_state_rho_5 := 0;
        ModalState.dg_state_rho_6 := 0;
        ModalState.dg_state_rho_7 := 0;
        ModalState.dg_state_rho_8 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momx_4 := 0;
        ModalState.dg_state_momx_5 := 0;
        ModalState.dg_state_momx_6 := 0;
        ModalState.dg_state_momx_7 := 0;
        ModalState.dg_state_momx_8 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momy_4 := 0;
        ModalState.dg_state_momy_5 := 0;
        ModalState.dg_state_momy_6 := 0;
        ModalState.dg_state_momy_7 := 0;
        ModalState.dg_state_momy_8 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_momz_4 := 0;
        ModalState.dg_state_momz_5 := 0;
        ModalState.dg_state_momz_6 := 0;
        ModalState.dg_state_momz_7 := 0;
        ModalState.dg_state_momz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_energy_4 := 0;
        ModalState.dg_state_energy_5 := 0;
        ModalState.dg_state_energy_6 := 0;
        ModalState.dg_state_energy_7 := 0;
        ModalState.dg_state_energy_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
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
        ModalState.dg_state_rho_4 := 0;
        ModalState.dg_state_rho_5 := 0;
        ModalState.dg_state_rho_6 := 0;
        ModalState.dg_state_rho_7 := 0;
        ModalState.dg_state_rho_8 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momx_4 := 0;
        ModalState.dg_state_momx_5 := 0;
        ModalState.dg_state_momx_6 := 0;
        ModalState.dg_state_momx_7 := 0;
        ModalState.dg_state_momx_8 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momy_4 := 0;
        ModalState.dg_state_momy_5 := 0;
        ModalState.dg_state_momy_6 := 0;
        ModalState.dg_state_momy_7 := 0;
        ModalState.dg_state_momy_8 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_momz_4 := 0;
        ModalState.dg_state_momz_5 := 0;
        ModalState.dg_state_momz_6 := 0;
        ModalState.dg_state_momz_7 := 0;
        ModalState.dg_state_momz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_energy_4 := 0;
        ModalState.dg_state_energy_5 := 0;
        ModalState.dg_state_energy_6 := 0;
        ModalState.dg_state_energy_7 := 0;
        ModalState.dg_state_energy_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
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
        ModalState.dg_state_rho_4 := 0;
        ModalState.dg_state_rho_5 := 0;
        ModalState.dg_state_rho_6 := 0;
        ModalState.dg_state_rho_7 := 0;
        ModalState.dg_state_rho_8 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momx_4 := 0;
        ModalState.dg_state_momx_5 := 0;
        ModalState.dg_state_momx_6 := 0;
        ModalState.dg_state_momx_7 := 0;
        ModalState.dg_state_momx_8 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momy_4 := 0;
        ModalState.dg_state_momy_5 := 0;
        ModalState.dg_state_momy_6 := 0;
        ModalState.dg_state_momy_7 := 0;
        ModalState.dg_state_momy_8 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_momz_4 := 0;
        ModalState.dg_state_momz_5 := 0;
        ModalState.dg_state_momz_6 := 0;
        ModalState.dg_state_momz_7 := 0;
        ModalState.dg_state_momz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_energy_4 := 0;
        ModalState.dg_state_energy_5 := 0;
        ModalState.dg_state_energy_6 := 0;
        ModalState.dg_state_energy_7 := 0;
        ModalState.dg_state_energy_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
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
        ModalState.dg_state_rho_4 := 0;
        ModalState.dg_state_rho_5 := 0;
        ModalState.dg_state_rho_6 := 0;
        ModalState.dg_state_rho_7 := 0;
        ModalState.dg_state_rho_8 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := D;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momx_4 := 0;
        ModalState.dg_state_momx_5 := 0;
        ModalState.dg_state_momx_6 := 0;
        ModalState.dg_state_momx_7 := 0;
        ModalState.dg_state_momx_8 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := D;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momy_4 := 0;
        ModalState.dg_state_momy_5 := 0;
        ModalState.dg_state_momy_6 := 0;
        ModalState.dg_state_momy_7 := 0;
        ModalState.dg_state_momy_8 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := D;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_momz_4 := 0;
        ModalState.dg_state_momz_5 := 0;
        ModalState.dg_state_momz_6 := 0;
        ModalState.dg_state_momz_7 := 0;
        ModalState.dg_state_momz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := D;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := D;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := D;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := D;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_energy_4 := 0;
        ModalState.dg_state_energy_5 := 0;
        ModalState.dg_state_energy_6 := 0;
        ModalState.dg_state_energy_7 := 0;
        ModalState.dg_state_energy_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := D;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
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
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_rho_3 := D;
        ModalState.dg_state_rho_4 := 0;
        ModalState.dg_state_rho_5 := 0;
        ModalState.dg_state_rho_6 := 0;
        ModalState.dg_state_rho_7 := 0;
        ModalState.dg_state_rho_8 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := D;
        ModalState.dg_state_momx_4 := 0;
        ModalState.dg_state_momx_5 := 0;
        ModalState.dg_state_momx_6 := 0;
        ModalState.dg_state_momx_7 := 0;
        ModalState.dg_state_momx_8 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := D;
        ModalState.dg_state_momy_4 := 0;
        ModalState.dg_state_momy_5 := 0;
        ModalState.dg_state_momy_6 := 0;
        ModalState.dg_state_momy_7 := 0;
        ModalState.dg_state_momy_8 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := D;
        ModalState.dg_state_momz_4 := 0;
        ModalState.dg_state_momz_5 := 0;
        ModalState.dg_state_momz_6 := 0;
        ModalState.dg_state_momz_7 := 0;
        ModalState.dg_state_momz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := D;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := D;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := D;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := D;
        ModalState.dg_state_energy_4 := 0;
        ModalState.dg_state_energy_5 := 0;
        ModalState.dg_state_energy_6 := 0;
        ModalState.dg_state_energy_7 := 0;
        ModalState.dg_state_energy_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := D;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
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
        ModalState.dg_state_rho_4 := 0;
        ModalState.dg_state_rho_5 := 0;
        ModalState.dg_state_rho_6 := 0;
        ModalState.dg_state_rho_7 := 0;
        ModalState.dg_state_rho_8 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := D;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momx_4 := 0;
        ModalState.dg_state_momx_5 := 0;
        ModalState.dg_state_momx_6 := 0;
        ModalState.dg_state_momx_7 := 0;
        ModalState.dg_state_momx_8 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := D;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momy_4 := 0;
        ModalState.dg_state_momy_5 := 0;
        ModalState.dg_state_momy_6 := 0;
        ModalState.dg_state_momy_7 := 0;
        ModalState.dg_state_momy_8 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := D;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_momz_4 := 0;
        ModalState.dg_state_momz_5 := 0;
        ModalState.dg_state_momz_6 := 0;
        ModalState.dg_state_momz_7 := 0;
        ModalState.dg_state_momz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := D;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := D;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := D;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := D;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_energy_4 := 0;
        ModalState.dg_state_energy_5 := 0;
        ModalState.dg_state_energy_6 := 0;
        ModalState.dg_state_energy_7 := 0;
        ModalState.dg_state_energy_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := D;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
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
        ModalState.dg_state_rho_2 := 0;
        ModalState.dg_state_rho_3 := D;
        ModalState.dg_state_rho_4 := 0;
        ModalState.dg_state_rho_5 := 0;
        ModalState.dg_state_rho_6 := 0;
        ModalState.dg_state_rho_7 := 0;
        ModalState.dg_state_rho_8 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := D;
        ModalState.dg_state_momx_4 := 0;
        ModalState.dg_state_momx_5 := 0;
        ModalState.dg_state_momx_6 := 0;
        ModalState.dg_state_momx_7 := 0;
        ModalState.dg_state_momx_8 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := D;
        ModalState.dg_state_momy_4 := 0;
        ModalState.dg_state_momy_5 := 0;
        ModalState.dg_state_momy_6 := 0;
        ModalState.dg_state_momy_7 := 0;
        ModalState.dg_state_momy_8 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := D;
        ModalState.dg_state_momz_4 := 0;
        ModalState.dg_state_momz_5 := 0;
        ModalState.dg_state_momz_6 := 0;
        ModalState.dg_state_momz_7 := 0;
        ModalState.dg_state_momz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := D;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := D;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := D;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := D;
        ModalState.dg_state_energy_4 := 0;
        ModalState.dg_state_energy_5 := 0;
        ModalState.dg_state_energy_6 := 0;
        ModalState.dg_state_energy_7 := 0;
        ModalState.dg_state_energy_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := D;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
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
  dg_volume_integral_rho_4 : R;
  dg_volume_integral_rho_5 : R;
  dg_volume_integral_rho_6 : R;
  dg_volume_integral_rho_7 : R;
  dg_volume_integral_rho_8 : R;
  dg_volume_integral_momx_0 : R;
  dg_volume_integral_momx_1 : R;
  dg_volume_integral_momx_2 : R;
  dg_volume_integral_momx_3 : R;
  dg_volume_integral_momx_4 : R;
  dg_volume_integral_momx_5 : R;
  dg_volume_integral_momx_6 : R;
  dg_volume_integral_momx_7 : R;
  dg_volume_integral_momx_8 : R;
  dg_volume_integral_momy_0 : R;
  dg_volume_integral_momy_1 : R;
  dg_volume_integral_momy_2 : R;
  dg_volume_integral_momy_3 : R;
  dg_volume_integral_momy_4 : R;
  dg_volume_integral_momy_5 : R;
  dg_volume_integral_momy_6 : R;
  dg_volume_integral_momy_7 : R;
  dg_volume_integral_momy_8 : R;
  dg_volume_integral_momz_0 : R;
  dg_volume_integral_momz_1 : R;
  dg_volume_integral_momz_2 : R;
  dg_volume_integral_momz_3 : R;
  dg_volume_integral_momz_4 : R;
  dg_volume_integral_momz_5 : R;
  dg_volume_integral_momz_6 : R;
  dg_volume_integral_momz_7 : R;
  dg_volume_integral_momz_8 : R;
  dg_volume_integral_Bx_0 : R;
  dg_volume_integral_Bx_1 : R;
  dg_volume_integral_Bx_2 : R;
  dg_volume_integral_Bx_3 : R;
  dg_volume_integral_Bx_4 : R;
  dg_volume_integral_Bx_5 : R;
  dg_volume_integral_Bx_6 : R;
  dg_volume_integral_Bx_7 : R;
  dg_volume_integral_Bx_8 : R;
  dg_volume_integral_By_0 : R;
  dg_volume_integral_By_1 : R;
  dg_volume_integral_By_2 : R;
  dg_volume_integral_By_3 : R;
  dg_volume_integral_By_4 : R;
  dg_volume_integral_By_5 : R;
  dg_volume_integral_By_6 : R;
  dg_volume_integral_By_7 : R;
  dg_volume_integral_By_8 : R;
  dg_volume_integral_Bz_0 : R;
  dg_volume_integral_Bz_1 : R;
  dg_volume_integral_Bz_2 : R;
  dg_volume_integral_Bz_3 : R;
  dg_volume_integral_Bz_4 : R;
  dg_volume_integral_Bz_5 : R;
  dg_volume_integral_Bz_6 : R;
  dg_volume_integral_Bz_7 : R;
  dg_volume_integral_Bz_8 : R;
  dg_volume_integral_energy_0 : R;
  dg_volume_integral_energy_1 : R;
  dg_volume_integral_energy_2 : R;
  dg_volume_integral_energy_3 : R;
  dg_volume_integral_energy_4 : R;
  dg_volume_integral_energy_5 : R;
  dg_volume_integral_energy_6 : R;
  dg_volume_integral_energy_7 : R;
  dg_volume_integral_energy_8 : R;
  dg_volume_integral_psi_0 : R;
  dg_volume_integral_psi_1 : R;
  dg_volume_integral_psi_2 : R;
  dg_volume_integral_psi_3 : R;
  dg_volume_integral_psi_4 : R;
  dg_volume_integral_psi_5 : R;
  dg_volume_integral_psi_6 : R;
  dg_volume_integral_psi_7 : R;
  dg_volume_integral_psi_8 : R;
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
  let rho_4 := U_DG.(ModalState.dg_state_rho_4) in
  let rho_5 := U_DG.(ModalState.dg_state_rho_5) in
  let rho_6 := U_DG.(ModalState.dg_state_rho_6) in
  let rho_7 := U_DG.(ModalState.dg_state_rho_7) in
  let rho_8 := U_DG.(ModalState.dg_state_rho_8) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momx_3 := U_DG.(ModalState.dg_state_momx_3) in
  let momx_4 := U_DG.(ModalState.dg_state_momx_4) in
  let momx_5 := U_DG.(ModalState.dg_state_momx_5) in
  let momx_6 := U_DG.(ModalState.dg_state_momx_6) in
  let momx_7 := U_DG.(ModalState.dg_state_momx_7) in
  let momx_8 := U_DG.(ModalState.dg_state_momx_8) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momy_3 := U_DG.(ModalState.dg_state_momy_3) in
  let momy_4 := U_DG.(ModalState.dg_state_momy_4) in
  let momy_5 := U_DG.(ModalState.dg_state_momy_5) in
  let momy_6 := U_DG.(ModalState.dg_state_momy_6) in
  let momy_7 := U_DG.(ModalState.dg_state_momy_7) in
  let momy_8 := U_DG.(ModalState.dg_state_momy_8) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let momz_3 := U_DG.(ModalState.dg_state_momz_3) in
  let momz_4 := U_DG.(ModalState.dg_state_momz_4) in
  let momz_5 := U_DG.(ModalState.dg_state_momz_5) in
  let momz_6 := U_DG.(ModalState.dg_state_momz_6) in
  let momz_7 := U_DG.(ModalState.dg_state_momz_7) in
  let momz_8 := U_DG.(ModalState.dg_state_momz_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let energy_3 := U_DG.(ModalState.dg_state_energy_3) in
  let energy_4 := U_DG.(ModalState.dg_state_energy_4) in
  let energy_5 := U_DG.(ModalState.dg_state_energy_5) in
  let energy_6 := U_DG.(ModalState.dg_state_energy_6) in
  let energy_7 := U_DG.(ModalState.dg_state_energy_7) in
  let energy_8 := U_DG.(ModalState.dg_state_energy_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let expr1 := (5 / 9) in
  let expr2 := (1 * 1 * momx_0) in
  let expr3 := (sqrt (3 / 5)) in
  let expr4 := (-(expr3)) in
  let expr5 := (expr4 * 1 * momx_1) in
  let expr6 := ((1 / 2 : R) * ((3 * expr4 * expr4) - 1)) in
  let expr7 := (expr6 * 1 * momx_2) in
  let expr8 := (1 * expr4 * momx_3) in
  let expr9 := (1 * expr6 * momx_6) in
  let expr10 := (expr2 + expr5 + expr7 + expr8 + (expr4 * expr4 * momx_4) + (expr6 * expr4 * momx_5) + expr9 + (expr4 *
    expr6 * momx_7) + (expr6 * expr6 * momx_8)) in
  let expr11 := (8 / 9) in
  let expr12 := (1 * 0 * momx_3) in
  let expr13 := ((1 / 2 : R) * ((3 * 0 * 0) - 1)) in
  let expr14 := (1 * expr13 * momx_6) in
  let expr15 := (expr2 + expr5 + expr7 + expr12 + (expr4 * 0 * momx_4) + (expr6 * 0 * momx_5) + expr14 + (expr4 * expr13
    * momx_7) + (expr6 * expr13 * momx_8)) in
  let expr16 := (1 * expr3 * momx_3) in
  let expr17 := ((1 / 2 : R) * ((3 * expr3 * expr3) - 1)) in
  let expr18 := (1 * expr17 * momx_6) in
  let expr19 := (expr2 + expr5 + expr7 + expr16 + (expr4 * expr3 * momx_4) + (expr6 * expr3 * momx_5) + expr18 + (expr4
    * expr17 * momx_7) + (expr6 * expr17 * momx_8)) in
  let expr20 := (0 * 1 * momx_1) in
  let expr21 := (expr13 * 1 * momx_2) in
  let expr22 := (expr2 + expr20 + expr21 + expr8 + (0 * expr4 * momx_4) + (expr13 * expr4 * momx_5) + expr9 + (0 * expr6
    * momx_7) + (expr13 * expr6 * momx_8)) in
  let expr23 := (expr2 + expr20 + expr21 + expr12 + (0 * 0 * momx_4) + (expr13 * 0 * momx_5) + expr14 + (0 * expr13 *
    momx_7) + (expr13 * expr13 * momx_8)) in
  let expr24 := (expr2 + expr20 + expr21 + expr16 + (0 * expr3 * momx_4) + (expr13 * expr3 * momx_5) + expr18 + (0 *
    expr17 * momx_7) + (expr13 * expr17 * momx_8)) in
  let expr25 := (expr3 * 1 * momx_1) in
  let expr26 := (expr17 * 1 * momx_2) in
  let expr27 := (expr2 + expr25 + expr26 + expr8 + (expr3 * expr4 * momx_4) + (expr17 * expr4 * momx_5) + expr9 + (expr3
    * expr6 * momx_7) + (expr17 * expr6 * momx_8)) in
  let expr28 := (expr2 + expr25 + expr26 + expr12 + (expr3 * 0 * momx_4) + (expr17 * 0 * momx_5) + expr14 + (expr3 *
    expr13 * momx_7) + (expr17 * expr13 * momx_8)) in
  let expr29 := (expr2 + expr25 + expr26 + expr16 + (expr3 * expr3 * momx_4) + (expr17 * expr3 * momx_5) + expr18 +
    (expr3 * expr17 * momx_7) + (expr17 * expr17 * momx_8)) in
  let expr30 := (1 * 1 * rho_0) in
  let expr31 := (expr4 * 1 * rho_1) in
  let expr32 := (expr6 * 1 * rho_2) in
  let expr33 := (1 * expr4 * rho_3) in
  let expr34 := (1 * expr6 * rho_6) in
  let expr35 := (expr30 + expr31 + expr32 + expr33 + (expr4 * expr4 * rho_4) + (expr6 * expr4 * rho_5) + expr34 + (expr4
    * expr6 * rho_7) + (expr6 * expr6 * rho_8)) in
  let expr36 := ((expr10 * expr10) / expr35) in
  let expr37 := (gas_gamma - 1) in
  let expr38 := (1 * 1 * energy_0) in
  let expr39 := (expr4 * 1 * energy_1) in
  let expr40 := (expr6 * 1 * energy_2) in
  let expr41 := (1 * expr4 * energy_3) in
  let expr42 := (1 * expr6 * energy_6) in
  let expr43 := (expr38 + expr39 + expr40 + expr41 + (expr4 * expr4 * energy_4) + (expr6 * expr4 * energy_5) + expr42 +
    (expr4 * expr6 * energy_7) + (expr6 * expr6 * energy_8)) in
  let expr44 := (1 * 1 * momy_0) in
  let expr45 := (expr4 * 1 * momy_1) in
  let expr46 := (expr6 * 1 * momy_2) in
  let expr47 := (1 * expr4 * momy_3) in
  let expr48 := (1 * expr6 * momy_6) in
  let expr49 := (expr44 + expr45 + expr46 + expr47 + (expr4 * expr4 * momy_4) + (expr6 * expr4 * momy_5) + expr48 +
    (expr4 * expr6 * momy_7) + (expr6 * expr6 * momy_8)) in
  let expr50 := ((expr49 * expr49) / expr35) in
  let expr51 := (1 * 1 * momz_0) in
  let expr52 := (expr4 * 1 * momz_1) in
  let expr53 := (expr6 * 1 * momz_2) in
  let expr54 := (1 * expr4 * momz_3) in
  let expr55 := (1 * expr6 * momz_6) in
  let expr56 := (expr51 + expr52 + expr53 + expr54 + (expr4 * expr4 * momz_4) + (expr6 * expr4 * momz_5) + expr55 +
    (expr4 * expr6 * momz_7) + (expr6 * expr6 * momz_8)) in
  let expr57 := (1 * 1 * Bx_0) in
  let expr58 := (expr4 * 1 * Bx_1) in
  let expr59 := (expr6 * 1 * Bx_2) in
  let expr60 := (1 * expr4 * Bx_3) in
  let expr61 := (1 * expr6 * Bx_6) in
  let expr62 := (expr57 + expr58 + expr59 + expr60 + (expr4 * expr4 * Bx_4) + (expr6 * expr4 * Bx_5) + expr61 + (expr4 *
    expr6 * Bx_7) + (expr6 * expr6 * Bx_8)) in
  let expr63 := (expr62 * expr62) in
  let expr64 := (1 * 1 * By_0) in
  let expr65 := (expr4 * 1 * By_1) in
  let expr66 := (expr6 * 1 * By_2) in
  let expr67 := (1 * expr4 * By_3) in
  let expr68 := (1 * expr6 * By_6) in
  let expr69 := (expr64 + expr65 + expr66 + expr67 + (expr4 * expr4 * By_4) + (expr6 * expr4 * By_5) + expr68 + (expr4 *
    expr6 * By_7) + (expr6 * expr6 * By_8)) in
  let expr70 := (expr69 * expr69) in
  let expr71 := (1 * 1 * Bz_0) in
  let expr72 := (expr4 * 1 * Bz_1) in
  let expr73 := (expr6 * 1 * Bz_2) in
  let expr74 := (1 * expr4 * Bz_3) in
  let expr75 := (1 * expr6 * Bz_6) in
  let expr76 := (expr71 + expr72 + expr73 + expr74 + (expr4 * expr4 * Bz_4) + (expr6 * expr4 * Bz_5) + expr75 + (expr4 *
    expr6 * Bz_7) + (expr6 * expr6 * Bz_8)) in
  let expr77 := ((1 / 2 : R) * (expr63 + expr70 + (expr76 * expr76))) in
  let expr78 := ((expr37 * (expr43 - (((1 / 2 : R) * (expr36 + expr50 + ((expr56 * expr56) / expr35))) + expr77))) +
    expr77) in
  let expr79 := ((expr36 + expr78) - expr63) in
  let expr80 := (1 * 0 * rho_3) in
  let expr81 := (1 * expr13 * rho_6) in
  let expr82 := (expr30 + expr31 + expr32 + expr80 + (expr4 * 0 * rho_4) + (expr6 * 0 * rho_5) + expr81 + (expr4 *
    expr13 * rho_7) + (expr6 * expr13 * rho_8)) in
  let expr83 := ((expr15 * expr15) / expr82) in
  let expr84 := (1 * 0 * energy_3) in
  let expr85 := (1 * expr13 * energy_6) in
  let expr86 := (expr38 + expr39 + expr40 + expr84 + (expr4 * 0 * energy_4) + (expr6 * 0 * energy_5) + expr85 + (expr4 *
    expr13 * energy_7) + (expr6 * expr13 * energy_8)) in
  let expr87 := (1 * 0 * momy_3) in
  let expr88 := (1 * expr13 * momy_6) in
  let expr89 := (expr44 + expr45 + expr46 + expr87 + (expr4 * 0 * momy_4) + (expr6 * 0 * momy_5) + expr88 + (expr4 *
    expr13 * momy_7) + (expr6 * expr13 * momy_8)) in
  let expr90 := ((expr89 * expr89) / expr82) in
  let expr91 := (1 * 0 * momz_3) in
  let expr92 := (1 * expr13 * momz_6) in
  let expr93 := (expr51 + expr52 + expr53 + expr91 + (expr4 * 0 * momz_4) + (expr6 * 0 * momz_5) + expr92 + (expr4 *
    expr13 * momz_7) + (expr6 * expr13 * momz_8)) in
  let expr94 := (1 * 0 * Bx_3) in
  let expr95 := (1 * expr13 * Bx_6) in
  let expr96 := (expr57 + expr58 + expr59 + expr94 + (expr4 * 0 * Bx_4) + (expr6 * 0 * Bx_5) + expr95 + (expr4 * expr13
    * Bx_7) + (expr6 * expr13 * Bx_8)) in
  let expr97 := (expr96 * expr96) in
  let expr98 := (1 * 0 * By_3) in
  let expr99 := (1 * expr13 * By_6) in
  let expr100 := (expr64 + expr65 + expr66 + expr98 + (expr4 * 0 * By_4) + (expr6 * 0 * By_5) + expr99 + (expr4 * expr13
    * By_7) + (expr6 * expr13 * By_8)) in
  let expr101 := (expr100 * expr100) in
  let expr102 := (1 * 0 * Bz_3) in
  let expr103 := (1 * expr13 * Bz_6) in
  let expr104 := (expr71 + expr72 + expr73 + expr102 + (expr4 * 0 * Bz_4) + (expr6 * 0 * Bz_5) + expr103 + (expr4 *
    expr13 * Bz_7) + (expr6 * expr13 * Bz_8)) in
  let expr105 := ((1 / 2 : R) * (expr97 + expr101 + (expr104 * expr104))) in
  let expr106 := ((expr37 * (expr86 - (((1 / 2 : R) * (expr83 + expr90 + ((expr93 * expr93) / expr82))) + expr105))) +
    expr105) in
  let expr107 := ((expr83 + expr106) - expr97) in
  let expr108 := (1 * expr3 * rho_3) in
  let expr109 := (1 * expr17 * rho_6) in
  let expr110 := (expr30 + expr31 + expr32 + expr108 + (expr4 * expr3 * rho_4) + (expr6 * expr3 * rho_5) + expr109 +
    (expr4 * expr17 * rho_7) + (expr6 * expr17 * rho_8)) in
  let expr111 := ((expr19 * expr19) / expr110) in
  let expr112 := (1 * expr3 * energy_3) in
  let expr113 := (1 * expr17 * energy_6) in
  let expr114 := (expr38 + expr39 + expr40 + expr112 + (expr4 * expr3 * energy_4) + (expr6 * expr3 * energy_5) + expr113
    + (expr4 * expr17 * energy_7) + (expr6 * expr17 * energy_8)) in
  let expr115 := (1 * expr3 * momy_3) in
  let expr116 := (1 * expr17 * momy_6) in
  let expr117 := (expr44 + expr45 + expr46 + expr115 + (expr4 * expr3 * momy_4) + (expr6 * expr3 * momy_5) + expr116 +
    (expr4 * expr17 * momy_7) + (expr6 * expr17 * momy_8)) in
  let expr118 := ((expr117 * expr117) / expr110) in
  let expr119 := (1 * expr3 * momz_3) in
  let expr120 := (1 * expr17 * momz_6) in
  let expr121 := (expr51 + expr52 + expr53 + expr119 + (expr4 * expr3 * momz_4) + (expr6 * expr3 * momz_5) + expr120 +
    (expr4 * expr17 * momz_7) + (expr6 * expr17 * momz_8)) in
  let expr122 := (1 * expr3 * Bx_3) in
  let expr123 := (1 * expr17 * Bx_6) in
  let expr124 := (expr57 + expr58 + expr59 + expr122 + (expr4 * expr3 * Bx_4) + (expr6 * expr3 * Bx_5) + expr123 +
    (expr4 * expr17 * Bx_7) + (expr6 * expr17 * Bx_8)) in
  let expr125 := (expr124 * expr124) in
  let expr126 := (1 * expr3 * By_3) in
  let expr127 := (1 * expr17 * By_6) in
  let expr128 := (expr64 + expr65 + expr66 + expr126 + (expr4 * expr3 * By_4) + (expr6 * expr3 * By_5) + expr127 +
    (expr4 * expr17 * By_7) + (expr6 * expr17 * By_8)) in
  let expr129 := (expr128 * expr128) in
  let expr130 := (1 * expr3 * Bz_3) in
  let expr131 := (1 * expr17 * Bz_6) in
  let expr132 := (expr71 + expr72 + expr73 + expr130 + (expr4 * expr3 * Bz_4) + (expr6 * expr3 * Bz_5) + expr131 +
    (expr4 * expr17 * Bz_7) + (expr6 * expr17 * Bz_8)) in
  let expr133 := ((1 / 2 : R) * (expr125 + expr129 + (expr132 * expr132))) in
  let expr134 := ((expr37 * (expr114 - (((1 / 2 : R) * (expr111 + expr118 + ((expr121 * expr121) / expr110))) +
    expr133))) + expr133) in
  let expr135 := ((expr111 + expr134) - expr125) in
  let expr136 := (0 * 1 * rho_1) in
  let expr137 := (expr13 * 1 * rho_2) in
  let expr138 := (expr30 + expr136 + expr137 + expr33 + (0 * expr4 * rho_4) + (expr13 * expr4 * rho_5) + expr34 + (0 *
    expr6 * rho_7) + (expr13 * expr6 * rho_8)) in
  let expr139 := ((expr22 * expr22) / expr138) in
  let expr140 := (0 * 1 * energy_1) in
  let expr141 := (expr13 * 1 * energy_2) in
  let expr142 := (expr38 + expr140 + expr141 + expr41 + (0 * expr4 * energy_4) + (expr13 * expr4 * energy_5) + expr42 +
    (0 * expr6 * energy_7) + (expr13 * expr6 * energy_8)) in
  let expr143 := (0 * 1 * momy_1) in
  let expr144 := (expr13 * 1 * momy_2) in
  let expr145 := (expr44 + expr143 + expr144 + expr47 + (0 * expr4 * momy_4) + (expr13 * expr4 * momy_5) + expr48 + (0 *
    expr6 * momy_7) + (expr13 * expr6 * momy_8)) in
  let expr146 := ((expr145 * expr145) / expr138) in
  let expr147 := (0 * 1 * momz_1) in
  let expr148 := (expr13 * 1 * momz_2) in
  let expr149 := (expr51 + expr147 + expr148 + expr54 + (0 * expr4 * momz_4) + (expr13 * expr4 * momz_5) + expr55 + (0 *
    expr6 * momz_7) + (expr13 * expr6 * momz_8)) in
  let expr150 := (0 * 1 * Bx_1) in
  let expr151 := (expr13 * 1 * Bx_2) in
  let expr152 := (expr57 + expr150 + expr151 + expr60 + (0 * expr4 * Bx_4) + (expr13 * expr4 * Bx_5) + expr61 + (0 *
    expr6 * Bx_7) + (expr13 * expr6 * Bx_8)) in
  let expr153 := (expr152 * expr152) in
  let expr154 := (0 * 1 * By_1) in
  let expr155 := (expr13 * 1 * By_2) in
  let expr156 := (expr64 + expr154 + expr155 + expr67 + (0 * expr4 * By_4) + (expr13 * expr4 * By_5) + expr68 + (0 *
    expr6 * By_7) + (expr13 * expr6 * By_8)) in
  let expr157 := (expr156 * expr156) in
  let expr158 := (0 * 1 * Bz_1) in
  let expr159 := (expr13 * 1 * Bz_2) in
  let expr160 := (expr71 + expr158 + expr159 + expr74 + (0 * expr4 * Bz_4) + (expr13 * expr4 * Bz_5) + expr75 + (0 *
    expr6 * Bz_7) + (expr13 * expr6 * Bz_8)) in
  let expr161 := ((1 / 2 : R) * (expr153 + expr157 + (expr160 * expr160))) in
  let expr162 := ((expr37 * (expr142 - (((1 / 2 : R) * (expr139 + expr146 + ((expr149 * expr149) / expr138))) +
    expr161))) + expr161) in
  let expr163 := ((expr139 + expr162) - expr153) in
  let expr164 := (expr30 + expr136 + expr137 + expr80 + (0 * 0 * rho_4) + (expr13 * 0 * rho_5) + expr81 + (0 * expr13 *
    rho_7) + (expr13 * expr13 * rho_8)) in
  let expr165 := ((expr23 * expr23) / expr164) in
  let expr166 := (expr38 + expr140 + expr141 + expr84 + (0 * 0 * energy_4) + (expr13 * 0 * energy_5) + expr85 + (0 *
    expr13 * energy_7) + (expr13 * expr13 * energy_8)) in
  let expr167 := (expr44 + expr143 + expr144 + expr87 + (0 * 0 * momy_4) + (expr13 * 0 * momy_5) + expr88 + (0 * expr13
    * momy_7) + (expr13 * expr13 * momy_8)) in
  let expr168 := ((expr167 * expr167) / expr164) in
  let expr169 := (expr51 + expr147 + expr148 + expr91 + (0 * 0 * momz_4) + (expr13 * 0 * momz_5) + expr92 + (0 * expr13
    * momz_7) + (expr13 * expr13 * momz_8)) in
  let expr170 := (expr57 + expr150 + expr151 + expr94 + (0 * 0 * Bx_4) + (expr13 * 0 * Bx_5) + expr95 + (0 * expr13 *
    Bx_7) + (expr13 * expr13 * Bx_8)) in
  let expr171 := (expr170 * expr170) in
  let expr172 := (expr64 + expr154 + expr155 + expr98 + (0 * 0 * By_4) + (expr13 * 0 * By_5) + expr99 + (0 * expr13 *
    By_7) + (expr13 * expr13 * By_8)) in
  let expr173 := (expr172 * expr172) in
  let expr174 := (expr71 + expr158 + expr159 + expr102 + (0 * 0 * Bz_4) + (expr13 * 0 * Bz_5) + expr103 + (0 * expr13 *
    Bz_7) + (expr13 * expr13 * Bz_8)) in
  let expr175 := ((1 / 2 : R) * (expr171 + expr173 + (expr174 * expr174))) in
  let expr176 := ((expr37 * (expr166 - (((1 / 2 : R) * (expr165 + expr168 + ((expr169 * expr169) / expr164))) +
    expr175))) + expr175) in
  let expr177 := ((expr165 + expr176) - expr171) in
  let expr178 := (expr30 + expr136 + expr137 + expr108 + (0 * expr3 * rho_4) + (expr13 * expr3 * rho_5) + expr109 + (0 *
    expr17 * rho_7) + (expr13 * expr17 * rho_8)) in
  let expr179 := ((expr24 * expr24) / expr178) in
  let expr180 := (expr38 + expr140 + expr141 + expr112 + (0 * expr3 * energy_4) + (expr13 * expr3 * energy_5) + expr113
    + (0 * expr17 * energy_7) + (expr13 * expr17 * energy_8)) in
  let expr181 := (expr44 + expr143 + expr144 + expr115 + (0 * expr3 * momy_4) + (expr13 * expr3 * momy_5) + expr116 + (0
    * expr17 * momy_7) + (expr13 * expr17 * momy_8)) in
  let expr182 := ((expr181 * expr181) / expr178) in
  let expr183 := (expr51 + expr147 + expr148 + expr119 + (0 * expr3 * momz_4) + (expr13 * expr3 * momz_5) + expr120 + (0
    * expr17 * momz_7) + (expr13 * expr17 * momz_8)) in
  let expr184 := (expr57 + expr150 + expr151 + expr122 + (0 * expr3 * Bx_4) + (expr13 * expr3 * Bx_5) + expr123 + (0 *
    expr17 * Bx_7) + (expr13 * expr17 * Bx_8)) in
  let expr185 := (expr184 * expr184) in
  let expr186 := (expr64 + expr154 + expr155 + expr126 + (0 * expr3 * By_4) + (expr13 * expr3 * By_5) + expr127 + (0 *
    expr17 * By_7) + (expr13 * expr17 * By_8)) in
  let expr187 := (expr186 * expr186) in
  let expr188 := (expr71 + expr158 + expr159 + expr130 + (0 * expr3 * Bz_4) + (expr13 * expr3 * Bz_5) + expr131 + (0 *
    expr17 * Bz_7) + (expr13 * expr17 * Bz_8)) in
  let expr189 := ((1 / 2 : R) * (expr185 + expr187 + (expr188 * expr188))) in
  let expr190 := ((expr37 * (expr180 - (((1 / 2 : R) * (expr179 + expr182 + ((expr183 * expr183) / expr178))) +
    expr189))) + expr189) in
  let expr191 := ((expr179 + expr190) - expr185) in
  let expr192 := (expr3 * 1 * rho_1) in
  let expr193 := (expr17 * 1 * rho_2) in
  let expr194 := (expr30 + expr192 + expr193 + expr33 + (expr3 * expr4 * rho_4) + (expr17 * expr4 * rho_5) + expr34 +
    (expr3 * expr6 * rho_7) + (expr17 * expr6 * rho_8)) in
  let expr195 := ((expr27 * expr27) / expr194) in
  let expr196 := (expr3 * 1 * energy_1) in
  let expr197 := (expr17 * 1 * energy_2) in
  let expr198 := (expr38 + expr196 + expr197 + expr41 + (expr3 * expr4 * energy_4) + (expr17 * expr4 * energy_5) +
    expr42 + (expr3 * expr6 * energy_7) + (expr17 * expr6 * energy_8)) in
  let expr199 := (expr3 * 1 * momy_1) in
  let expr200 := (expr17 * 1 * momy_2) in
  let expr201 := (expr44 + expr199 + expr200 + expr47 + (expr3 * expr4 * momy_4) + (expr17 * expr4 * momy_5) + expr48 +
    (expr3 * expr6 * momy_7) + (expr17 * expr6 * momy_8)) in
  let expr202 := ((expr201 * expr201) / expr194) in
  let expr203 := (expr3 * 1 * momz_1) in
  let expr204 := (expr17 * 1 * momz_2) in
  let expr205 := (expr51 + expr203 + expr204 + expr54 + (expr3 * expr4 * momz_4) + (expr17 * expr4 * momz_5) + expr55 +
    (expr3 * expr6 * momz_7) + (expr17 * expr6 * momz_8)) in
  let expr206 := (expr3 * 1 * Bx_1) in
  let expr207 := (expr17 * 1 * Bx_2) in
  let expr208 := (expr57 + expr206 + expr207 + expr60 + (expr3 * expr4 * Bx_4) + (expr17 * expr4 * Bx_5) + expr61 +
    (expr3 * expr6 * Bx_7) + (expr17 * expr6 * Bx_8)) in
  let expr209 := (expr208 * expr208) in
  let expr210 := (expr3 * 1 * By_1) in
  let expr211 := (expr17 * 1 * By_2) in
  let expr212 := (expr64 + expr210 + expr211 + expr67 + (expr3 * expr4 * By_4) + (expr17 * expr4 * By_5) + expr68 +
    (expr3 * expr6 * By_7) + (expr17 * expr6 * By_8)) in
  let expr213 := (expr212 * expr212) in
  let expr214 := (expr3 * 1 * Bz_1) in
  let expr215 := (expr17 * 1 * Bz_2) in
  let expr216 := (expr71 + expr214 + expr215 + expr74 + (expr3 * expr4 * Bz_4) + (expr17 * expr4 * Bz_5) + expr75 +
    (expr3 * expr6 * Bz_7) + (expr17 * expr6 * Bz_8)) in
  let expr217 := ((1 / 2 : R) * (expr209 + expr213 + (expr216 * expr216))) in
  let expr218 := ((expr37 * (expr198 - (((1 / 2 : R) * (expr195 + expr202 + ((expr205 * expr205) / expr194))) +
    expr217))) + expr217) in
  let expr219 := ((expr195 + expr218) - expr209) in
  let expr220 := (expr30 + expr192 + expr193 + expr80 + (expr3 * 0 * rho_4) + (expr17 * 0 * rho_5) + expr81 + (expr3 *
    expr13 * rho_7) + (expr17 * expr13 * rho_8)) in
  let expr221 := ((expr28 * expr28) / expr220) in
  let expr222 := (expr38 + expr196 + expr197 + expr84 + (expr3 * 0 * energy_4) + (expr17 * 0 * energy_5) + expr85 +
    (expr3 * expr13 * energy_7) + (expr17 * expr13 * energy_8)) in
  let expr223 := (expr44 + expr199 + expr200 + expr87 + (expr3 * 0 * momy_4) + (expr17 * 0 * momy_5) + expr88 + (expr3 *
    expr13 * momy_7) + (expr17 * expr13 * momy_8)) in
  let expr224 := ((expr223 * expr223) / expr220) in
  let expr225 := (expr51 + expr203 + expr204 + expr91 + (expr3 * 0 * momz_4) + (expr17 * 0 * momz_5) + expr92 + (expr3 *
    expr13 * momz_7) + (expr17 * expr13 * momz_8)) in
  let expr226 := (expr57 + expr206 + expr207 + expr94 + (expr3 * 0 * Bx_4) + (expr17 * 0 * Bx_5) + expr95 + (expr3 *
    expr13 * Bx_7) + (expr17 * expr13 * Bx_8)) in
  let expr227 := (expr226 * expr226) in
  let expr228 := (expr64 + expr210 + expr211 + expr98 + (expr3 * 0 * By_4) + (expr17 * 0 * By_5) + expr99 + (expr3 *
    expr13 * By_7) + (expr17 * expr13 * By_8)) in
  let expr229 := (expr228 * expr228) in
  let expr230 := (expr71 + expr214 + expr215 + expr102 + (expr3 * 0 * Bz_4) + (expr17 * 0 * Bz_5) + expr103 + (expr3 *
    expr13 * Bz_7) + (expr17 * expr13 * Bz_8)) in
  let expr231 := ((1 / 2 : R) * (expr227 + expr229 + (expr230 * expr230))) in
  let expr232 := ((expr37 * (expr222 - (((1 / 2 : R) * (expr221 + expr224 + ((expr225 * expr225) / expr220))) +
    expr231))) + expr231) in
  let expr233 := ((expr221 + expr232) - expr227) in
  let expr234 := (expr30 + expr192 + expr193 + expr108 + (expr3 * expr3 * rho_4) + (expr17 * expr3 * rho_5) + expr109 +
    (expr3 * expr17 * rho_7) + (expr17 * expr17 * rho_8)) in
  let expr235 := ((expr29 * expr29) / expr234) in
  let expr236 := (expr38 + expr196 + expr197 + expr112 + (expr3 * expr3 * energy_4) + (expr17 * expr3 * energy_5) +
    expr113 + (expr3 * expr17 * energy_7) + (expr17 * expr17 * energy_8)) in
  let expr237 := (expr44 + expr199 + expr200 + expr115 + (expr3 * expr3 * momy_4) + (expr17 * expr3 * momy_5) + expr116
    + (expr3 * expr17 * momy_7) + (expr17 * expr17 * momy_8)) in
  let expr238 := ((expr237 * expr237) / expr234) in
  let expr239 := (expr51 + expr203 + expr204 + expr119 + (expr3 * expr3 * momz_4) + (expr17 * expr3 * momz_5) + expr120
    + (expr3 * expr17 * momz_7) + (expr17 * expr17 * momz_8)) in
  let expr240 := (expr57 + expr206 + expr207 + expr122 + (expr3 * expr3 * Bx_4) + (expr17 * expr3 * Bx_5) + expr123 +
    (expr3 * expr17 * Bx_7) + (expr17 * expr17 * Bx_8)) in
  let expr241 := (expr240 * expr240) in
  let expr242 := (expr64 + expr210 + expr211 + expr126 + (expr3 * expr3 * By_4) + (expr17 * expr3 * By_5) + expr127 +
    (expr3 * expr17 * By_7) + (expr17 * expr17 * By_8)) in
  let expr243 := (expr242 * expr242) in
  let expr244 := (expr71 + expr214 + expr215 + expr130 + (expr3 * expr3 * Bz_4) + (expr17 * expr3 * Bz_5) + expr131 +
    (expr3 * expr17 * Bz_7) + (expr17 * expr17 * Bz_8)) in
  let expr245 := ((1 / 2 : R) * (expr241 + expr243 + (expr244 * expr244))) in
  let expr246 := ((expr37 * (expr236 - (((1 / 2 : R) * (expr235 + expr238 + ((expr239 * expr239) / expr234))) +
    expr245))) + expr245) in
  let expr247 := ((expr235 + expr246) - expr241) in
  let expr248 := (((expr10 * expr49) / expr35) - (expr62 * expr69)) in
  let expr249 := (((expr15 * expr89) / expr82) - (expr96 * expr100)) in
  let expr250 := (((expr19 * expr117) / expr110) - (expr124 * expr128)) in
  let expr251 := (((expr22 * expr145) / expr138) - (expr152 * expr156)) in
  let expr252 := (((expr23 * expr167) / expr164) - (expr170 * expr172)) in
  let expr253 := (((expr24 * expr181) / expr178) - (expr184 * expr186)) in
  let expr254 := (((expr27 * expr201) / expr194) - (expr208 * expr212)) in
  let expr255 := (((expr28 * expr223) / expr220) - (expr226 * expr228)) in
  let expr256 := (((expr29 * expr237) / expr234) - (expr240 * expr242)) in
  let expr257 := (((expr10 * expr56) / expr35) - (expr62 * expr76)) in
  let expr258 := (((expr15 * expr93) / expr82) - (expr96 * expr104)) in
  let expr259 := (((expr19 * expr121) / expr110) - (expr124 * expr132)) in
  let expr260 := (((expr22 * expr149) / expr138) - (expr152 * expr160)) in
  let expr261 := (((expr23 * expr169) / expr164) - (expr170 * expr174)) in
  let expr262 := (((expr24 * expr183) / expr178) - (expr184 * expr188)) in
  let expr263 := (((expr27 * expr205) / expr194) - (expr208 * expr216)) in
  let expr264 := (((expr28 * expr225) / expr220) - (expr226 * expr230)) in
  let expr265 := (((expr29 * expr239) / expr234) - (expr240 * expr244)) in
  let expr266 := (1 * 1 * psi_0) in
  let expr267 := (expr4 * 1 * psi_1) in
  let expr268 := (expr6 * 1 * psi_2) in
  let expr269 := (1 * expr4 * psi_3) in
  let expr270 := (1 * expr6 * psi_6) in
  let expr271 := (expr266 + expr267 + expr268 + expr269 + (expr4 * expr4 * psi_4) + (expr6 * expr4 * psi_5) + expr270 +
    (expr4 * expr6 * psi_7) + (expr6 * expr6 * psi_8)) in
  let expr272 := (1 * 0 * psi_3) in
  let expr273 := (1 * expr13 * psi_6) in
  let expr274 := (expr266 + expr267 + expr268 + expr272 + (expr4 * 0 * psi_4) + (expr6 * 0 * psi_5) + expr273 + (expr4 *
    expr13 * psi_7) + (expr6 * expr13 * psi_8)) in
  let expr275 := (1 * expr3 * psi_3) in
  let expr276 := (1 * expr17 * psi_6) in
  let expr277 := (expr266 + expr267 + expr268 + expr275 + (expr4 * expr3 * psi_4) + (expr6 * expr3 * psi_5) + expr276 +
    (expr4 * expr17 * psi_7) + (expr6 * expr17 * psi_8)) in
  let expr278 := (0 * 1 * psi_1) in
  let expr279 := (expr13 * 1 * psi_2) in
  let expr280 := (expr266 + expr278 + expr279 + expr269 + (0 * expr4 * psi_4) + (expr13 * expr4 * psi_5) + expr270 + (0
    * expr6 * psi_7) + (expr13 * expr6 * psi_8)) in
  let expr281 := (expr266 + expr278 + expr279 + expr272 + (0 * 0 * psi_4) + (expr13 * 0 * psi_5) + expr273 + (0 * expr13
    * psi_7) + (expr13 * expr13 * psi_8)) in
  let expr282 := (expr266 + expr278 + expr279 + expr275 + (0 * expr3 * psi_4) + (expr13 * expr3 * psi_5) + expr276 + (0
    * expr17 * psi_7) + (expr13 * expr17 * psi_8)) in
  let expr283 := (expr3 * 1 * psi_1) in
  let expr284 := (expr17 * 1 * psi_2) in
  let expr285 := (expr266 + expr283 + expr284 + expr269 + (expr3 * expr4 * psi_4) + (expr17 * expr4 * psi_5) + expr270 +
    (expr3 * expr6 * psi_7) + (expr17 * expr6 * psi_8)) in
  let expr286 := (expr266 + expr283 + expr284 + expr272 + (expr3 * 0 * psi_4) + (expr17 * 0 * psi_5) + expr273 + (expr3
    * expr13 * psi_7) + (expr17 * expr13 * psi_8)) in
  let expr287 := (expr266 + expr283 + expr284 + expr275 + (expr3 * expr3 * psi_4) + (expr17 * expr3 * psi_5) + expr276 +
    (expr3 * expr17 * psi_7) + (expr17 * expr17 * psi_8)) in
  let expr288 := ((expr1 * expr1 * 1 * 1 * expr271) + (expr1 * expr11 * 1 * 1 * expr274) + (expr1 * expr1 * 1 * 1 *
    expr277) + (expr11 * expr1 * 1 * 1 * expr280) + (expr11 * expr11 * 1 * 1 * expr281) + (expr11 * expr1 * 1 * 1 *
    expr282) + (expr1 * expr1 * 1 * 1 * expr285) + (expr1 * expr11 * 1 * 1 * expr286) + (expr1 * expr1 * 1 * 1 *
    expr287)) in
  let expr289 := (expr10 / expr35) in
  let expr290 := (expr69 * expr289) in
  let expr291 := (expr49 / expr35) in
  let expr292 := (expr62 * expr291) in
  let expr293 := (expr290 - expr292) in
  let expr294 := (expr15 / expr82) in
  let expr295 := (expr100 * expr294) in
  let expr296 := (expr89 / expr82) in
  let expr297 := (expr96 * expr296) in
  let expr298 := (expr295 - expr297) in
  let expr299 := (expr19 / expr110) in
  let expr300 := (expr128 * expr299) in
  let expr301 := (expr117 / expr110) in
  let expr302 := (expr124 * expr301) in
  let expr303 := (expr300 - expr302) in
  let expr304 := (expr22 / expr138) in
  let expr305 := (expr156 * expr304) in
  let expr306 := (expr145 / expr138) in
  let expr307 := (expr152 * expr306) in
  let expr308 := (expr305 - expr307) in
  let expr309 := (expr23 / expr164) in
  let expr310 := (expr172 * expr309) in
  let expr311 := (expr167 / expr164) in
  let expr312 := (expr170 * expr311) in
  let expr313 := (expr310 - expr312) in
  let expr314 := (expr24 / expr178) in
  let expr315 := (expr186 * expr314) in
  let expr316 := (expr181 / expr178) in
  let expr317 := (expr184 * expr316) in
  let expr318 := (expr315 - expr317) in
  let expr319 := (expr27 / expr194) in
  let expr320 := (expr212 * expr319) in
  let expr321 := (expr201 / expr194) in
  let expr322 := (expr208 * expr321) in
  let expr323 := (expr320 - expr322) in
  let expr324 := (expr28 / expr220) in
  let expr325 := (expr228 * expr324) in
  let expr326 := (expr223 / expr220) in
  let expr327 := (expr226 * expr326) in
  let expr328 := (expr325 - expr327) in
  let expr329 := (expr29 / expr234) in
  let expr330 := (expr242 * expr329) in
  let expr331 := (expr237 / expr234) in
  let expr332 := (expr240 * expr331) in
  let expr333 := (expr330 - expr332) in
  let expr334 := (expr56 / expr35) in
  let expr335 := ((expr76 * expr289) - (expr62 * expr334)) in
  let expr336 := (expr93 / expr82) in
  let expr337 := ((expr104 * expr294) - (expr96 * expr336)) in
  let expr338 := (expr121 / expr110) in
  let expr339 := ((expr132 * expr299) - (expr124 * expr338)) in
  let expr340 := (expr149 / expr138) in
  let expr341 := ((expr160 * expr304) - (expr152 * expr340)) in
  let expr342 := (expr169 / expr164) in
  let expr343 := ((expr174 * expr309) - (expr170 * expr342)) in
  let expr344 := (expr183 / expr178) in
  let expr345 := ((expr188 * expr314) - (expr184 * expr344)) in
  let expr346 := (expr205 / expr194) in
  let expr347 := ((expr216 * expr319) - (expr208 * expr346)) in
  let expr348 := (expr225 / expr220) in
  let expr349 := ((expr230 * expr324) - (expr226 * expr348)) in
  let expr350 := (expr239 / expr234) in
  let expr351 := ((expr244 * expr329) - (expr240 * expr350)) in
  let expr352 := (expr43 + expr78) in
  let expr353 := ((expr62 * expr289) + (expr69 * expr291) + (expr76 * expr334)) in
  let expr354 := ((expr352 * expr289) - (expr62 * expr353)) in
  let expr355 := (expr86 + expr106) in
  let expr356 := ((expr96 * expr294) + (expr100 * expr296) + (expr104 * expr336)) in
  let expr357 := ((expr355 * expr294) - (expr96 * expr356)) in
  let expr358 := (expr114 + expr134) in
  let expr359 := ((expr124 * expr299) + (expr128 * expr301) + (expr132 * expr338)) in
  let expr360 := ((expr358 * expr299) - (expr124 * expr359)) in
  let expr361 := (expr142 + expr162) in
  let expr362 := ((expr152 * expr304) + (expr156 * expr306) + (expr160 * expr340)) in
  let expr363 := ((expr361 * expr304) - (expr152 * expr362)) in
  let expr364 := (expr166 + expr176) in
  let expr365 := ((expr170 * expr309) + (expr172 * expr311) + (expr174 * expr342)) in
  let expr366 := ((expr364 * expr309) - (expr170 * expr365)) in
  let expr367 := (expr180 + expr190) in
  let expr368 := ((expr184 * expr314) + (expr186 * expr316) + (expr188 * expr344)) in
  let expr369 := ((expr367 * expr314) - (expr184 * expr368)) in
  let expr370 := (expr198 + expr218) in
  let expr371 := ((expr208 * expr319) + (expr212 * expr321) + (expr216 * expr346)) in
  let expr372 := ((expr370 * expr319) - (expr208 * expr371)) in
  let expr373 := (expr222 + expr232) in
  let expr374 := ((expr226 * expr324) + (expr228 * expr326) + (expr230 * expr348)) in
  let expr375 := ((expr373 * expr324) - (expr226 * expr374)) in
  let expr376 := (expr236 + expr246) in
  let expr377 := ((expr240 * expr329) + (expr242 * expr331) + (expr244 * expr350)) in
  let expr378 := ((expr376 * expr329) - (expr240 * expr377)) in
  let expr379 := (ch * ch) in
  let expr380 := (expr379 * expr62) in
  let expr381 := (expr379 * expr96) in
  let expr382 := (expr379 * expr124) in
  let expr383 := (expr379 * expr152) in
  let expr384 := (expr379 * expr170) in
  let expr385 := (expr379 * expr184) in
  let expr386 := (expr379 * expr208) in
  let expr387 := (expr379 * expr226) in
  let expr388 := (expr379 * expr240) in
  let expr389 := (3 * expr4) in
  let expr390 := (3 * expr3) in
  let expr391 := (expr1 * expr1 * expr389 * 1 * expr271) in
  let expr392 := (expr1 * expr1 * expr390 * 1 * expr287) in
  let expr393 := (expr1 * expr1 * 1 * expr4 * expr271) in
  let expr394 := (expr1 * expr1 * 1 * expr3 * expr287) in
  let expr395 := (expr1 * expr1 * expr389 * expr4 * expr271) in
  let expr396 := (expr1 * expr1 * expr390 * expr3 * expr287) in
  let expr397 := (expr1 * expr1 * 1 * expr6 * expr271) in
  let expr398 := (expr11 * expr11 * 1 * expr13 * expr281) in
  let expr399 := (expr1 * expr1 * 1 * expr17 * expr287) in
  let expr400 := (expr1 * expr1 * expr389 * expr6 * expr271) in
  let expr401 := (expr1 * expr1 * expr390 * expr17 * expr287) in
  let expr402 := (((expr49 * expr10) / expr35) - (expr69 * expr62)) in
  let expr403 := (((expr89 * expr15) / expr82) - (expr100 * expr96)) in
  let expr404 := (((expr117 * expr19) / expr110) - (expr128 * expr124)) in
  let expr405 := (((expr145 * expr22) / expr138) - (expr156 * expr152)) in
  let expr406 := (((expr167 * expr23) / expr164) - (expr172 * expr170)) in
  let expr407 := (((expr181 * expr24) / expr178) - (expr186 * expr184)) in
  let expr408 := (((expr201 * expr27) / expr194) - (expr212 * expr208)) in
  let expr409 := (((expr223 * expr28) / expr220) - (expr228 * expr226)) in
  let expr410 := (((expr237 * expr29) / expr234) - (expr242 * expr240)) in
  let expr411 := ((expr50 + expr78) - expr70) in
  let expr412 := ((expr90 + expr106) - expr101) in
  let expr413 := ((expr118 + expr134) - expr129) in
  let expr414 := ((expr146 + expr162) - expr157) in
  let expr415 := ((expr168 + expr176) - expr173) in
  let expr416 := ((expr182 + expr190) - expr187) in
  let expr417 := ((expr202 + expr218) - expr213) in
  let expr418 := ((expr224 + expr232) - expr229) in
  let expr419 := ((expr238 + expr246) - expr243) in
  let expr420 := (((expr49 * expr56) / expr35) - (expr69 * expr76)) in
  let expr421 := (((expr89 * expr93) / expr82) - (expr100 * expr104)) in
  let expr422 := (((expr117 * expr121) / expr110) - (expr128 * expr132)) in
  let expr423 := (((expr145 * expr149) / expr138) - (expr156 * expr160)) in
  let expr424 := (((expr167 * expr169) / expr164) - (expr172 * expr174)) in
  let expr425 := (((expr181 * expr183) / expr178) - (expr186 * expr188)) in
  let expr426 := (((expr201 * expr205) / expr194) - (expr212 * expr216)) in
  let expr427 := (((expr223 * expr225) / expr220) - (expr228 * expr230)) in
  let expr428 := (((expr237 * expr239) / expr234) - (expr242 * expr244)) in
  let expr429 := (expr292 - expr290) in
  let expr430 := (expr297 - expr295) in
  let expr431 := (expr302 - expr300) in
  let expr432 := (expr307 - expr305) in
  let expr433 := (expr312 - expr310) in
  let expr434 := (expr317 - expr315) in
  let expr435 := (expr322 - expr320) in
  let expr436 := (expr327 - expr325) in
  let expr437 := (expr332 - expr330) in
  let expr438 := ((expr76 * expr291) - (expr69 * expr334)) in
  let expr439 := ((expr104 * expr296) - (expr100 * expr336)) in
  let expr440 := ((expr132 * expr301) - (expr128 * expr338)) in
  let expr441 := ((expr160 * expr306) - (expr156 * expr340)) in
  let expr442 := ((expr174 * expr311) - (expr172 * expr342)) in
  let expr443 := ((expr188 * expr316) - (expr186 * expr344)) in
  let expr444 := ((expr216 * expr321) - (expr212 * expr346)) in
  let expr445 := ((expr230 * expr326) - (expr228 * expr348)) in
  let expr446 := ((expr244 * expr331) - (expr242 * expr350)) in
  let expr447 := ((expr352 * expr291) - (expr69 * expr353)) in
  let expr448 := ((expr355 * expr296) - (expr100 * expr356)) in
  let expr449 := ((expr358 * expr301) - (expr128 * expr359)) in
  let expr450 := ((expr361 * expr306) - (expr156 * expr362)) in
  let expr451 := ((expr364 * expr311) - (expr172 * expr365)) in
  let expr452 := ((expr367 * expr316) - (expr186 * expr368)) in
  let expr453 := ((expr370 * expr321) - (expr212 * expr371)) in
  let expr454 := ((expr373 * expr326) - (expr228 * expr374)) in
  let expr455 := ((expr376 * expr331) - (expr242 * expr377)) in
  let expr456 := (expr379 * expr69) in
  let expr457 := (expr379 * expr100) in
  let expr458 := (expr379 * expr128) in
  let expr459 := (expr379 * expr156) in
  let expr460 := (expr379 * expr172) in
  let expr461 := (expr379 * expr186) in
  let expr462 := (expr379 * expr212) in
  let expr463 := (expr379 * expr228) in
  let expr464 := (expr379 * expr242) in
  {|
    VolumeIntegral.dg_volume_integral_rho_0 := 0;
    VolumeIntegral.dg_volume_integral_rho_1 := ((expr1 * expr1 * 1 * 1 * expr10) + (expr1 * expr11 * 1 * 1 * expr15) +
      (expr1 * expr1 * 1 * 1 * expr19) + (expr11 * expr1 * 1 * 1 * expr22) + (expr11 * expr11 * 1 * 1 * expr23) +
      (expr11 * expr1 * 1 * 1 * expr24) + (expr1 * expr1 * 1 * 1 * expr27) + (expr1 * expr11 * 1 * 1 * expr28) + (expr1
      * expr1 * 1 * 1 * expr29));
    VolumeIntegral.dg_volume_integral_rho_2 := ((expr1 * expr1 * expr389 * 1 * expr10) + (expr1 * expr11 * expr389 * 1 *
      expr15) + (expr1 * expr1 * expr389 * 1 * expr19) + (expr1 * expr1 * expr390 * 1 * expr27) + (expr1 * expr11 *
      expr390 * 1 * expr28) + (expr1 * expr1 * expr390 * 1 * expr29));
    VolumeIntegral.dg_volume_integral_rho_3 := 0;
    VolumeIntegral.dg_volume_integral_rho_4 := ((expr1 * expr1 * 1 * expr4 * expr10) + (expr1 * expr1 * 1 * expr3 *
      expr19) + (expr11 * expr1 * 1 * expr4 * expr22) + (expr11 * expr1 * 1 * expr3 * expr24) + (expr1 * expr1 * 1 *
      expr4 * expr27) + (expr1 * expr1 * 1 * expr3 * expr29));
    VolumeIntegral.dg_volume_integral_rho_5 := ((expr1 * expr1 * expr389 * expr4 * expr10) + (expr1 * expr1 * expr389 *
      expr3 * expr19) + (expr1 * expr1 * expr390 * expr4 * expr27) + (expr1 * expr1 * expr390 * expr3 * expr29));
    VolumeIntegral.dg_volume_integral_rho_6 := 0;
    VolumeIntegral.dg_volume_integral_rho_7 := ((expr1 * expr1 * 1 * expr6 * expr10) + (expr1 * expr11 * 1 * expr13 *
      expr15) + (expr1 * expr1 * 1 * expr17 * expr19) + (expr11 * expr1 * 1 * expr6 * expr22) + (expr11 * expr11 * 1 *
      expr13 * expr23) + (expr11 * expr1 * 1 * expr17 * expr24) + (expr1 * expr1 * 1 * expr6 * expr27) + (expr1 * expr11
      * 1 * expr13 * expr28) + (expr1 * expr1 * 1 * expr17 * expr29));
    VolumeIntegral.dg_volume_integral_rho_8 := ((expr1 * expr1 * expr389 * expr6 * expr10) + (expr1 * expr11 * expr389 *
      expr13 * expr15) + (expr1 * expr1 * expr389 * expr17 * expr19) + (expr1 * expr1 * expr390 * expr6 * expr27) +
      (expr1 * expr11 * expr390 * expr13 * expr28) + (expr1 * expr1 * expr390 * expr17 * expr29));
    VolumeIntegral.dg_volume_integral_momx_0 := 0;
    VolumeIntegral.dg_volume_integral_momx_1 := ((expr1 * expr1 * 1 * 1 * expr79) + (expr1 * expr11 * 1 * 1 * expr107) +
      (expr1 * expr1 * 1 * 1 * expr135) + (expr11 * expr1 * 1 * 1 * expr163) + (expr11 * expr11 * 1 * 1 * expr177) +
      (expr11 * expr1 * 1 * 1 * expr191) + (expr1 * expr1 * 1 * 1 * expr219) + (expr1 * expr11 * 1 * 1 * expr233) +
      (expr1 * expr1 * 1 * 1 * expr247));
    VolumeIntegral.dg_volume_integral_momx_2 := ((expr1 * expr1 * expr389 * 1 * expr79) + (expr1 * expr11 * expr389 * 1
      * expr107) + (expr1 * expr1 * expr389 * 1 * expr135) + (expr1 * expr1 * expr390 * 1 * expr219) + (expr1 * expr11 *
      expr390 * 1 * expr233) + (expr1 * expr1 * expr390 * 1 * expr247));
    VolumeIntegral.dg_volume_integral_momx_3 := 0;
    VolumeIntegral.dg_volume_integral_momx_4 := ((expr1 * expr1 * 1 * expr4 * expr79) + (expr1 * expr1 * 1 * expr3 *
      expr135) + (expr11 * expr1 * 1 * expr4 * expr163) + (expr11 * expr1 * 1 * expr3 * expr191) + (expr1 * expr1 * 1 *
      expr4 * expr219) + (expr1 * expr1 * 1 * expr3 * expr247));
    VolumeIntegral.dg_volume_integral_momx_5 := ((expr1 * expr1 * expr389 * expr4 * expr79) + (expr1 * expr1 * expr389 *
      expr3 * expr135) + (expr1 * expr1 * expr390 * expr4 * expr219) + (expr1 * expr1 * expr390 * expr3 * expr247));
    VolumeIntegral.dg_volume_integral_momx_6 := 0;
    VolumeIntegral.dg_volume_integral_momx_7 := ((expr1 * expr1 * 1 * expr6 * expr79) + (expr1 * expr11 * 1 * expr13 *
      expr107) + (expr1 * expr1 * 1 * expr17 * expr135) + (expr11 * expr1 * 1 * expr6 * expr163) + (expr11 * expr11 * 1
      * expr13 * expr177) + (expr11 * expr1 * 1 * expr17 * expr191) + (expr1 * expr1 * 1 * expr6 * expr219) + (expr1 *
      expr11 * 1 * expr13 * expr233) + (expr1 * expr1 * 1 * expr17 * expr247));
    VolumeIntegral.dg_volume_integral_momx_8 := ((expr1 * expr1 * expr389 * expr6 * expr79) + (expr1 * expr11 * expr389
      * expr13 * expr107) + (expr1 * expr1 * expr389 * expr17 * expr135) + (expr1 * expr1 * expr390 * expr6 * expr219) +
      (expr1 * expr11 * expr390 * expr13 * expr233) + (expr1 * expr1 * expr390 * expr17 * expr247));
    VolumeIntegral.dg_volume_integral_momy_0 := 0;
    VolumeIntegral.dg_volume_integral_momy_1 := ((expr1 * expr1 * 1 * 1 * expr248) + (expr1 * expr11 * 1 * 1 * expr249)
      + (expr1 * expr1 * 1 * 1 * expr250) + (expr11 * expr1 * 1 * 1 * expr251) + (expr11 * expr11 * 1 * 1 * expr252) +
      (expr11 * expr1 * 1 * 1 * expr253) + (expr1 * expr1 * 1 * 1 * expr254) + (expr1 * expr11 * 1 * 1 * expr255) +
      (expr1 * expr1 * 1 * 1 * expr256));
    VolumeIntegral.dg_volume_integral_momy_2 := ((expr1 * expr1 * expr389 * 1 * expr248) + (expr1 * expr11 * expr389 * 1
      * expr249) + (expr1 * expr1 * expr389 * 1 * expr250) + (expr1 * expr1 * expr390 * 1 * expr254) + (expr1 * expr11 *
      expr390 * 1 * expr255) + (expr1 * expr1 * expr390 * 1 * expr256));
    VolumeIntegral.dg_volume_integral_momy_3 := 0;
    VolumeIntegral.dg_volume_integral_momy_4 := ((expr1 * expr1 * 1 * expr4 * expr248) + (expr1 * expr1 * 1 * expr3 *
      expr250) + (expr11 * expr1 * 1 * expr4 * expr251) + (expr11 * expr1 * 1 * expr3 * expr253) + (expr1 * expr1 * 1 *
      expr4 * expr254) + (expr1 * expr1 * 1 * expr3 * expr256));
    VolumeIntegral.dg_volume_integral_momy_5 := ((expr1 * expr1 * expr389 * expr4 * expr248) + (expr1 * expr1 * expr389
      * expr3 * expr250) + (expr1 * expr1 * expr390 * expr4 * expr254) + (expr1 * expr1 * expr390 * expr3 * expr256));
    VolumeIntegral.dg_volume_integral_momy_6 := 0;
    VolumeIntegral.dg_volume_integral_momy_7 := ((expr1 * expr1 * 1 * expr6 * expr248) + (expr1 * expr11 * 1 * expr13 *
      expr249) + (expr1 * expr1 * 1 * expr17 * expr250) + (expr11 * expr1 * 1 * expr6 * expr251) + (expr11 * expr11 * 1
      * expr13 * expr252) + (expr11 * expr1 * 1 * expr17 * expr253) + (expr1 * expr1 * 1 * expr6 * expr254) + (expr1 *
      expr11 * 1 * expr13 * expr255) + (expr1 * expr1 * 1 * expr17 * expr256));
    VolumeIntegral.dg_volume_integral_momy_8 := ((expr1 * expr1 * expr389 * expr6 * expr248) + (expr1 * expr11 * expr389
      * expr13 * expr249) + (expr1 * expr1 * expr389 * expr17 * expr250) + (expr1 * expr1 * expr390 * expr6 * expr254) +
      (expr1 * expr11 * expr390 * expr13 * expr255) + (expr1 * expr1 * expr390 * expr17 * expr256));
    VolumeIntegral.dg_volume_integral_momz_0 := 0;
    VolumeIntegral.dg_volume_integral_momz_1 := ((expr1 * expr1 * 1 * 1 * expr257) + (expr1 * expr11 * 1 * 1 * expr258)
      + (expr1 * expr1 * 1 * 1 * expr259) + (expr11 * expr1 * 1 * 1 * expr260) + (expr11 * expr11 * 1 * 1 * expr261) +
      (expr11 * expr1 * 1 * 1 * expr262) + (expr1 * expr1 * 1 * 1 * expr263) + (expr1 * expr11 * 1 * 1 * expr264) +
      (expr1 * expr1 * 1 * 1 * expr265));
    VolumeIntegral.dg_volume_integral_momz_2 := ((expr1 * expr1 * expr389 * 1 * expr257) + (expr1 * expr11 * expr389 * 1
      * expr258) + (expr1 * expr1 * expr389 * 1 * expr259) + (expr1 * expr1 * expr390 * 1 * expr263) + (expr1 * expr11 *
      expr390 * 1 * expr264) + (expr1 * expr1 * expr390 * 1 * expr265));
    VolumeIntegral.dg_volume_integral_momz_3 := 0;
    VolumeIntegral.dg_volume_integral_momz_4 := ((expr1 * expr1 * 1 * expr4 * expr257) + (expr1 * expr1 * 1 * expr3 *
      expr259) + (expr11 * expr1 * 1 * expr4 * expr260) + (expr11 * expr1 * 1 * expr3 * expr262) + (expr1 * expr1 * 1 *
      expr4 * expr263) + (expr1 * expr1 * 1 * expr3 * expr265));
    VolumeIntegral.dg_volume_integral_momz_5 := ((expr1 * expr1 * expr389 * expr4 * expr257) + (expr1 * expr1 * expr389
      * expr3 * expr259) + (expr1 * expr1 * expr390 * expr4 * expr263) + (expr1 * expr1 * expr390 * expr3 * expr265));
    VolumeIntegral.dg_volume_integral_momz_6 := 0;
    VolumeIntegral.dg_volume_integral_momz_7 := ((expr1 * expr1 * 1 * expr6 * expr257) + (expr1 * expr11 * 1 * expr13 *
      expr258) + (expr1 * expr1 * 1 * expr17 * expr259) + (expr11 * expr1 * 1 * expr6 * expr260) + (expr11 * expr11 * 1
      * expr13 * expr261) + (expr11 * expr1 * 1 * expr17 * expr262) + (expr1 * expr1 * 1 * expr6 * expr263) + (expr1 *
      expr11 * 1 * expr13 * expr264) + (expr1 * expr1 * 1 * expr17 * expr265));
    VolumeIntegral.dg_volume_integral_momz_8 := ((expr1 * expr1 * expr389 * expr6 * expr257) + (expr1 * expr11 * expr389
      * expr13 * expr258) + (expr1 * expr1 * expr389 * expr17 * expr259) + (expr1 * expr1 * expr390 * expr6 * expr263) +
      (expr1 * expr11 * expr390 * expr13 * expr264) + (expr1 * expr1 * expr390 * expr17 * expr265));
    VolumeIntegral.dg_volume_integral_Bx_0 := 0;
    VolumeIntegral.dg_volume_integral_Bx_1 := expr288;
    VolumeIntegral.dg_volume_integral_Bx_2 := (expr391 + (expr1 * expr11 * expr389 * 1 * expr274) + (expr1 * expr1 *
      expr389 * 1 * expr277) + (expr1 * expr1 * expr390 * 1 * expr285) + (expr1 * expr11 * expr390 * 1 * expr286) +
      expr392);
    VolumeIntegral.dg_volume_integral_Bx_3 := 0;
    VolumeIntegral.dg_volume_integral_Bx_4 := (expr393 + (expr1 * expr1 * 1 * expr3 * expr277) + (expr11 * expr1 * 1 *
      expr4 * expr280) + (expr11 * expr1 * 1 * expr3 * expr282) + (expr1 * expr1 * 1 * expr4 * expr285) + expr394);
    VolumeIntegral.dg_volume_integral_Bx_5 := (expr395 + (expr1 * expr1 * expr389 * expr3 * expr277) + (expr1 * expr1 *
      expr390 * expr4 * expr285) + expr396);
    VolumeIntegral.dg_volume_integral_Bx_6 := 0;
    VolumeIntegral.dg_volume_integral_Bx_7 := (expr397 + (expr1 * expr11 * 1 * expr13 * expr274) + (expr1 * expr1 * 1 *
      expr17 * expr277) + (expr11 * expr1 * 1 * expr6 * expr280) + expr398 + (expr11 * expr1 * 1 * expr17 * expr282) +
      (expr1 * expr1 * 1 * expr6 * expr285) + (expr1 * expr11 * 1 * expr13 * expr286) + expr399);
    VolumeIntegral.dg_volume_integral_Bx_8 := (expr400 + (expr1 * expr11 * expr389 * expr13 * expr274) + (expr1 * expr1
      * expr389 * expr17 * expr277) + (expr1 * expr1 * expr390 * expr6 * expr285) + (expr1 * expr11 * expr390 * expr13 *
      expr286) + expr401);
    VolumeIntegral.dg_volume_integral_By_0 := 0;
    VolumeIntegral.dg_volume_integral_By_1 := ((expr1 * expr1 * 1 * 1 * expr293) + (expr1 * expr11 * 1 * 1 * expr298) +
      (expr1 * expr1 * 1 * 1 * expr303) + (expr11 * expr1 * 1 * 1 * expr308) + (expr11 * expr11 * 1 * 1 * expr313) +
      (expr11 * expr1 * 1 * 1 * expr318) + (expr1 * expr1 * 1 * 1 * expr323) + (expr1 * expr11 * 1 * 1 * expr328) +
      (expr1 * expr1 * 1 * 1 * expr333));
    VolumeIntegral.dg_volume_integral_By_2 := ((expr1 * expr1 * expr389 * 1 * expr293) + (expr1 * expr11 * expr389 * 1 *
      expr298) + (expr1 * expr1 * expr389 * 1 * expr303) + (expr1 * expr1 * expr390 * 1 * expr323) + (expr1 * expr11 *
      expr390 * 1 * expr328) + (expr1 * expr1 * expr390 * 1 * expr333));
    VolumeIntegral.dg_volume_integral_By_3 := 0;
    VolumeIntegral.dg_volume_integral_By_4 := ((expr1 * expr1 * 1 * expr4 * expr293) + (expr1 * expr1 * 1 * expr3 *
      expr303) + (expr11 * expr1 * 1 * expr4 * expr308) + (expr11 * expr1 * 1 * expr3 * expr318) + (expr1 * expr1 * 1 *
      expr4 * expr323) + (expr1 * expr1 * 1 * expr3 * expr333));
    VolumeIntegral.dg_volume_integral_By_5 := ((expr1 * expr1 * expr389 * expr4 * expr293) + (expr1 * expr1 * expr389 *
      expr3 * expr303) + (expr1 * expr1 * expr390 * expr4 * expr323) + (expr1 * expr1 * expr390 * expr3 * expr333));
    VolumeIntegral.dg_volume_integral_By_6 := 0;
    VolumeIntegral.dg_volume_integral_By_7 := ((expr1 * expr1 * 1 * expr6 * expr293) + (expr1 * expr11 * 1 * expr13 *
      expr298) + (expr1 * expr1 * 1 * expr17 * expr303) + (expr11 * expr1 * 1 * expr6 * expr308) + (expr11 * expr11 * 1
      * expr13 * expr313) + (expr11 * expr1 * 1 * expr17 * expr318) + (expr1 * expr1 * 1 * expr6 * expr323) + (expr1 *
      expr11 * 1 * expr13 * expr328) + (expr1 * expr1 * 1 * expr17 * expr333));
    VolumeIntegral.dg_volume_integral_By_8 := ((expr1 * expr1 * expr389 * expr6 * expr293) + (expr1 * expr11 * expr389 *
      expr13 * expr298) + (expr1 * expr1 * expr389 * expr17 * expr303) + (expr1 * expr1 * expr390 * expr6 * expr323) +
      (expr1 * expr11 * expr390 * expr13 * expr328) + (expr1 * expr1 * expr390 * expr17 * expr333));
    VolumeIntegral.dg_volume_integral_Bz_0 := 0;
    VolumeIntegral.dg_volume_integral_Bz_1 := ((expr1 * expr1 * 1 * 1 * expr335) + (expr1 * expr11 * 1 * 1 * expr337) +
      (expr1 * expr1 * 1 * 1 * expr339) + (expr11 * expr1 * 1 * 1 * expr341) + (expr11 * expr11 * 1 * 1 * expr343) +
      (expr11 * expr1 * 1 * 1 * expr345) + (expr1 * expr1 * 1 * 1 * expr347) + (expr1 * expr11 * 1 * 1 * expr349) +
      (expr1 * expr1 * 1 * 1 * expr351));
    VolumeIntegral.dg_volume_integral_Bz_2 := ((expr1 * expr1 * expr389 * 1 * expr335) + (expr1 * expr11 * expr389 * 1 *
      expr337) + (expr1 * expr1 * expr389 * 1 * expr339) + (expr1 * expr1 * expr390 * 1 * expr347) + (expr1 * expr11 *
      expr390 * 1 * expr349) + (expr1 * expr1 * expr390 * 1 * expr351));
    VolumeIntegral.dg_volume_integral_Bz_3 := 0;
    VolumeIntegral.dg_volume_integral_Bz_4 := ((expr1 * expr1 * 1 * expr4 * expr335) + (expr1 * expr1 * 1 * expr3 *
      expr339) + (expr11 * expr1 * 1 * expr4 * expr341) + (expr11 * expr1 * 1 * expr3 * expr345) + (expr1 * expr1 * 1 *
      expr4 * expr347) + (expr1 * expr1 * 1 * expr3 * expr351));
    VolumeIntegral.dg_volume_integral_Bz_5 := ((expr1 * expr1 * expr389 * expr4 * expr335) + (expr1 * expr1 * expr389 *
      expr3 * expr339) + (expr1 * expr1 * expr390 * expr4 * expr347) + (expr1 * expr1 * expr390 * expr3 * expr351));
    VolumeIntegral.dg_volume_integral_Bz_6 := 0;
    VolumeIntegral.dg_volume_integral_Bz_7 := ((expr1 * expr1 * 1 * expr6 * expr335) + (expr1 * expr11 * 1 * expr13 *
      expr337) + (expr1 * expr1 * 1 * expr17 * expr339) + (expr11 * expr1 * 1 * expr6 * expr341) + (expr11 * expr11 * 1
      * expr13 * expr343) + (expr11 * expr1 * 1 * expr17 * expr345) + (expr1 * expr1 * 1 * expr6 * expr347) + (expr1 *
      expr11 * 1 * expr13 * expr349) + (expr1 * expr1 * 1 * expr17 * expr351));
    VolumeIntegral.dg_volume_integral_Bz_8 := ((expr1 * expr1 * expr389 * expr6 * expr335) + (expr1 * expr11 * expr389 *
      expr13 * expr337) + (expr1 * expr1 * expr389 * expr17 * expr339) + (expr1 * expr1 * expr390 * expr6 * expr347) +
      (expr1 * expr11 * expr390 * expr13 * expr349) + (expr1 * expr1 * expr390 * expr17 * expr351));
    VolumeIntegral.dg_volume_integral_energy_0 := 0;
    VolumeIntegral.dg_volume_integral_energy_1 := ((expr1 * expr1 * 1 * 1 * expr354) + (expr1 * expr11 * 1 * 1 *
      expr357) + (expr1 * expr1 * 1 * 1 * expr360) + (expr11 * expr1 * 1 * 1 * expr363) + (expr11 * expr11 * 1 * 1 *
      expr366) + (expr11 * expr1 * 1 * 1 * expr369) + (expr1 * expr1 * 1 * 1 * expr372) + (expr1 * expr11 * 1 * 1 *
      expr375) + (expr1 * expr1 * 1 * 1 * expr378));
    VolumeIntegral.dg_volume_integral_energy_2 := ((expr1 * expr1 * expr389 * 1 * expr354) + (expr1 * expr11 * expr389 *
      1 * expr357) + (expr1 * expr1 * expr389 * 1 * expr360) + (expr1 * expr1 * expr390 * 1 * expr372) + (expr1 * expr11
      * expr390 * 1 * expr375) + (expr1 * expr1 * expr390 * 1 * expr378));
    VolumeIntegral.dg_volume_integral_energy_3 := 0;
    VolumeIntegral.dg_volume_integral_energy_4 := ((expr1 * expr1 * 1 * expr4 * expr354) + (expr1 * expr1 * 1 * expr3 *
      expr360) + (expr11 * expr1 * 1 * expr4 * expr363) + (expr11 * expr1 * 1 * expr3 * expr369) + (expr1 * expr1 * 1 *
      expr4 * expr372) + (expr1 * expr1 * 1 * expr3 * expr378));
    VolumeIntegral.dg_volume_integral_energy_5 := ((expr1 * expr1 * expr389 * expr4 * expr354) + (expr1 * expr1 *
      expr389 * expr3 * expr360) + (expr1 * expr1 * expr390 * expr4 * expr372) + (expr1 * expr1 * expr390 * expr3 *
      expr378));
    VolumeIntegral.dg_volume_integral_energy_6 := 0;
    VolumeIntegral.dg_volume_integral_energy_7 := ((expr1 * expr1 * 1 * expr6 * expr354) + (expr1 * expr11 * 1 * expr13
      * expr357) + (expr1 * expr1 * 1 * expr17 * expr360) + (expr11 * expr1 * 1 * expr6 * expr363) + (expr11 * expr11 *
      1 * expr13 * expr366) + (expr11 * expr1 * 1 * expr17 * expr369) + (expr1 * expr1 * 1 * expr6 * expr372) + (expr1 *
      expr11 * 1 * expr13 * expr375) + (expr1 * expr1 * 1 * expr17 * expr378));
    VolumeIntegral.dg_volume_integral_energy_8 := ((expr1 * expr1 * expr389 * expr6 * expr354) + (expr1 * expr11 *
      expr389 * expr13 * expr357) + (expr1 * expr1 * expr389 * expr17 * expr360) + (expr1 * expr1 * expr390 * expr6 *
      expr372) + (expr1 * expr11 * expr390 * expr13 * expr375) + (expr1 * expr1 * expr390 * expr17 * expr378));
    VolumeIntegral.dg_volume_integral_psi_0 := 0;
    VolumeIntegral.dg_volume_integral_psi_1 := ((expr1 * expr1 * 1 * 1 * expr380) + (expr1 * expr11 * 1 * 1 * expr381) +
      (expr1 * expr1 * 1 * 1 * expr382) + (expr11 * expr1 * 1 * 1 * expr383) + (expr11 * expr11 * 1 * 1 * expr384) +
      (expr11 * expr1 * 1 * 1 * expr385) + (expr1 * expr1 * 1 * 1 * expr386) + (expr1 * expr11 * 1 * 1 * expr387) +
      (expr1 * expr1 * 1 * 1 * expr388));
    VolumeIntegral.dg_volume_integral_psi_2 := ((expr1 * expr1 * expr389 * 1 * expr380) + (expr1 * expr11 * expr389 * 1
      * expr381) + (expr1 * expr1 * expr389 * 1 * expr382) + (expr1 * expr1 * expr390 * 1 * expr386) + (expr1 * expr11 *
      expr390 * 1 * expr387) + (expr1 * expr1 * expr390 * 1 * expr388));
    VolumeIntegral.dg_volume_integral_psi_3 := 0;
    VolumeIntegral.dg_volume_integral_psi_4 := ((expr1 * expr1 * 1 * expr4 * expr380) + (expr1 * expr1 * 1 * expr3 *
      expr382) + (expr11 * expr1 * 1 * expr4 * expr383) + (expr11 * expr1 * 1 * expr3 * expr385) + (expr1 * expr1 * 1 *
      expr4 * expr386) + (expr1 * expr1 * 1 * expr3 * expr388));
    VolumeIntegral.dg_volume_integral_psi_5 := ((expr1 * expr1 * expr389 * expr4 * expr380) + (expr1 * expr1 * expr389 *
      expr3 * expr382) + (expr1 * expr1 * expr390 * expr4 * expr386) + (expr1 * expr1 * expr390 * expr3 * expr388));
    VolumeIntegral.dg_volume_integral_psi_6 := 0;
    VolumeIntegral.dg_volume_integral_psi_7 := ((expr1 * expr1 * 1 * expr6 * expr380) + (expr1 * expr11 * 1 * expr13 *
      expr381) + (expr1 * expr1 * 1 * expr17 * expr382) + (expr11 * expr1 * 1 * expr6 * expr383) + (expr11 * expr11 * 1
      * expr13 * expr384) + (expr11 * expr1 * 1 * expr17 * expr385) + (expr1 * expr1 * 1 * expr6 * expr386) + (expr1 *
      expr11 * 1 * expr13 * expr387) + (expr1 * expr1 * 1 * expr17 * expr388));
    VolumeIntegral.dg_volume_integral_psi_8 := ((expr1 * expr1 * expr389 * expr6 * expr380) + (expr1 * expr11 * expr389
      * expr13 * expr381) + (expr1 * expr1 * expr389 * expr17 * expr382) + (expr1 * expr1 * expr390 * expr6 * expr386) +
      (expr1 * expr11 * expr390 * expr13 * expr387) + (expr1 * expr1 * expr390 * expr17 * expr388));
  |}.

Definition yVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let rho_0 := U_DG.(ModalState.dg_state_rho_0) in
  let rho_1 := U_DG.(ModalState.dg_state_rho_1) in
  let rho_2 := U_DG.(ModalState.dg_state_rho_2) in
  let rho_3 := U_DG.(ModalState.dg_state_rho_3) in
  let rho_4 := U_DG.(ModalState.dg_state_rho_4) in
  let rho_5 := U_DG.(ModalState.dg_state_rho_5) in
  let rho_6 := U_DG.(ModalState.dg_state_rho_6) in
  let rho_7 := U_DG.(ModalState.dg_state_rho_7) in
  let rho_8 := U_DG.(ModalState.dg_state_rho_8) in
  let momx_0 := U_DG.(ModalState.dg_state_momx_0) in
  let momx_1 := U_DG.(ModalState.dg_state_momx_1) in
  let momx_2 := U_DG.(ModalState.dg_state_momx_2) in
  let momx_3 := U_DG.(ModalState.dg_state_momx_3) in
  let momx_4 := U_DG.(ModalState.dg_state_momx_4) in
  let momx_5 := U_DG.(ModalState.dg_state_momx_5) in
  let momx_6 := U_DG.(ModalState.dg_state_momx_6) in
  let momx_7 := U_DG.(ModalState.dg_state_momx_7) in
  let momx_8 := U_DG.(ModalState.dg_state_momx_8) in
  let momy_0 := U_DG.(ModalState.dg_state_momy_0) in
  let momy_1 := U_DG.(ModalState.dg_state_momy_1) in
  let momy_2 := U_DG.(ModalState.dg_state_momy_2) in
  let momy_3 := U_DG.(ModalState.dg_state_momy_3) in
  let momy_4 := U_DG.(ModalState.dg_state_momy_4) in
  let momy_5 := U_DG.(ModalState.dg_state_momy_5) in
  let momy_6 := U_DG.(ModalState.dg_state_momy_6) in
  let momy_7 := U_DG.(ModalState.dg_state_momy_7) in
  let momy_8 := U_DG.(ModalState.dg_state_momy_8) in
  let momz_0 := U_DG.(ModalState.dg_state_momz_0) in
  let momz_1 := U_DG.(ModalState.dg_state_momz_1) in
  let momz_2 := U_DG.(ModalState.dg_state_momz_2) in
  let momz_3 := U_DG.(ModalState.dg_state_momz_3) in
  let momz_4 := U_DG.(ModalState.dg_state_momz_4) in
  let momz_5 := U_DG.(ModalState.dg_state_momz_5) in
  let momz_6 := U_DG.(ModalState.dg_state_momz_6) in
  let momz_7 := U_DG.(ModalState.dg_state_momz_7) in
  let momz_8 := U_DG.(ModalState.dg_state_momz_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let energy_0 := U_DG.(ModalState.dg_state_energy_0) in
  let energy_1 := U_DG.(ModalState.dg_state_energy_1) in
  let energy_2 := U_DG.(ModalState.dg_state_energy_2) in
  let energy_3 := U_DG.(ModalState.dg_state_energy_3) in
  let energy_4 := U_DG.(ModalState.dg_state_energy_4) in
  let energy_5 := U_DG.(ModalState.dg_state_energy_5) in
  let energy_6 := U_DG.(ModalState.dg_state_energy_6) in
  let energy_7 := U_DG.(ModalState.dg_state_energy_7) in
  let energy_8 := U_DG.(ModalState.dg_state_energy_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let gas_gamma := P.(Parameters.gas_gamma) in
  let ch := P.(Parameters.ch) in
  let cp := P.(Parameters.cp) in
  let expr1 := (5 / 9) in
  let expr2 := (1 * 1 * momx_0) in
  let expr3 := (sqrt (3 / 5)) in
  let expr4 := (-(expr3)) in
  let expr5 := (expr4 * 1 * momx_1) in
  let expr6 := ((1 / 2 : R) * ((3 * expr4 * expr4) - 1)) in
  let expr7 := (expr6 * 1 * momx_2) in
  let expr8 := (1 * expr4 * momx_3) in
  let expr9 := (1 * expr6 * momx_6) in
  let expr10 := (expr2 + expr5 + expr7 + expr8 + (expr4 * expr4 * momx_4) + (expr6 * expr4 * momx_5) + expr9 + (expr4 *
    expr6 * momx_7) + (expr6 * expr6 * momx_8)) in
  let expr11 := (8 / 9) in
  let expr12 := (1 * 0 * momx_3) in
  let expr13 := ((1 / 2 : R) * ((3 * 0 * 0) - 1)) in
  let expr14 := (1 * expr13 * momx_6) in
  let expr15 := (expr2 + expr5 + expr7 + expr12 + (expr4 * 0 * momx_4) + (expr6 * 0 * momx_5) + expr14 + (expr4 * expr13
    * momx_7) + (expr6 * expr13 * momx_8)) in
  let expr16 := (1 * expr3 * momx_3) in
  let expr17 := ((1 / 2 : R) * ((3 * expr3 * expr3) - 1)) in
  let expr18 := (1 * expr17 * momx_6) in
  let expr19 := (expr2 + expr5 + expr7 + expr16 + (expr4 * expr3 * momx_4) + (expr6 * expr3 * momx_5) + expr18 + (expr4
    * expr17 * momx_7) + (expr6 * expr17 * momx_8)) in
  let expr20 := (0 * 1 * momx_1) in
  let expr21 := (expr13 * 1 * momx_2) in
  let expr22 := (expr2 + expr20 + expr21 + expr8 + (0 * expr4 * momx_4) + (expr13 * expr4 * momx_5) + expr9 + (0 * expr6
    * momx_7) + (expr13 * expr6 * momx_8)) in
  let expr23 := (expr2 + expr20 + expr21 + expr12 + (0 * 0 * momx_4) + (expr13 * 0 * momx_5) + expr14 + (0 * expr13 *
    momx_7) + (expr13 * expr13 * momx_8)) in
  let expr24 := (expr2 + expr20 + expr21 + expr16 + (0 * expr3 * momx_4) + (expr13 * expr3 * momx_5) + expr18 + (0 *
    expr17 * momx_7) + (expr13 * expr17 * momx_8)) in
  let expr25 := (expr3 * 1 * momx_1) in
  let expr26 := (expr17 * 1 * momx_2) in
  let expr27 := (expr2 + expr25 + expr26 + expr8 + (expr3 * expr4 * momx_4) + (expr17 * expr4 * momx_5) + expr9 + (expr3
    * expr6 * momx_7) + (expr17 * expr6 * momx_8)) in
  let expr28 := (expr2 + expr25 + expr26 + expr12 + (expr3 * 0 * momx_4) + (expr17 * 0 * momx_5) + expr14 + (expr3 *
    expr13 * momx_7) + (expr17 * expr13 * momx_8)) in
  let expr29 := (expr2 + expr25 + expr26 + expr16 + (expr3 * expr3 * momx_4) + (expr17 * expr3 * momx_5) + expr18 +
    (expr3 * expr17 * momx_7) + (expr17 * expr17 * momx_8)) in
  let expr30 := (1 * 1 * rho_0) in
  let expr31 := (expr4 * 1 * rho_1) in
  let expr32 := (expr6 * 1 * rho_2) in
  let expr33 := (1 * expr4 * rho_3) in
  let expr34 := (1 * expr6 * rho_6) in
  let expr35 := (expr30 + expr31 + expr32 + expr33 + (expr4 * expr4 * rho_4) + (expr6 * expr4 * rho_5) + expr34 + (expr4
    * expr6 * rho_7) + (expr6 * expr6 * rho_8)) in
  let expr36 := ((expr10 * expr10) / expr35) in
  let expr37 := (gas_gamma - 1) in
  let expr38 := (1 * 1 * energy_0) in
  let expr39 := (expr4 * 1 * energy_1) in
  let expr40 := (expr6 * 1 * energy_2) in
  let expr41 := (1 * expr4 * energy_3) in
  let expr42 := (1 * expr6 * energy_6) in
  let expr43 := (expr38 + expr39 + expr40 + expr41 + (expr4 * expr4 * energy_4) + (expr6 * expr4 * energy_5) + expr42 +
    (expr4 * expr6 * energy_7) + (expr6 * expr6 * energy_8)) in
  let expr44 := (1 * 1 * momy_0) in
  let expr45 := (expr4 * 1 * momy_1) in
  let expr46 := (expr6 * 1 * momy_2) in
  let expr47 := (1 * expr4 * momy_3) in
  let expr48 := (1 * expr6 * momy_6) in
  let expr49 := (expr44 + expr45 + expr46 + expr47 + (expr4 * expr4 * momy_4) + (expr6 * expr4 * momy_5) + expr48 +
    (expr4 * expr6 * momy_7) + (expr6 * expr6 * momy_8)) in
  let expr50 := ((expr49 * expr49) / expr35) in
  let expr51 := (1 * 1 * momz_0) in
  let expr52 := (expr4 * 1 * momz_1) in
  let expr53 := (expr6 * 1 * momz_2) in
  let expr54 := (1 * expr4 * momz_3) in
  let expr55 := (1 * expr6 * momz_6) in
  let expr56 := (expr51 + expr52 + expr53 + expr54 + (expr4 * expr4 * momz_4) + (expr6 * expr4 * momz_5) + expr55 +
    (expr4 * expr6 * momz_7) + (expr6 * expr6 * momz_8)) in
  let expr57 := (1 * 1 * Bx_0) in
  let expr58 := (expr4 * 1 * Bx_1) in
  let expr59 := (expr6 * 1 * Bx_2) in
  let expr60 := (1 * expr4 * Bx_3) in
  let expr61 := (1 * expr6 * Bx_6) in
  let expr62 := (expr57 + expr58 + expr59 + expr60 + (expr4 * expr4 * Bx_4) + (expr6 * expr4 * Bx_5) + expr61 + (expr4 *
    expr6 * Bx_7) + (expr6 * expr6 * Bx_8)) in
  let expr63 := (expr62 * expr62) in
  let expr64 := (1 * 1 * By_0) in
  let expr65 := (expr4 * 1 * By_1) in
  let expr66 := (expr6 * 1 * By_2) in
  let expr67 := (1 * expr4 * By_3) in
  let expr68 := (1 * expr6 * By_6) in
  let expr69 := (expr64 + expr65 + expr66 + expr67 + (expr4 * expr4 * By_4) + (expr6 * expr4 * By_5) + expr68 + (expr4 *
    expr6 * By_7) + (expr6 * expr6 * By_8)) in
  let expr70 := (expr69 * expr69) in
  let expr71 := (1 * 1 * Bz_0) in
  let expr72 := (expr4 * 1 * Bz_1) in
  let expr73 := (expr6 * 1 * Bz_2) in
  let expr74 := (1 * expr4 * Bz_3) in
  let expr75 := (1 * expr6 * Bz_6) in
  let expr76 := (expr71 + expr72 + expr73 + expr74 + (expr4 * expr4 * Bz_4) + (expr6 * expr4 * Bz_5) + expr75 + (expr4 *
    expr6 * Bz_7) + (expr6 * expr6 * Bz_8)) in
  let expr77 := ((1 / 2 : R) * (expr63 + expr70 + (expr76 * expr76))) in
  let expr78 := ((expr37 * (expr43 - (((1 / 2 : R) * (expr36 + expr50 + ((expr56 * expr56) / expr35))) + expr77))) +
    expr77) in
  let expr79 := ((expr36 + expr78) - expr63) in
  let expr80 := (1 * 0 * rho_3) in
  let expr81 := (1 * expr13 * rho_6) in
  let expr82 := (expr30 + expr31 + expr32 + expr80 + (expr4 * 0 * rho_4) + (expr6 * 0 * rho_5) + expr81 + (expr4 *
    expr13 * rho_7) + (expr6 * expr13 * rho_8)) in
  let expr83 := ((expr15 * expr15) / expr82) in
  let expr84 := (1 * 0 * energy_3) in
  let expr85 := (1 * expr13 * energy_6) in
  let expr86 := (expr38 + expr39 + expr40 + expr84 + (expr4 * 0 * energy_4) + (expr6 * 0 * energy_5) + expr85 + (expr4 *
    expr13 * energy_7) + (expr6 * expr13 * energy_8)) in
  let expr87 := (1 * 0 * momy_3) in
  let expr88 := (1 * expr13 * momy_6) in
  let expr89 := (expr44 + expr45 + expr46 + expr87 + (expr4 * 0 * momy_4) + (expr6 * 0 * momy_5) + expr88 + (expr4 *
    expr13 * momy_7) + (expr6 * expr13 * momy_8)) in
  let expr90 := ((expr89 * expr89) / expr82) in
  let expr91 := (1 * 0 * momz_3) in
  let expr92 := (1 * expr13 * momz_6) in
  let expr93 := (expr51 + expr52 + expr53 + expr91 + (expr4 * 0 * momz_4) + (expr6 * 0 * momz_5) + expr92 + (expr4 *
    expr13 * momz_7) + (expr6 * expr13 * momz_8)) in
  let expr94 := (1 * 0 * Bx_3) in
  let expr95 := (1 * expr13 * Bx_6) in
  let expr96 := (expr57 + expr58 + expr59 + expr94 + (expr4 * 0 * Bx_4) + (expr6 * 0 * Bx_5) + expr95 + (expr4 * expr13
    * Bx_7) + (expr6 * expr13 * Bx_8)) in
  let expr97 := (expr96 * expr96) in
  let expr98 := (1 * 0 * By_3) in
  let expr99 := (1 * expr13 * By_6) in
  let expr100 := (expr64 + expr65 + expr66 + expr98 + (expr4 * 0 * By_4) + (expr6 * 0 * By_5) + expr99 + (expr4 * expr13
    * By_7) + (expr6 * expr13 * By_8)) in
  let expr101 := (expr100 * expr100) in
  let expr102 := (1 * 0 * Bz_3) in
  let expr103 := (1 * expr13 * Bz_6) in
  let expr104 := (expr71 + expr72 + expr73 + expr102 + (expr4 * 0 * Bz_4) + (expr6 * 0 * Bz_5) + expr103 + (expr4 *
    expr13 * Bz_7) + (expr6 * expr13 * Bz_8)) in
  let expr105 := ((1 / 2 : R) * (expr97 + expr101 + (expr104 * expr104))) in
  let expr106 := ((expr37 * (expr86 - (((1 / 2 : R) * (expr83 + expr90 + ((expr93 * expr93) / expr82))) + expr105))) +
    expr105) in
  let expr107 := ((expr83 + expr106) - expr97) in
  let expr108 := (1 * expr3 * rho_3) in
  let expr109 := (1 * expr17 * rho_6) in
  let expr110 := (expr30 + expr31 + expr32 + expr108 + (expr4 * expr3 * rho_4) + (expr6 * expr3 * rho_5) + expr109 +
    (expr4 * expr17 * rho_7) + (expr6 * expr17 * rho_8)) in
  let expr111 := ((expr19 * expr19) / expr110) in
  let expr112 := (1 * expr3 * energy_3) in
  let expr113 := (1 * expr17 * energy_6) in
  let expr114 := (expr38 + expr39 + expr40 + expr112 + (expr4 * expr3 * energy_4) + (expr6 * expr3 * energy_5) + expr113
    + (expr4 * expr17 * energy_7) + (expr6 * expr17 * energy_8)) in
  let expr115 := (1 * expr3 * momy_3) in
  let expr116 := (1 * expr17 * momy_6) in
  let expr117 := (expr44 + expr45 + expr46 + expr115 + (expr4 * expr3 * momy_4) + (expr6 * expr3 * momy_5) + expr116 +
    (expr4 * expr17 * momy_7) + (expr6 * expr17 * momy_8)) in
  let expr118 := ((expr117 * expr117) / expr110) in
  let expr119 := (1 * expr3 * momz_3) in
  let expr120 := (1 * expr17 * momz_6) in
  let expr121 := (expr51 + expr52 + expr53 + expr119 + (expr4 * expr3 * momz_4) + (expr6 * expr3 * momz_5) + expr120 +
    (expr4 * expr17 * momz_7) + (expr6 * expr17 * momz_8)) in
  let expr122 := (1 * expr3 * Bx_3) in
  let expr123 := (1 * expr17 * Bx_6) in
  let expr124 := (expr57 + expr58 + expr59 + expr122 + (expr4 * expr3 * Bx_4) + (expr6 * expr3 * Bx_5) + expr123 +
    (expr4 * expr17 * Bx_7) + (expr6 * expr17 * Bx_8)) in
  let expr125 := (expr124 * expr124) in
  let expr126 := (1 * expr3 * By_3) in
  let expr127 := (1 * expr17 * By_6) in
  let expr128 := (expr64 + expr65 + expr66 + expr126 + (expr4 * expr3 * By_4) + (expr6 * expr3 * By_5) + expr127 +
    (expr4 * expr17 * By_7) + (expr6 * expr17 * By_8)) in
  let expr129 := (expr128 * expr128) in
  let expr130 := (1 * expr3 * Bz_3) in
  let expr131 := (1 * expr17 * Bz_6) in
  let expr132 := (expr71 + expr72 + expr73 + expr130 + (expr4 * expr3 * Bz_4) + (expr6 * expr3 * Bz_5) + expr131 +
    (expr4 * expr17 * Bz_7) + (expr6 * expr17 * Bz_8)) in
  let expr133 := ((1 / 2 : R) * (expr125 + expr129 + (expr132 * expr132))) in
  let expr134 := ((expr37 * (expr114 - (((1 / 2 : R) * (expr111 + expr118 + ((expr121 * expr121) / expr110))) +
    expr133))) + expr133) in
  let expr135 := ((expr111 + expr134) - expr125) in
  let expr136 := (0 * 1 * rho_1) in
  let expr137 := (expr13 * 1 * rho_2) in
  let expr138 := (expr30 + expr136 + expr137 + expr33 + (0 * expr4 * rho_4) + (expr13 * expr4 * rho_5) + expr34 + (0 *
    expr6 * rho_7) + (expr13 * expr6 * rho_8)) in
  let expr139 := ((expr22 * expr22) / expr138) in
  let expr140 := (0 * 1 * energy_1) in
  let expr141 := (expr13 * 1 * energy_2) in
  let expr142 := (expr38 + expr140 + expr141 + expr41 + (0 * expr4 * energy_4) + (expr13 * expr4 * energy_5) + expr42 +
    (0 * expr6 * energy_7) + (expr13 * expr6 * energy_8)) in
  let expr143 := (0 * 1 * momy_1) in
  let expr144 := (expr13 * 1 * momy_2) in
  let expr145 := (expr44 + expr143 + expr144 + expr47 + (0 * expr4 * momy_4) + (expr13 * expr4 * momy_5) + expr48 + (0 *
    expr6 * momy_7) + (expr13 * expr6 * momy_8)) in
  let expr146 := ((expr145 * expr145) / expr138) in
  let expr147 := (0 * 1 * momz_1) in
  let expr148 := (expr13 * 1 * momz_2) in
  let expr149 := (expr51 + expr147 + expr148 + expr54 + (0 * expr4 * momz_4) + (expr13 * expr4 * momz_5) + expr55 + (0 *
    expr6 * momz_7) + (expr13 * expr6 * momz_8)) in
  let expr150 := (0 * 1 * Bx_1) in
  let expr151 := (expr13 * 1 * Bx_2) in
  let expr152 := (expr57 + expr150 + expr151 + expr60 + (0 * expr4 * Bx_4) + (expr13 * expr4 * Bx_5) + expr61 + (0 *
    expr6 * Bx_7) + (expr13 * expr6 * Bx_8)) in
  let expr153 := (expr152 * expr152) in
  let expr154 := (0 * 1 * By_1) in
  let expr155 := (expr13 * 1 * By_2) in
  let expr156 := (expr64 + expr154 + expr155 + expr67 + (0 * expr4 * By_4) + (expr13 * expr4 * By_5) + expr68 + (0 *
    expr6 * By_7) + (expr13 * expr6 * By_8)) in
  let expr157 := (expr156 * expr156) in
  let expr158 := (0 * 1 * Bz_1) in
  let expr159 := (expr13 * 1 * Bz_2) in
  let expr160 := (expr71 + expr158 + expr159 + expr74 + (0 * expr4 * Bz_4) + (expr13 * expr4 * Bz_5) + expr75 + (0 *
    expr6 * Bz_7) + (expr13 * expr6 * Bz_8)) in
  let expr161 := ((1 / 2 : R) * (expr153 + expr157 + (expr160 * expr160))) in
  let expr162 := ((expr37 * (expr142 - (((1 / 2 : R) * (expr139 + expr146 + ((expr149 * expr149) / expr138))) +
    expr161))) + expr161) in
  let expr163 := ((expr139 + expr162) - expr153) in
  let expr164 := (expr30 + expr136 + expr137 + expr80 + (0 * 0 * rho_4) + (expr13 * 0 * rho_5) + expr81 + (0 * expr13 *
    rho_7) + (expr13 * expr13 * rho_8)) in
  let expr165 := ((expr23 * expr23) / expr164) in
  let expr166 := (expr38 + expr140 + expr141 + expr84 + (0 * 0 * energy_4) + (expr13 * 0 * energy_5) + expr85 + (0 *
    expr13 * energy_7) + (expr13 * expr13 * energy_8)) in
  let expr167 := (expr44 + expr143 + expr144 + expr87 + (0 * 0 * momy_4) + (expr13 * 0 * momy_5) + expr88 + (0 * expr13
    * momy_7) + (expr13 * expr13 * momy_8)) in
  let expr168 := ((expr167 * expr167) / expr164) in
  let expr169 := (expr51 + expr147 + expr148 + expr91 + (0 * 0 * momz_4) + (expr13 * 0 * momz_5) + expr92 + (0 * expr13
    * momz_7) + (expr13 * expr13 * momz_8)) in
  let expr170 := (expr57 + expr150 + expr151 + expr94 + (0 * 0 * Bx_4) + (expr13 * 0 * Bx_5) + expr95 + (0 * expr13 *
    Bx_7) + (expr13 * expr13 * Bx_8)) in
  let expr171 := (expr170 * expr170) in
  let expr172 := (expr64 + expr154 + expr155 + expr98 + (0 * 0 * By_4) + (expr13 * 0 * By_5) + expr99 + (0 * expr13 *
    By_7) + (expr13 * expr13 * By_8)) in
  let expr173 := (expr172 * expr172) in
  let expr174 := (expr71 + expr158 + expr159 + expr102 + (0 * 0 * Bz_4) + (expr13 * 0 * Bz_5) + expr103 + (0 * expr13 *
    Bz_7) + (expr13 * expr13 * Bz_8)) in
  let expr175 := ((1 / 2 : R) * (expr171 + expr173 + (expr174 * expr174))) in
  let expr176 := ((expr37 * (expr166 - (((1 / 2 : R) * (expr165 + expr168 + ((expr169 * expr169) / expr164))) +
    expr175))) + expr175) in
  let expr177 := ((expr165 + expr176) - expr171) in
  let expr178 := (expr30 + expr136 + expr137 + expr108 + (0 * expr3 * rho_4) + (expr13 * expr3 * rho_5) + expr109 + (0 *
    expr17 * rho_7) + (expr13 * expr17 * rho_8)) in
  let expr179 := ((expr24 * expr24) / expr178) in
  let expr180 := (expr38 + expr140 + expr141 + expr112 + (0 * expr3 * energy_4) + (expr13 * expr3 * energy_5) + expr113
    + (0 * expr17 * energy_7) + (expr13 * expr17 * energy_8)) in
  let expr181 := (expr44 + expr143 + expr144 + expr115 + (0 * expr3 * momy_4) + (expr13 * expr3 * momy_5) + expr116 + (0
    * expr17 * momy_7) + (expr13 * expr17 * momy_8)) in
  let expr182 := ((expr181 * expr181) / expr178) in
  let expr183 := (expr51 + expr147 + expr148 + expr119 + (0 * expr3 * momz_4) + (expr13 * expr3 * momz_5) + expr120 + (0
    * expr17 * momz_7) + (expr13 * expr17 * momz_8)) in
  let expr184 := (expr57 + expr150 + expr151 + expr122 + (0 * expr3 * Bx_4) + (expr13 * expr3 * Bx_5) + expr123 + (0 *
    expr17 * Bx_7) + (expr13 * expr17 * Bx_8)) in
  let expr185 := (expr184 * expr184) in
  let expr186 := (expr64 + expr154 + expr155 + expr126 + (0 * expr3 * By_4) + (expr13 * expr3 * By_5) + expr127 + (0 *
    expr17 * By_7) + (expr13 * expr17 * By_8)) in
  let expr187 := (expr186 * expr186) in
  let expr188 := (expr71 + expr158 + expr159 + expr130 + (0 * expr3 * Bz_4) + (expr13 * expr3 * Bz_5) + expr131 + (0 *
    expr17 * Bz_7) + (expr13 * expr17 * Bz_8)) in
  let expr189 := ((1 / 2 : R) * (expr185 + expr187 + (expr188 * expr188))) in
  let expr190 := ((expr37 * (expr180 - (((1 / 2 : R) * (expr179 + expr182 + ((expr183 * expr183) / expr178))) +
    expr189))) + expr189) in
  let expr191 := ((expr179 + expr190) - expr185) in
  let expr192 := (expr3 * 1 * rho_1) in
  let expr193 := (expr17 * 1 * rho_2) in
  let expr194 := (expr30 + expr192 + expr193 + expr33 + (expr3 * expr4 * rho_4) + (expr17 * expr4 * rho_5) + expr34 +
    (expr3 * expr6 * rho_7) + (expr17 * expr6 * rho_8)) in
  let expr195 := ((expr27 * expr27) / expr194) in
  let expr196 := (expr3 * 1 * energy_1) in
  let expr197 := (expr17 * 1 * energy_2) in
  let expr198 := (expr38 + expr196 + expr197 + expr41 + (expr3 * expr4 * energy_4) + (expr17 * expr4 * energy_5) +
    expr42 + (expr3 * expr6 * energy_7) + (expr17 * expr6 * energy_8)) in
  let expr199 := (expr3 * 1 * momy_1) in
  let expr200 := (expr17 * 1 * momy_2) in
  let expr201 := (expr44 + expr199 + expr200 + expr47 + (expr3 * expr4 * momy_4) + (expr17 * expr4 * momy_5) + expr48 +
    (expr3 * expr6 * momy_7) + (expr17 * expr6 * momy_8)) in
  let expr202 := ((expr201 * expr201) / expr194) in
  let expr203 := (expr3 * 1 * momz_1) in
  let expr204 := (expr17 * 1 * momz_2) in
  let expr205 := (expr51 + expr203 + expr204 + expr54 + (expr3 * expr4 * momz_4) + (expr17 * expr4 * momz_5) + expr55 +
    (expr3 * expr6 * momz_7) + (expr17 * expr6 * momz_8)) in
  let expr206 := (expr3 * 1 * Bx_1) in
  let expr207 := (expr17 * 1 * Bx_2) in
  let expr208 := (expr57 + expr206 + expr207 + expr60 + (expr3 * expr4 * Bx_4) + (expr17 * expr4 * Bx_5) + expr61 +
    (expr3 * expr6 * Bx_7) + (expr17 * expr6 * Bx_8)) in
  let expr209 := (expr208 * expr208) in
  let expr210 := (expr3 * 1 * By_1) in
  let expr211 := (expr17 * 1 * By_2) in
  let expr212 := (expr64 + expr210 + expr211 + expr67 + (expr3 * expr4 * By_4) + (expr17 * expr4 * By_5) + expr68 +
    (expr3 * expr6 * By_7) + (expr17 * expr6 * By_8)) in
  let expr213 := (expr212 * expr212) in
  let expr214 := (expr3 * 1 * Bz_1) in
  let expr215 := (expr17 * 1 * Bz_2) in
  let expr216 := (expr71 + expr214 + expr215 + expr74 + (expr3 * expr4 * Bz_4) + (expr17 * expr4 * Bz_5) + expr75 +
    (expr3 * expr6 * Bz_7) + (expr17 * expr6 * Bz_8)) in
  let expr217 := ((1 / 2 : R) * (expr209 + expr213 + (expr216 * expr216))) in
  let expr218 := ((expr37 * (expr198 - (((1 / 2 : R) * (expr195 + expr202 + ((expr205 * expr205) / expr194))) +
    expr217))) + expr217) in
  let expr219 := ((expr195 + expr218) - expr209) in
  let expr220 := (expr30 + expr192 + expr193 + expr80 + (expr3 * 0 * rho_4) + (expr17 * 0 * rho_5) + expr81 + (expr3 *
    expr13 * rho_7) + (expr17 * expr13 * rho_8)) in
  let expr221 := ((expr28 * expr28) / expr220) in
  let expr222 := (expr38 + expr196 + expr197 + expr84 + (expr3 * 0 * energy_4) + (expr17 * 0 * energy_5) + expr85 +
    (expr3 * expr13 * energy_7) + (expr17 * expr13 * energy_8)) in
  let expr223 := (expr44 + expr199 + expr200 + expr87 + (expr3 * 0 * momy_4) + (expr17 * 0 * momy_5) + expr88 + (expr3 *
    expr13 * momy_7) + (expr17 * expr13 * momy_8)) in
  let expr224 := ((expr223 * expr223) / expr220) in
  let expr225 := (expr51 + expr203 + expr204 + expr91 + (expr3 * 0 * momz_4) + (expr17 * 0 * momz_5) + expr92 + (expr3 *
    expr13 * momz_7) + (expr17 * expr13 * momz_8)) in
  let expr226 := (expr57 + expr206 + expr207 + expr94 + (expr3 * 0 * Bx_4) + (expr17 * 0 * Bx_5) + expr95 + (expr3 *
    expr13 * Bx_7) + (expr17 * expr13 * Bx_8)) in
  let expr227 := (expr226 * expr226) in
  let expr228 := (expr64 + expr210 + expr211 + expr98 + (expr3 * 0 * By_4) + (expr17 * 0 * By_5) + expr99 + (expr3 *
    expr13 * By_7) + (expr17 * expr13 * By_8)) in
  let expr229 := (expr228 * expr228) in
  let expr230 := (expr71 + expr214 + expr215 + expr102 + (expr3 * 0 * Bz_4) + (expr17 * 0 * Bz_5) + expr103 + (expr3 *
    expr13 * Bz_7) + (expr17 * expr13 * Bz_8)) in
  let expr231 := ((1 / 2 : R) * (expr227 + expr229 + (expr230 * expr230))) in
  let expr232 := ((expr37 * (expr222 - (((1 / 2 : R) * (expr221 + expr224 + ((expr225 * expr225) / expr220))) +
    expr231))) + expr231) in
  let expr233 := ((expr221 + expr232) - expr227) in
  let expr234 := (expr30 + expr192 + expr193 + expr108 + (expr3 * expr3 * rho_4) + (expr17 * expr3 * rho_5) + expr109 +
    (expr3 * expr17 * rho_7) + (expr17 * expr17 * rho_8)) in
  let expr235 := ((expr29 * expr29) / expr234) in
  let expr236 := (expr38 + expr196 + expr197 + expr112 + (expr3 * expr3 * energy_4) + (expr17 * expr3 * energy_5) +
    expr113 + (expr3 * expr17 * energy_7) + (expr17 * expr17 * energy_8)) in
  let expr237 := (expr44 + expr199 + expr200 + expr115 + (expr3 * expr3 * momy_4) + (expr17 * expr3 * momy_5) + expr116
    + (expr3 * expr17 * momy_7) + (expr17 * expr17 * momy_8)) in
  let expr238 := ((expr237 * expr237) / expr234) in
  let expr239 := (expr51 + expr203 + expr204 + expr119 + (expr3 * expr3 * momz_4) + (expr17 * expr3 * momz_5) + expr120
    + (expr3 * expr17 * momz_7) + (expr17 * expr17 * momz_8)) in
  let expr240 := (expr57 + expr206 + expr207 + expr122 + (expr3 * expr3 * Bx_4) + (expr17 * expr3 * Bx_5) + expr123 +
    (expr3 * expr17 * Bx_7) + (expr17 * expr17 * Bx_8)) in
  let expr241 := (expr240 * expr240) in
  let expr242 := (expr64 + expr210 + expr211 + expr126 + (expr3 * expr3 * By_4) + (expr17 * expr3 * By_5) + expr127 +
    (expr3 * expr17 * By_7) + (expr17 * expr17 * By_8)) in
  let expr243 := (expr242 * expr242) in
  let expr244 := (expr71 + expr214 + expr215 + expr130 + (expr3 * expr3 * Bz_4) + (expr17 * expr3 * Bz_5) + expr131 +
    (expr3 * expr17 * Bz_7) + (expr17 * expr17 * Bz_8)) in
  let expr245 := ((1 / 2 : R) * (expr241 + expr243 + (expr244 * expr244))) in
  let expr246 := ((expr37 * (expr236 - (((1 / 2 : R) * (expr235 + expr238 + ((expr239 * expr239) / expr234))) +
    expr245))) + expr245) in
  let expr247 := ((expr235 + expr246) - expr241) in
  let expr248 := (((expr10 * expr49) / expr35) - (expr62 * expr69)) in
  let expr249 := (((expr15 * expr89) / expr82) - (expr96 * expr100)) in
  let expr250 := (((expr19 * expr117) / expr110) - (expr124 * expr128)) in
  let expr251 := (((expr22 * expr145) / expr138) - (expr152 * expr156)) in
  let expr252 := (((expr23 * expr167) / expr164) - (expr170 * expr172)) in
  let expr253 := (((expr24 * expr181) / expr178) - (expr184 * expr186)) in
  let expr254 := (((expr27 * expr201) / expr194) - (expr208 * expr212)) in
  let expr255 := (((expr28 * expr223) / expr220) - (expr226 * expr228)) in
  let expr256 := (((expr29 * expr237) / expr234) - (expr240 * expr242)) in
  let expr257 := (((expr10 * expr56) / expr35) - (expr62 * expr76)) in
  let expr258 := (((expr15 * expr93) / expr82) - (expr96 * expr104)) in
  let expr259 := (((expr19 * expr121) / expr110) - (expr124 * expr132)) in
  let expr260 := (((expr22 * expr149) / expr138) - (expr152 * expr160)) in
  let expr261 := (((expr23 * expr169) / expr164) - (expr170 * expr174)) in
  let expr262 := (((expr24 * expr183) / expr178) - (expr184 * expr188)) in
  let expr263 := (((expr27 * expr205) / expr194) - (expr208 * expr216)) in
  let expr264 := (((expr28 * expr225) / expr220) - (expr226 * expr230)) in
  let expr265 := (((expr29 * expr239) / expr234) - (expr240 * expr244)) in
  let expr266 := (1 * 1 * psi_0) in
  let expr267 := (expr4 * 1 * psi_1) in
  let expr268 := (expr6 * 1 * psi_2) in
  let expr269 := (1 * expr4 * psi_3) in
  let expr270 := (1 * expr6 * psi_6) in
  let expr271 := (expr266 + expr267 + expr268 + expr269 + (expr4 * expr4 * psi_4) + (expr6 * expr4 * psi_5) + expr270 +
    (expr4 * expr6 * psi_7) + (expr6 * expr6 * psi_8)) in
  let expr272 := (1 * 0 * psi_3) in
  let expr273 := (1 * expr13 * psi_6) in
  let expr274 := (expr266 + expr267 + expr268 + expr272 + (expr4 * 0 * psi_4) + (expr6 * 0 * psi_5) + expr273 + (expr4 *
    expr13 * psi_7) + (expr6 * expr13 * psi_8)) in
  let expr275 := (1 * expr3 * psi_3) in
  let expr276 := (1 * expr17 * psi_6) in
  let expr277 := (expr266 + expr267 + expr268 + expr275 + (expr4 * expr3 * psi_4) + (expr6 * expr3 * psi_5) + expr276 +
    (expr4 * expr17 * psi_7) + (expr6 * expr17 * psi_8)) in
  let expr278 := (0 * 1 * psi_1) in
  let expr279 := (expr13 * 1 * psi_2) in
  let expr280 := (expr266 + expr278 + expr279 + expr269 + (0 * expr4 * psi_4) + (expr13 * expr4 * psi_5) + expr270 + (0
    * expr6 * psi_7) + (expr13 * expr6 * psi_8)) in
  let expr281 := (expr266 + expr278 + expr279 + expr272 + (0 * 0 * psi_4) + (expr13 * 0 * psi_5) + expr273 + (0 * expr13
    * psi_7) + (expr13 * expr13 * psi_8)) in
  let expr282 := (expr266 + expr278 + expr279 + expr275 + (0 * expr3 * psi_4) + (expr13 * expr3 * psi_5) + expr276 + (0
    * expr17 * psi_7) + (expr13 * expr17 * psi_8)) in
  let expr283 := (expr3 * 1 * psi_1) in
  let expr284 := (expr17 * 1 * psi_2) in
  let expr285 := (expr266 + expr283 + expr284 + expr269 + (expr3 * expr4 * psi_4) + (expr17 * expr4 * psi_5) + expr270 +
    (expr3 * expr6 * psi_7) + (expr17 * expr6 * psi_8)) in
  let expr286 := (expr266 + expr283 + expr284 + expr272 + (expr3 * 0 * psi_4) + (expr17 * 0 * psi_5) + expr273 + (expr3
    * expr13 * psi_7) + (expr17 * expr13 * psi_8)) in
  let expr287 := (expr266 + expr283 + expr284 + expr275 + (expr3 * expr3 * psi_4) + (expr17 * expr3 * psi_5) + expr276 +
    (expr3 * expr17 * psi_7) + (expr17 * expr17 * psi_8)) in
  let expr288 := ((expr1 * expr1 * 1 * 1 * expr271) + (expr1 * expr11 * 1 * 1 * expr274) + (expr1 * expr1 * 1 * 1 *
    expr277) + (expr11 * expr1 * 1 * 1 * expr280) + (expr11 * expr11 * 1 * 1 * expr281) + (expr11 * expr1 * 1 * 1 *
    expr282) + (expr1 * expr1 * 1 * 1 * expr285) + (expr1 * expr11 * 1 * 1 * expr286) + (expr1 * expr1 * 1 * 1 *
    expr287)) in
  let expr289 := (expr10 / expr35) in
  let expr290 := (expr69 * expr289) in
  let expr291 := (expr49 / expr35) in
  let expr292 := (expr62 * expr291) in
  let expr293 := (expr290 - expr292) in
  let expr294 := (expr15 / expr82) in
  let expr295 := (expr100 * expr294) in
  let expr296 := (expr89 / expr82) in
  let expr297 := (expr96 * expr296) in
  let expr298 := (expr295 - expr297) in
  let expr299 := (expr19 / expr110) in
  let expr300 := (expr128 * expr299) in
  let expr301 := (expr117 / expr110) in
  let expr302 := (expr124 * expr301) in
  let expr303 := (expr300 - expr302) in
  let expr304 := (expr22 / expr138) in
  let expr305 := (expr156 * expr304) in
  let expr306 := (expr145 / expr138) in
  let expr307 := (expr152 * expr306) in
  let expr308 := (expr305 - expr307) in
  let expr309 := (expr23 / expr164) in
  let expr310 := (expr172 * expr309) in
  let expr311 := (expr167 / expr164) in
  let expr312 := (expr170 * expr311) in
  let expr313 := (expr310 - expr312) in
  let expr314 := (expr24 / expr178) in
  let expr315 := (expr186 * expr314) in
  let expr316 := (expr181 / expr178) in
  let expr317 := (expr184 * expr316) in
  let expr318 := (expr315 - expr317) in
  let expr319 := (expr27 / expr194) in
  let expr320 := (expr212 * expr319) in
  let expr321 := (expr201 / expr194) in
  let expr322 := (expr208 * expr321) in
  let expr323 := (expr320 - expr322) in
  let expr324 := (expr28 / expr220) in
  let expr325 := (expr228 * expr324) in
  let expr326 := (expr223 / expr220) in
  let expr327 := (expr226 * expr326) in
  let expr328 := (expr325 - expr327) in
  let expr329 := (expr29 / expr234) in
  let expr330 := (expr242 * expr329) in
  let expr331 := (expr237 / expr234) in
  let expr332 := (expr240 * expr331) in
  let expr333 := (expr330 - expr332) in
  let expr334 := (expr56 / expr35) in
  let expr335 := ((expr76 * expr289) - (expr62 * expr334)) in
  let expr336 := (expr93 / expr82) in
  let expr337 := ((expr104 * expr294) - (expr96 * expr336)) in
  let expr338 := (expr121 / expr110) in
  let expr339 := ((expr132 * expr299) - (expr124 * expr338)) in
  let expr340 := (expr149 / expr138) in
  let expr341 := ((expr160 * expr304) - (expr152 * expr340)) in
  let expr342 := (expr169 / expr164) in
  let expr343 := ((expr174 * expr309) - (expr170 * expr342)) in
  let expr344 := (expr183 / expr178) in
  let expr345 := ((expr188 * expr314) - (expr184 * expr344)) in
  let expr346 := (expr205 / expr194) in
  let expr347 := ((expr216 * expr319) - (expr208 * expr346)) in
  let expr348 := (expr225 / expr220) in
  let expr349 := ((expr230 * expr324) - (expr226 * expr348)) in
  let expr350 := (expr239 / expr234) in
  let expr351 := ((expr244 * expr329) - (expr240 * expr350)) in
  let expr352 := (expr43 + expr78) in
  let expr353 := ((expr62 * expr289) + (expr69 * expr291) + (expr76 * expr334)) in
  let expr354 := ((expr352 * expr289) - (expr62 * expr353)) in
  let expr355 := (expr86 + expr106) in
  let expr356 := ((expr96 * expr294) + (expr100 * expr296) + (expr104 * expr336)) in
  let expr357 := ((expr355 * expr294) - (expr96 * expr356)) in
  let expr358 := (expr114 + expr134) in
  let expr359 := ((expr124 * expr299) + (expr128 * expr301) + (expr132 * expr338)) in
  let expr360 := ((expr358 * expr299) - (expr124 * expr359)) in
  let expr361 := (expr142 + expr162) in
  let expr362 := ((expr152 * expr304) + (expr156 * expr306) + (expr160 * expr340)) in
  let expr363 := ((expr361 * expr304) - (expr152 * expr362)) in
  let expr364 := (expr166 + expr176) in
  let expr365 := ((expr170 * expr309) + (expr172 * expr311) + (expr174 * expr342)) in
  let expr366 := ((expr364 * expr309) - (expr170 * expr365)) in
  let expr367 := (expr180 + expr190) in
  let expr368 := ((expr184 * expr314) + (expr186 * expr316) + (expr188 * expr344)) in
  let expr369 := ((expr367 * expr314) - (expr184 * expr368)) in
  let expr370 := (expr198 + expr218) in
  let expr371 := ((expr208 * expr319) + (expr212 * expr321) + (expr216 * expr346)) in
  let expr372 := ((expr370 * expr319) - (expr208 * expr371)) in
  let expr373 := (expr222 + expr232) in
  let expr374 := ((expr226 * expr324) + (expr228 * expr326) + (expr230 * expr348)) in
  let expr375 := ((expr373 * expr324) - (expr226 * expr374)) in
  let expr376 := (expr236 + expr246) in
  let expr377 := ((expr240 * expr329) + (expr242 * expr331) + (expr244 * expr350)) in
  let expr378 := ((expr376 * expr329) - (expr240 * expr377)) in
  let expr379 := (ch * ch) in
  let expr380 := (expr379 * expr62) in
  let expr381 := (expr379 * expr96) in
  let expr382 := (expr379 * expr124) in
  let expr383 := (expr379 * expr152) in
  let expr384 := (expr379 * expr170) in
  let expr385 := (expr379 * expr184) in
  let expr386 := (expr379 * expr208) in
  let expr387 := (expr379 * expr226) in
  let expr388 := (expr379 * expr240) in
  let expr389 := (3 * expr4) in
  let expr390 := (3 * expr3) in
  let expr391 := (expr1 * expr1 * expr389 * 1 * expr271) in
  let expr392 := (expr1 * expr1 * expr390 * 1 * expr287) in
  let expr393 := (expr1 * expr1 * 1 * expr4 * expr271) in
  let expr394 := (expr1 * expr1 * 1 * expr3 * expr287) in
  let expr395 := (expr1 * expr1 * expr389 * expr4 * expr271) in
  let expr396 := (expr1 * expr1 * expr390 * expr3 * expr287) in
  let expr397 := (expr1 * expr1 * 1 * expr6 * expr271) in
  let expr398 := (expr11 * expr11 * 1 * expr13 * expr281) in
  let expr399 := (expr1 * expr1 * 1 * expr17 * expr287) in
  let expr400 := (expr1 * expr1 * expr389 * expr6 * expr271) in
  let expr401 := (expr1 * expr1 * expr390 * expr17 * expr287) in
  let expr402 := (((expr49 * expr10) / expr35) - (expr69 * expr62)) in
  let expr403 := (((expr89 * expr15) / expr82) - (expr100 * expr96)) in
  let expr404 := (((expr117 * expr19) / expr110) - (expr128 * expr124)) in
  let expr405 := (((expr145 * expr22) / expr138) - (expr156 * expr152)) in
  let expr406 := (((expr167 * expr23) / expr164) - (expr172 * expr170)) in
  let expr407 := (((expr181 * expr24) / expr178) - (expr186 * expr184)) in
  let expr408 := (((expr201 * expr27) / expr194) - (expr212 * expr208)) in
  let expr409 := (((expr223 * expr28) / expr220) - (expr228 * expr226)) in
  let expr410 := (((expr237 * expr29) / expr234) - (expr242 * expr240)) in
  let expr411 := ((expr50 + expr78) - expr70) in
  let expr412 := ((expr90 + expr106) - expr101) in
  let expr413 := ((expr118 + expr134) - expr129) in
  let expr414 := ((expr146 + expr162) - expr157) in
  let expr415 := ((expr168 + expr176) - expr173) in
  let expr416 := ((expr182 + expr190) - expr187) in
  let expr417 := ((expr202 + expr218) - expr213) in
  let expr418 := ((expr224 + expr232) - expr229) in
  let expr419 := ((expr238 + expr246) - expr243) in
  let expr420 := (((expr49 * expr56) / expr35) - (expr69 * expr76)) in
  let expr421 := (((expr89 * expr93) / expr82) - (expr100 * expr104)) in
  let expr422 := (((expr117 * expr121) / expr110) - (expr128 * expr132)) in
  let expr423 := (((expr145 * expr149) / expr138) - (expr156 * expr160)) in
  let expr424 := (((expr167 * expr169) / expr164) - (expr172 * expr174)) in
  let expr425 := (((expr181 * expr183) / expr178) - (expr186 * expr188)) in
  let expr426 := (((expr201 * expr205) / expr194) - (expr212 * expr216)) in
  let expr427 := (((expr223 * expr225) / expr220) - (expr228 * expr230)) in
  let expr428 := (((expr237 * expr239) / expr234) - (expr242 * expr244)) in
  let expr429 := (expr292 - expr290) in
  let expr430 := (expr297 - expr295) in
  let expr431 := (expr302 - expr300) in
  let expr432 := (expr307 - expr305) in
  let expr433 := (expr312 - expr310) in
  let expr434 := (expr317 - expr315) in
  let expr435 := (expr322 - expr320) in
  let expr436 := (expr327 - expr325) in
  let expr437 := (expr332 - expr330) in
  let expr438 := ((expr76 * expr291) - (expr69 * expr334)) in
  let expr439 := ((expr104 * expr296) - (expr100 * expr336)) in
  let expr440 := ((expr132 * expr301) - (expr128 * expr338)) in
  let expr441 := ((expr160 * expr306) - (expr156 * expr340)) in
  let expr442 := ((expr174 * expr311) - (expr172 * expr342)) in
  let expr443 := ((expr188 * expr316) - (expr186 * expr344)) in
  let expr444 := ((expr216 * expr321) - (expr212 * expr346)) in
  let expr445 := ((expr230 * expr326) - (expr228 * expr348)) in
  let expr446 := ((expr244 * expr331) - (expr242 * expr350)) in
  let expr447 := ((expr352 * expr291) - (expr69 * expr353)) in
  let expr448 := ((expr355 * expr296) - (expr100 * expr356)) in
  let expr449 := ((expr358 * expr301) - (expr128 * expr359)) in
  let expr450 := ((expr361 * expr306) - (expr156 * expr362)) in
  let expr451 := ((expr364 * expr311) - (expr172 * expr365)) in
  let expr452 := ((expr367 * expr316) - (expr186 * expr368)) in
  let expr453 := ((expr370 * expr321) - (expr212 * expr371)) in
  let expr454 := ((expr373 * expr326) - (expr228 * expr374)) in
  let expr455 := ((expr376 * expr331) - (expr242 * expr377)) in
  let expr456 := (expr379 * expr69) in
  let expr457 := (expr379 * expr100) in
  let expr458 := (expr379 * expr128) in
  let expr459 := (expr379 * expr156) in
  let expr460 := (expr379 * expr172) in
  let expr461 := (expr379 * expr186) in
  let expr462 := (expr379 * expr212) in
  let expr463 := (expr379 * expr228) in
  let expr464 := (expr379 * expr242) in
  {|
    VolumeIntegral.dg_volume_integral_rho_0 := 0;
    VolumeIntegral.dg_volume_integral_rho_1 := 0;
    VolumeIntegral.dg_volume_integral_rho_2 := 0;
    VolumeIntegral.dg_volume_integral_rho_3 := ((expr1 * expr1 * 1 * 1 * expr49) + (expr1 * expr11 * 1 * 1 * expr89) +
      (expr1 * expr1 * 1 * 1 * expr117) + (expr11 * expr1 * 1 * 1 * expr145) + (expr11 * expr11 * 1 * 1 * expr167) +
      (expr11 * expr1 * 1 * 1 * expr181) + (expr1 * expr1 * 1 * 1 * expr201) + (expr1 * expr11 * 1 * 1 * expr223) +
      (expr1 * expr1 * 1 * 1 * expr237));
    VolumeIntegral.dg_volume_integral_rho_4 := ((expr1 * expr1 * 1 * expr4 * expr49) + (expr1 * expr11 * 1 * expr4 *
      expr89) + (expr1 * expr1 * 1 * expr4 * expr117) + (expr1 * expr1 * 1 * expr3 * expr201) + (expr1 * expr11 * 1 *
      expr3 * expr223) + (expr1 * expr1 * 1 * expr3 * expr237));
    VolumeIntegral.dg_volume_integral_rho_5 := ((expr1 * expr1 * 1 * expr6 * expr49) + (expr1 * expr11 * 1 * expr6 *
      expr89) + (expr1 * expr1 * 1 * expr6 * expr117) + (expr11 * expr1 * 1 * expr13 * expr145) + (expr11 * expr11 * 1 *
      expr13 * expr167) + (expr11 * expr1 * 1 * expr13 * expr181) + (expr1 * expr1 * 1 * expr17 * expr201) + (expr1 *
      expr11 * 1 * expr17 * expr223) + (expr1 * expr1 * 1 * expr17 * expr237));
    VolumeIntegral.dg_volume_integral_rho_6 := ((expr1 * expr1 * expr389 * 1 * expr49) + (expr1 * expr1 * expr390 * 1 *
      expr117) + (expr11 * expr1 * expr389 * 1 * expr145) + (expr11 * expr1 * expr390 * 1 * expr181) + (expr1 * expr1 *
      expr389 * 1 * expr201) + (expr1 * expr1 * expr390 * 1 * expr237));
    VolumeIntegral.dg_volume_integral_rho_7 := ((expr1 * expr1 * expr389 * expr4 * expr49) + (expr1 * expr1 * expr390 *
      expr4 * expr117) + (expr1 * expr1 * expr389 * expr3 * expr201) + (expr1 * expr1 * expr390 * expr3 * expr237));
    VolumeIntegral.dg_volume_integral_rho_8 := ((expr1 * expr1 * expr389 * expr6 * expr49) + (expr1 * expr1 * expr390 *
      expr6 * expr117) + (expr11 * expr1 * expr389 * expr13 * expr145) + (expr11 * expr1 * expr390 * expr13 * expr181) +
      (expr1 * expr1 * expr389 * expr17 * expr201) + (expr1 * expr1 * expr390 * expr17 * expr237));
    VolumeIntegral.dg_volume_integral_momx_0 := 0;
    VolumeIntegral.dg_volume_integral_momx_1 := 0;
    VolumeIntegral.dg_volume_integral_momx_2 := 0;
    VolumeIntegral.dg_volume_integral_momx_3 := ((expr1 * expr1 * 1 * 1 * expr402) + (expr1 * expr11 * 1 * 1 * expr403)
      + (expr1 * expr1 * 1 * 1 * expr404) + (expr11 * expr1 * 1 * 1 * expr405) + (expr11 * expr11 * 1 * 1 * expr406) +
      (expr11 * expr1 * 1 * 1 * expr407) + (expr1 * expr1 * 1 * 1 * expr408) + (expr1 * expr11 * 1 * 1 * expr409) +
      (expr1 * expr1 * 1 * 1 * expr410));
    VolumeIntegral.dg_volume_integral_momx_4 := ((expr1 * expr1 * 1 * expr4 * expr402) + (expr1 * expr11 * 1 * expr4 *
      expr403) + (expr1 * expr1 * 1 * expr4 * expr404) + (expr1 * expr1 * 1 * expr3 * expr408) + (expr1 * expr11 * 1 *
      expr3 * expr409) + (expr1 * expr1 * 1 * expr3 * expr410));
    VolumeIntegral.dg_volume_integral_momx_5 := ((expr1 * expr1 * 1 * expr6 * expr402) + (expr1 * expr11 * 1 * expr6 *
      expr403) + (expr1 * expr1 * 1 * expr6 * expr404) + (expr11 * expr1 * 1 * expr13 * expr405) + (expr11 * expr11 * 1
      * expr13 * expr406) + (expr11 * expr1 * 1 * expr13 * expr407) + (expr1 * expr1 * 1 * expr17 * expr408) + (expr1 *
      expr11 * 1 * expr17 * expr409) + (expr1 * expr1 * 1 * expr17 * expr410));
    VolumeIntegral.dg_volume_integral_momx_6 := ((expr1 * expr1 * expr389 * 1 * expr402) + (expr1 * expr1 * expr390 * 1
      * expr404) + (expr11 * expr1 * expr389 * 1 * expr405) + (expr11 * expr1 * expr390 * 1 * expr407) + (expr1 * expr1
      * expr389 * 1 * expr408) + (expr1 * expr1 * expr390 * 1 * expr410));
    VolumeIntegral.dg_volume_integral_momx_7 := ((expr1 * expr1 * expr389 * expr4 * expr402) + (expr1 * expr1 * expr390
      * expr4 * expr404) + (expr1 * expr1 * expr389 * expr3 * expr408) + (expr1 * expr1 * expr390 * expr3 * expr410));
    VolumeIntegral.dg_volume_integral_momx_8 := ((expr1 * expr1 * expr389 * expr6 * expr402) + (expr1 * expr1 * expr390
      * expr6 * expr404) + (expr11 * expr1 * expr389 * expr13 * expr405) + (expr11 * expr1 * expr390 * expr13 * expr407)
      + (expr1 * expr1 * expr389 * expr17 * expr408) + (expr1 * expr1 * expr390 * expr17 * expr410));
    VolumeIntegral.dg_volume_integral_momy_0 := 0;
    VolumeIntegral.dg_volume_integral_momy_1 := 0;
    VolumeIntegral.dg_volume_integral_momy_2 := 0;
    VolumeIntegral.dg_volume_integral_momy_3 := ((expr1 * expr1 * 1 * 1 * expr411) + (expr1 * expr11 * 1 * 1 * expr412)
      + (expr1 * expr1 * 1 * 1 * expr413) + (expr11 * expr1 * 1 * 1 * expr414) + (expr11 * expr11 * 1 * 1 * expr415) +
      (expr11 * expr1 * 1 * 1 * expr416) + (expr1 * expr1 * 1 * 1 * expr417) + (expr1 * expr11 * 1 * 1 * expr418) +
      (expr1 * expr1 * 1 * 1 * expr419));
    VolumeIntegral.dg_volume_integral_momy_4 := ((expr1 * expr1 * 1 * expr4 * expr411) + (expr1 * expr11 * 1 * expr4 *
      expr412) + (expr1 * expr1 * 1 * expr4 * expr413) + (expr1 * expr1 * 1 * expr3 * expr417) + (expr1 * expr11 * 1 *
      expr3 * expr418) + (expr1 * expr1 * 1 * expr3 * expr419));
    VolumeIntegral.dg_volume_integral_momy_5 := ((expr1 * expr1 * 1 * expr6 * expr411) + (expr1 * expr11 * 1 * expr6 *
      expr412) + (expr1 * expr1 * 1 * expr6 * expr413) + (expr11 * expr1 * 1 * expr13 * expr414) + (expr11 * expr11 * 1
      * expr13 * expr415) + (expr11 * expr1 * 1 * expr13 * expr416) + (expr1 * expr1 * 1 * expr17 * expr417) + (expr1 *
      expr11 * 1 * expr17 * expr418) + (expr1 * expr1 * 1 * expr17 * expr419));
    VolumeIntegral.dg_volume_integral_momy_6 := ((expr1 * expr1 * expr389 * 1 * expr411) + (expr1 * expr1 * expr390 * 1
      * expr413) + (expr11 * expr1 * expr389 * 1 * expr414) + (expr11 * expr1 * expr390 * 1 * expr416) + (expr1 * expr1
      * expr389 * 1 * expr417) + (expr1 * expr1 * expr390 * 1 * expr419));
    VolumeIntegral.dg_volume_integral_momy_7 := ((expr1 * expr1 * expr389 * expr4 * expr411) + (expr1 * expr1 * expr390
      * expr4 * expr413) + (expr1 * expr1 * expr389 * expr3 * expr417) + (expr1 * expr1 * expr390 * expr3 * expr419));
    VolumeIntegral.dg_volume_integral_momy_8 := ((expr1 * expr1 * expr389 * expr6 * expr411) + (expr1 * expr1 * expr390
      * expr6 * expr413) + (expr11 * expr1 * expr389 * expr13 * expr414) + (expr11 * expr1 * expr390 * expr13 * expr416)
      + (expr1 * expr1 * expr389 * expr17 * expr417) + (expr1 * expr1 * expr390 * expr17 * expr419));
    VolumeIntegral.dg_volume_integral_momz_0 := 0;
    VolumeIntegral.dg_volume_integral_momz_1 := 0;
    VolumeIntegral.dg_volume_integral_momz_2 := 0;
    VolumeIntegral.dg_volume_integral_momz_3 := ((expr1 * expr1 * 1 * 1 * expr420) + (expr1 * expr11 * 1 * 1 * expr421)
      + (expr1 * expr1 * 1 * 1 * expr422) + (expr11 * expr1 * 1 * 1 * expr423) + (expr11 * expr11 * 1 * 1 * expr424) +
      (expr11 * expr1 * 1 * 1 * expr425) + (expr1 * expr1 * 1 * 1 * expr426) + (expr1 * expr11 * 1 * 1 * expr427) +
      (expr1 * expr1 * 1 * 1 * expr428));
    VolumeIntegral.dg_volume_integral_momz_4 := ((expr1 * expr1 * 1 * expr4 * expr420) + (expr1 * expr11 * 1 * expr4 *
      expr421) + (expr1 * expr1 * 1 * expr4 * expr422) + (expr1 * expr1 * 1 * expr3 * expr426) + (expr1 * expr11 * 1 *
      expr3 * expr427) + (expr1 * expr1 * 1 * expr3 * expr428));
    VolumeIntegral.dg_volume_integral_momz_5 := ((expr1 * expr1 * 1 * expr6 * expr420) + (expr1 * expr11 * 1 * expr6 *
      expr421) + (expr1 * expr1 * 1 * expr6 * expr422) + (expr11 * expr1 * 1 * expr13 * expr423) + (expr11 * expr11 * 1
      * expr13 * expr424) + (expr11 * expr1 * 1 * expr13 * expr425) + (expr1 * expr1 * 1 * expr17 * expr426) + (expr1 *
      expr11 * 1 * expr17 * expr427) + (expr1 * expr1 * 1 * expr17 * expr428));
    VolumeIntegral.dg_volume_integral_momz_6 := ((expr1 * expr1 * expr389 * 1 * expr420) + (expr1 * expr1 * expr390 * 1
      * expr422) + (expr11 * expr1 * expr389 * 1 * expr423) + (expr11 * expr1 * expr390 * 1 * expr425) + (expr1 * expr1
      * expr389 * 1 * expr426) + (expr1 * expr1 * expr390 * 1 * expr428));
    VolumeIntegral.dg_volume_integral_momz_7 := ((expr1 * expr1 * expr389 * expr4 * expr420) + (expr1 * expr1 * expr390
      * expr4 * expr422) + (expr1 * expr1 * expr389 * expr3 * expr426) + (expr1 * expr1 * expr390 * expr3 * expr428));
    VolumeIntegral.dg_volume_integral_momz_8 := ((expr1 * expr1 * expr389 * expr6 * expr420) + (expr1 * expr1 * expr390
      * expr6 * expr422) + (expr11 * expr1 * expr389 * expr13 * expr423) + (expr11 * expr1 * expr390 * expr13 * expr425)
      + (expr1 * expr1 * expr389 * expr17 * expr426) + (expr1 * expr1 * expr390 * expr17 * expr428));
    VolumeIntegral.dg_volume_integral_Bx_0 := 0;
    VolumeIntegral.dg_volume_integral_Bx_1 := 0;
    VolumeIntegral.dg_volume_integral_Bx_2 := 0;
    VolumeIntegral.dg_volume_integral_Bx_3 := ((expr1 * expr1 * 1 * 1 * expr429) + (expr1 * expr11 * 1 * 1 * expr430) +
      (expr1 * expr1 * 1 * 1 * expr431) + (expr11 * expr1 * 1 * 1 * expr432) + (expr11 * expr11 * 1 * 1 * expr433) +
      (expr11 * expr1 * 1 * 1 * expr434) + (expr1 * expr1 * 1 * 1 * expr435) + (expr1 * expr11 * 1 * 1 * expr436) +
      (expr1 * expr1 * 1 * 1 * expr437));
    VolumeIntegral.dg_volume_integral_Bx_4 := ((expr1 * expr1 * 1 * expr4 * expr429) + (expr1 * expr11 * 1 * expr4 *
      expr430) + (expr1 * expr1 * 1 * expr4 * expr431) + (expr1 * expr1 * 1 * expr3 * expr435) + (expr1 * expr11 * 1 *
      expr3 * expr436) + (expr1 * expr1 * 1 * expr3 * expr437));
    VolumeIntegral.dg_volume_integral_Bx_5 := ((expr1 * expr1 * 1 * expr6 * expr429) + (expr1 * expr11 * 1 * expr6 *
      expr430) + (expr1 * expr1 * 1 * expr6 * expr431) + (expr11 * expr1 * 1 * expr13 * expr432) + (expr11 * expr11 * 1
      * expr13 * expr433) + (expr11 * expr1 * 1 * expr13 * expr434) + (expr1 * expr1 * 1 * expr17 * expr435) + (expr1 *
      expr11 * 1 * expr17 * expr436) + (expr1 * expr1 * 1 * expr17 * expr437));
    VolumeIntegral.dg_volume_integral_Bx_6 := ((expr1 * expr1 * expr389 * 1 * expr429) + (expr1 * expr1 * expr390 * 1 *
      expr431) + (expr11 * expr1 * expr389 * 1 * expr432) + (expr11 * expr1 * expr390 * 1 * expr434) + (expr1 * expr1 *
      expr389 * 1 * expr435) + (expr1 * expr1 * expr390 * 1 * expr437));
    VolumeIntegral.dg_volume_integral_Bx_7 := ((expr1 * expr1 * expr389 * expr4 * expr429) + (expr1 * expr1 * expr390 *
      expr4 * expr431) + (expr1 * expr1 * expr389 * expr3 * expr435) + (expr1 * expr1 * expr390 * expr3 * expr437));
    VolumeIntegral.dg_volume_integral_Bx_8 := ((expr1 * expr1 * expr389 * expr6 * expr429) + (expr1 * expr1 * expr390 *
      expr6 * expr431) + (expr11 * expr1 * expr389 * expr13 * expr432) + (expr11 * expr1 * expr390 * expr13 * expr434) +
      (expr1 * expr1 * expr389 * expr17 * expr435) + (expr1 * expr1 * expr390 * expr17 * expr437));
    VolumeIntegral.dg_volume_integral_By_0 := 0;
    VolumeIntegral.dg_volume_integral_By_1 := 0;
    VolumeIntegral.dg_volume_integral_By_2 := 0;
    VolumeIntegral.dg_volume_integral_By_3 := expr288;
    VolumeIntegral.dg_volume_integral_By_4 := (expr393 + (expr1 * expr11 * 1 * expr4 * expr274) + (expr1 * expr1 * 1 *
      expr4 * expr277) + (expr1 * expr1 * 1 * expr3 * expr285) + (expr1 * expr11 * 1 * expr3 * expr286) + expr394);
    VolumeIntegral.dg_volume_integral_By_5 := (expr397 + (expr1 * expr11 * 1 * expr6 * expr274) + (expr1 * expr1 * 1 *
      expr6 * expr277) + (expr11 * expr1 * 1 * expr13 * expr280) + expr398 + (expr11 * expr1 * 1 * expr13 * expr282) +
      (expr1 * expr1 * 1 * expr17 * expr285) + (expr1 * expr11 * 1 * expr17 * expr286) + expr399);
    VolumeIntegral.dg_volume_integral_By_6 := (expr391 + (expr1 * expr1 * expr390 * 1 * expr277) + (expr11 * expr1 *
      expr389 * 1 * expr280) + (expr11 * expr1 * expr390 * 1 * expr282) + (expr1 * expr1 * expr389 * 1 * expr285) +
      expr392);
    VolumeIntegral.dg_volume_integral_By_7 := (expr395 + (expr1 * expr1 * expr390 * expr4 * expr277) + (expr1 * expr1 *
      expr389 * expr3 * expr285) + expr396);
    VolumeIntegral.dg_volume_integral_By_8 := (expr400 + (expr1 * expr1 * expr390 * expr6 * expr277) + (expr11 * expr1 *
      expr389 * expr13 * expr280) + (expr11 * expr1 * expr390 * expr13 * expr282) + (expr1 * expr1 * expr389 * expr17 *
      expr285) + expr401);
    VolumeIntegral.dg_volume_integral_Bz_0 := 0;
    VolumeIntegral.dg_volume_integral_Bz_1 := 0;
    VolumeIntegral.dg_volume_integral_Bz_2 := 0;
    VolumeIntegral.dg_volume_integral_Bz_3 := ((expr1 * expr1 * 1 * 1 * expr438) + (expr1 * expr11 * 1 * 1 * expr439) +
      (expr1 * expr1 * 1 * 1 * expr440) + (expr11 * expr1 * 1 * 1 * expr441) + (expr11 * expr11 * 1 * 1 * expr442) +
      (expr11 * expr1 * 1 * 1 * expr443) + (expr1 * expr1 * 1 * 1 * expr444) + (expr1 * expr11 * 1 * 1 * expr445) +
      (expr1 * expr1 * 1 * 1 * expr446));
    VolumeIntegral.dg_volume_integral_Bz_4 := ((expr1 * expr1 * 1 * expr4 * expr438) + (expr1 * expr11 * 1 * expr4 *
      expr439) + (expr1 * expr1 * 1 * expr4 * expr440) + (expr1 * expr1 * 1 * expr3 * expr444) + (expr1 * expr11 * 1 *
      expr3 * expr445) + (expr1 * expr1 * 1 * expr3 * expr446));
    VolumeIntegral.dg_volume_integral_Bz_5 := ((expr1 * expr1 * 1 * expr6 * expr438) + (expr1 * expr11 * 1 * expr6 *
      expr439) + (expr1 * expr1 * 1 * expr6 * expr440) + (expr11 * expr1 * 1 * expr13 * expr441) + (expr11 * expr11 * 1
      * expr13 * expr442) + (expr11 * expr1 * 1 * expr13 * expr443) + (expr1 * expr1 * 1 * expr17 * expr444) + (expr1 *
      expr11 * 1 * expr17 * expr445) + (expr1 * expr1 * 1 * expr17 * expr446));
    VolumeIntegral.dg_volume_integral_Bz_6 := ((expr1 * expr1 * expr389 * 1 * expr438) + (expr1 * expr1 * expr390 * 1 *
      expr440) + (expr11 * expr1 * expr389 * 1 * expr441) + (expr11 * expr1 * expr390 * 1 * expr443) + (expr1 * expr1 *
      expr389 * 1 * expr444) + (expr1 * expr1 * expr390 * 1 * expr446));
    VolumeIntegral.dg_volume_integral_Bz_7 := ((expr1 * expr1 * expr389 * expr4 * expr438) + (expr1 * expr1 * expr390 *
      expr4 * expr440) + (expr1 * expr1 * expr389 * expr3 * expr444) + (expr1 * expr1 * expr390 * expr3 * expr446));
    VolumeIntegral.dg_volume_integral_Bz_8 := ((expr1 * expr1 * expr389 * expr6 * expr438) + (expr1 * expr1 * expr390 *
      expr6 * expr440) + (expr11 * expr1 * expr389 * expr13 * expr441) + (expr11 * expr1 * expr390 * expr13 * expr443) +
      (expr1 * expr1 * expr389 * expr17 * expr444) + (expr1 * expr1 * expr390 * expr17 * expr446));
    VolumeIntegral.dg_volume_integral_energy_0 := 0;
    VolumeIntegral.dg_volume_integral_energy_1 := 0;
    VolumeIntegral.dg_volume_integral_energy_2 := 0;
    VolumeIntegral.dg_volume_integral_energy_3 := ((expr1 * expr1 * 1 * 1 * expr447) + (expr1 * expr11 * 1 * 1 *
      expr448) + (expr1 * expr1 * 1 * 1 * expr449) + (expr11 * expr1 * 1 * 1 * expr450) + (expr11 * expr11 * 1 * 1 *
      expr451) + (expr11 * expr1 * 1 * 1 * expr452) + (expr1 * expr1 * 1 * 1 * expr453) + (expr1 * expr11 * 1 * 1 *
      expr454) + (expr1 * expr1 * 1 * 1 * expr455));
    VolumeIntegral.dg_volume_integral_energy_4 := ((expr1 * expr1 * 1 * expr4 * expr447) + (expr1 * expr11 * 1 * expr4 *
      expr448) + (expr1 * expr1 * 1 * expr4 * expr449) + (expr1 * expr1 * 1 * expr3 * expr453) + (expr1 * expr11 * 1 *
      expr3 * expr454) + (expr1 * expr1 * 1 * expr3 * expr455));
    VolumeIntegral.dg_volume_integral_energy_5 := ((expr1 * expr1 * 1 * expr6 * expr447) + (expr1 * expr11 * 1 * expr6 *
      expr448) + (expr1 * expr1 * 1 * expr6 * expr449) + (expr11 * expr1 * 1 * expr13 * expr450) + (expr11 * expr11 * 1
      * expr13 * expr451) + (expr11 * expr1 * 1 * expr13 * expr452) + (expr1 * expr1 * 1 * expr17 * expr453) + (expr1 *
      expr11 * 1 * expr17 * expr454) + (expr1 * expr1 * 1 * expr17 * expr455));
    VolumeIntegral.dg_volume_integral_energy_6 := ((expr1 * expr1 * expr389 * 1 * expr447) + (expr1 * expr1 * expr390 *
      1 * expr449) + (expr11 * expr1 * expr389 * 1 * expr450) + (expr11 * expr1 * expr390 * 1 * expr452) + (expr1 *
      expr1 * expr389 * 1 * expr453) + (expr1 * expr1 * expr390 * 1 * expr455));
    VolumeIntegral.dg_volume_integral_energy_7 := ((expr1 * expr1 * expr389 * expr4 * expr447) + (expr1 * expr1 *
      expr390 * expr4 * expr449) + (expr1 * expr1 * expr389 * expr3 * expr453) + (expr1 * expr1 * expr390 * expr3 *
      expr455));
    VolumeIntegral.dg_volume_integral_energy_8 := ((expr1 * expr1 * expr389 * expr6 * expr447) + (expr1 * expr1 *
      expr390 * expr6 * expr449) + (expr11 * expr1 * expr389 * expr13 * expr450) + (expr11 * expr1 * expr390 * expr13 *
      expr452) + (expr1 * expr1 * expr389 * expr17 * expr453) + (expr1 * expr1 * expr390 * expr17 * expr455));
    VolumeIntegral.dg_volume_integral_psi_0 := 0;
    VolumeIntegral.dg_volume_integral_psi_1 := 0;
    VolumeIntegral.dg_volume_integral_psi_2 := 0;
    VolumeIntegral.dg_volume_integral_psi_3 := ((expr1 * expr1 * 1 * 1 * expr456) + (expr1 * expr11 * 1 * 1 * expr457) +
      (expr1 * expr1 * 1 * 1 * expr458) + (expr11 * expr1 * 1 * 1 * expr459) + (expr11 * expr11 * 1 * 1 * expr460) +
      (expr11 * expr1 * 1 * 1 * expr461) + (expr1 * expr1 * 1 * 1 * expr462) + (expr1 * expr11 * 1 * 1 * expr463) +
      (expr1 * expr1 * 1 * 1 * expr464));
    VolumeIntegral.dg_volume_integral_psi_4 := ((expr1 * expr1 * 1 * expr4 * expr456) + (expr1 * expr11 * 1 * expr4 *
      expr457) + (expr1 * expr1 * 1 * expr4 * expr458) + (expr1 * expr1 * 1 * expr3 * expr462) + (expr1 * expr11 * 1 *
      expr3 * expr463) + (expr1 * expr1 * 1 * expr3 * expr464));
    VolumeIntegral.dg_volume_integral_psi_5 := ((expr1 * expr1 * 1 * expr6 * expr456) + (expr1 * expr11 * 1 * expr6 *
      expr457) + (expr1 * expr1 * 1 * expr6 * expr458) + (expr11 * expr1 * 1 * expr13 * expr459) + (expr11 * expr11 * 1
      * expr13 * expr460) + (expr11 * expr1 * 1 * expr13 * expr461) + (expr1 * expr1 * 1 * expr17 * expr462) + (expr1 *
      expr11 * 1 * expr17 * expr463) + (expr1 * expr1 * 1 * expr17 * expr464));
    VolumeIntegral.dg_volume_integral_psi_6 := ((expr1 * expr1 * expr389 * 1 * expr456) + (expr1 * expr1 * expr390 * 1 *
      expr458) + (expr11 * expr1 * expr389 * 1 * expr459) + (expr11 * expr1 * expr390 * 1 * expr461) + (expr1 * expr1 *
      expr389 * 1 * expr462) + (expr1 * expr1 * expr390 * 1 * expr464));
    VolumeIntegral.dg_volume_integral_psi_7 := ((expr1 * expr1 * expr389 * expr4 * expr456) + (expr1 * expr1 * expr390 *
      expr4 * expr458) + (expr1 * expr1 * expr389 * expr3 * expr462) + (expr1 * expr1 * expr390 * expr3 * expr464));
    VolumeIntegral.dg_volume_integral_psi_8 := ((expr1 * expr1 * expr389 * expr6 * expr456) + (expr1 * expr1 * expr390 *
      expr6 * expr458) + (expr11 * expr1 * expr389 * expr13 * expr459) + (expr11 * expr1 * expr390 * expr13 * expr461) +
      (expr1 * expr1 * expr389 * expr17 * expr462) + (expr1 * expr1 * expr390 * expr17 * expr464));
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
        ModalState.dg_state_rho_4 := 0;
        ModalState.dg_state_rho_5 := 0;
        ModalState.dg_state_rho_6 := 0;
        ModalState.dg_state_rho_7 := 0;
        ModalState.dg_state_rho_8 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momx_4 := 0;
        ModalState.dg_state_momx_5 := 0;
        ModalState.dg_state_momx_6 := 0;
        ModalState.dg_state_momx_7 := 0;
        ModalState.dg_state_momx_8 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momy_4 := 0;
        ModalState.dg_state_momy_5 := 0;
        ModalState.dg_state_momy_6 := 0;
        ModalState.dg_state_momy_7 := 0;
        ModalState.dg_state_momy_8 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_momz_4 := 0;
        ModalState.dg_state_momz_5 := 0;
        ModalState.dg_state_momz_6 := 0;
        ModalState.dg_state_momz_7 := 0;
        ModalState.dg_state_momz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_energy_4 := 0;
        ModalState.dg_state_energy_5 := 0;
        ModalState.dg_state_energy_6 := 0;
        ModalState.dg_state_energy_7 := 0;
        ModalState.dg_state_energy_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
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
        ModalState.dg_state_rho_4 := 0;
        ModalState.dg_state_rho_5 := 0;
        ModalState.dg_state_rho_6 := 0;
        ModalState.dg_state_rho_7 := 0;
        ModalState.dg_state_rho_8 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momx_4 := 0;
        ModalState.dg_state_momx_5 := 0;
        ModalState.dg_state_momx_6 := 0;
        ModalState.dg_state_momx_7 := 0;
        ModalState.dg_state_momx_8 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momy_4 := 0;
        ModalState.dg_state_momy_5 := 0;
        ModalState.dg_state_momy_6 := 0;
        ModalState.dg_state_momy_7 := 0;
        ModalState.dg_state_momy_8 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_momz_4 := 0;
        ModalState.dg_state_momz_5 := 0;
        ModalState.dg_state_momz_6 := 0;
        ModalState.dg_state_momz_7 := 0;
        ModalState.dg_state_momz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_energy_4 := 0;
        ModalState.dg_state_energy_5 := 0;
        ModalState.dg_state_energy_6 := 0;
        ModalState.dg_state_energy_7 := 0;
        ModalState.dg_state_energy_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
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
        ModalState.dg_state_rho_4 := 0;
        ModalState.dg_state_rho_5 := 0;
        ModalState.dg_state_rho_6 := 0;
        ModalState.dg_state_rho_7 := 0;
        ModalState.dg_state_rho_8 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momx_4 := 0;
        ModalState.dg_state_momx_5 := 0;
        ModalState.dg_state_momx_6 := 0;
        ModalState.dg_state_momx_7 := 0;
        ModalState.dg_state_momx_8 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momy_4 := 0;
        ModalState.dg_state_momy_5 := 0;
        ModalState.dg_state_momy_6 := 0;
        ModalState.dg_state_momy_7 := 0;
        ModalState.dg_state_momy_8 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_momz_4 := 0;
        ModalState.dg_state_momz_5 := 0;
        ModalState.dg_state_momz_6 := 0;
        ModalState.dg_state_momz_7 := 0;
        ModalState.dg_state_momz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_energy_4 := 0;
        ModalState.dg_state_energy_5 := 0;
        ModalState.dg_state_energy_6 := 0;
        ModalState.dg_state_energy_7 := 0;
        ModalState.dg_state_energy_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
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
        ModalState.dg_state_rho_4 := 0;
        ModalState.dg_state_rho_5 := 0;
        ModalState.dg_state_rho_6 := 0;
        ModalState.dg_state_rho_7 := 0;
        ModalState.dg_state_rho_8 := 0;
        ModalState.dg_state_momx_0 := U.(State.momx);
        ModalState.dg_state_momx_1 := 0;
        ModalState.dg_state_momx_2 := 0;
        ModalState.dg_state_momx_3 := 0;
        ModalState.dg_state_momx_4 := 0;
        ModalState.dg_state_momx_5 := 0;
        ModalState.dg_state_momx_6 := 0;
        ModalState.dg_state_momx_7 := 0;
        ModalState.dg_state_momx_8 := 0;
        ModalState.dg_state_momy_0 := U.(State.momy);
        ModalState.dg_state_momy_1 := 0;
        ModalState.dg_state_momy_2 := 0;
        ModalState.dg_state_momy_3 := 0;
        ModalState.dg_state_momy_4 := 0;
        ModalState.dg_state_momy_5 := 0;
        ModalState.dg_state_momy_6 := 0;
        ModalState.dg_state_momy_7 := 0;
        ModalState.dg_state_momy_8 := 0;
        ModalState.dg_state_momz_0 := U.(State.momz);
        ModalState.dg_state_momz_1 := 0;
        ModalState.dg_state_momz_2 := 0;
        ModalState.dg_state_momz_3 := 0;
        ModalState.dg_state_momz_4 := 0;
        ModalState.dg_state_momz_5 := 0;
        ModalState.dg_state_momz_6 := 0;
        ModalState.dg_state_momz_7 := 0;
        ModalState.dg_state_momz_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
        ModalState.dg_state_energy_0 := U.(State.energy);
        ModalState.dg_state_energy_1 := 0;
        ModalState.dg_state_energy_2 := 0;
        ModalState.dg_state_energy_3 := 0;
        ModalState.dg_state_energy_4 := 0;
        ModalState.dg_state_energy_5 := 0;
        ModalState.dg_state_energy_6 := 0;
        ModalState.dg_state_energy_7 := 0;
        ModalState.dg_state_energy_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_rho_3)) = 4 * (yFluxExprs C P U).(Flux.flux_rho) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momx_3)) = 4 * (yFluxExprs C P U).(Flux.flux_momx) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momy_3)) = 4 * (yFluxExprs C P U).(Flux.flux_momy) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_momz_3)) = 4 * (yFluxExprs C P U).(Flux.flux_momz) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Bx) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_3)) = 4 * (yFluxExprs C P U).(Flux.flux_By) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Bz) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_energy_3)) = 4 * (yFluxExprs C P U).(Flux.flux_energy) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_3)) = 4 * (yFluxExprs C P U).(Flux.flux_psi).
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

End hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d.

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