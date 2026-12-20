
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
} ideal_mhd_2d_coordinates;

typedef struct {
  double rho;
  double momx;
  double momy;
  double momz;
  double Bx;
  double By;
  double Bz;
  double energy;
} ideal_mhd_2d_state;

static inline bool
ideal_mhd_2d_state_valid(const ideal_mhd_2d_state *U)
{
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  
  return (rho > 0.0 && energy > 0.0);
}

typedef struct {
  double gas_gamma;
} ideal_mhd_2d_parameters;

static inline bool
ideal_mhd_2d_parameters_valid(const ideal_mhd_2d_parameters *P)
{
  double gas_gamma = P->gas_gamma;

  return (gas_gamma > 1.0);
}

typedef struct {
  double flux_rho;
  double flux_momx;
  double flux_momy;
  double flux_momz;
  double flux_Bx;
  double flux_By;
  double flux_Bz;
  double flux_energy;
} ideal_mhd_2d_flux;

typedef struct {
  void (*x_flux)(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
    const ideal_mhd_2d_state *U, ideal_mhd_2d_flux *flux);
  void (*y_flux)(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
    const ideal_mhd_2d_state *U, ideal_mhd_2d_flux *flux);
} ideal_mhd_2d_fluxes_2D;

static inline void
ideal_mhd_2d_x_flux(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
  const ideal_mhd_2d_state *U, ideal_mhd_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;

  double expr1 = ((momx * momx) / rho);
  double expr2 = ((momy * momy) / rho);
  double expr3 = (Bx * Bx);
  double expr4 = (By * By);
  double expr5 = (0.5 * (expr3 + expr4 + (Bz * Bz)));
  double expr6 = (((gas_gamma - 1.0) * (energy - ((0.5 * (expr1 + expr2 + ((momz * momz) / rho))) + expr5))) + expr5);
  double expr7 = (momx / rho);
  double expr8 = (By * expr7);
  double expr9 = (momy / rho);
  double expr10 = (Bx * expr9);
  double expr11 = (momz / rho);
  double expr12 = (energy + expr6);
  double expr13 = ((Bx * expr7) + (By * expr9) + (Bz * expr11));

  flux->flux_rho = momx;
  flux->flux_momx = ((expr1 + expr6) - expr3);
  flux->flux_momy = (((momx * momy) / rho) - (Bx * By));
  flux->flux_momz = (((momx * momz) / rho) - (Bx * Bz));
  flux->flux_Bx = 0.0;
  flux->flux_By = (expr8 - expr10);
  flux->flux_Bz = ((Bz * expr7) - (Bx * expr11));
  flux->flux_energy = ((expr12 * expr7) - (Bx * expr13));
}

static inline void
ideal_mhd_2d_y_flux(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
  const ideal_mhd_2d_state *U, ideal_mhd_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;

  double expr1 = ((momx * momx) / rho);
  double expr2 = ((momy * momy) / rho);
  double expr3 = (Bx * Bx);
  double expr4 = (By * By);
  double expr5 = (0.5 * (expr3 + expr4 + (Bz * Bz)));
  double expr6 = (((gas_gamma - 1.0) * (energy - ((0.5 * (expr1 + expr2 + ((momz * momz) / rho))) + expr5))) + expr5);
  double expr7 = (momx / rho);
  double expr8 = (By * expr7);
  double expr9 = (momy / rho);
  double expr10 = (Bx * expr9);
  double expr11 = (momz / rho);
  double expr12 = (energy + expr6);
  double expr13 = ((Bx * expr7) + (By * expr9) + (Bz * expr11));

  flux->flux_rho = momy;
  flux->flux_momx = (((momy * momx) / rho) - (By * Bx));
  flux->flux_momy = ((expr2 + expr6) - expr4);
  flux->flux_momz = (((momy * momz) / rho) - (By * Bz));
  flux->flux_Bx = (expr10 - expr8);
  flux->flux_By = 0.0;
  flux->flux_Bz = ((Bz * expr9) - (By * expr11));
  flux->flux_energy = ((expr12 * expr9) - (By * expr13));
}

static inline ideal_mhd_2d_fluxes_2D
create_fluxes()
{
  ideal_mhd_2d_fluxes_2D fluxes;

  fluxes.x_flux = ideal_mhd_2d_x_flux;
  fluxes.y_flux = ideal_mhd_2d_y_flux;
  
  return fluxes;
}

typedef struct {
  double mu1;
  double mu2;
  double mu3;
  double mu4;
  double mu5;
  double mu6;
  double mu7;
  double mu8;
} ideal_mhd_2d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
    const ideal_mhd_2d_state *U, ideal_mhd_2d_wavespeed *wavespeed);
  void (*y_wavespeed)(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
    const ideal_mhd_2d_state *U, ideal_mhd_2d_wavespeed *wavespeed);
} ideal_mhd_2d_wavespeed_estimate_2D;

static inline void
ideal_mhd_2d_x_wavespeed(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
  const ideal_mhd_2d_state *U, ideal_mhd_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;

  double expr1 = (momx / rho);
  double expr2 = (Bx * Bx);
  double expr3 = (By * By);
  double expr4 = (expr2 + expr3 + (Bz * Bz));
  double expr5 = (sqrt(expr4) / sqrt(rho));
  double expr6 = (expr5 * expr5);
  double expr7 = sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * expr4))))) / rho));
  double expr8 = (expr7 * expr7);
  double expr9 = (expr6 + expr8);
  double expr10 = (expr9 * expr9);
  double expr11 = sqrt((expr2 / rho));
  double expr12 = sqrt((expr10 - (4.0 * expr11 * expr11 * expr7 * expr7)));
  double expr13 = sqrt((0.5 * (expr6 + expr8 + expr12)));
  double expr14 = sqrt((0.5 * (expr9 - expr12)));
  double expr15 = (momy / rho);
  double expr16 = sqrt((expr3 / rho));
  double expr17 = sqrt((expr10 - (4.0 * expr16 * expr16 * expr7 * expr7)));
  double expr18 = sqrt((0.5 * (expr6 + expr8 + expr17)));
  double expr19 = sqrt((0.5 * (expr9 - expr17)));

  wavespeed->mu1 = (expr1 - expr13);
  wavespeed->mu2 = (expr1 - expr14);
  wavespeed->mu3 = (expr1 - expr11);
  wavespeed->mu4 = expr1;
  wavespeed->mu5 = expr1;
  wavespeed->mu6 = (expr1 + expr11);
  wavespeed->mu7 = (expr1 + expr14);
  wavespeed->mu8 = (expr1 + expr13);
}

static inline void
ideal_mhd_2d_y_wavespeed(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
  const ideal_mhd_2d_state *U, ideal_mhd_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;

  double expr1 = (momx / rho);
  double expr2 = (Bx * Bx);
  double expr3 = (By * By);
  double expr4 = (expr2 + expr3 + (Bz * Bz));
  double expr5 = (sqrt(expr4) / sqrt(rho));
  double expr6 = (expr5 * expr5);
  double expr7 = sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * expr4))))) / rho));
  double expr8 = (expr7 * expr7);
  double expr9 = (expr6 + expr8);
  double expr10 = (expr9 * expr9);
  double expr11 = sqrt((expr2 / rho));
  double expr12 = sqrt((expr10 - (4.0 * expr11 * expr11 * expr7 * expr7)));
  double expr13 = sqrt((0.5 * (expr6 + expr8 + expr12)));
  double expr14 = sqrt((0.5 * (expr9 - expr12)));
  double expr15 = (momy / rho);
  double expr16 = sqrt((expr3 / rho));
  double expr17 = sqrt((expr10 - (4.0 * expr16 * expr16 * expr7 * expr7)));
  double expr18 = sqrt((0.5 * (expr6 + expr8 + expr17)));
  double expr19 = sqrt((0.5 * (expr9 - expr17)));

  wavespeed->mu1 = (expr15 - expr18);
  wavespeed->mu2 = (expr15 - expr19);
  wavespeed->mu3 = (expr15 - expr16);
  wavespeed->mu4 = expr15;
  wavespeed->mu5 = expr15;
  wavespeed->mu6 = (expr15 + expr16);
  wavespeed->mu7 = (expr15 + expr19);
  wavespeed->mu8 = (expr15 + expr18);
}

static inline ideal_mhd_2d_wavespeed_estimate_2D
create_wavespeeds()
{
  ideal_mhd_2d_wavespeed_estimate_2D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = ideal_mhd_2d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = ideal_mhd_2d_y_wavespeed;
  
  return wavespeed_estimate;
}

typedef struct {
  double rho_x;
  double momx_x;
  double momy_x;
  double momz_x;
  double Bx_x;
  double By_x;
  double Bz_x;
  double energy_x;
  double rho_y;
  double momx_y;
  double momy_y;
  double momz_y;
  double Bx_y;
  double By_y;
  double Bz_y;
  double energy_y;
} ideal_mhd_2d_gradient;

typedef struct {
  double diffusive_flux_rho;
  double diffusive_flux_momx;
  double diffusive_flux_momy;
  double diffusive_flux_momz;
  double diffusive_flux_Bx;
  double diffusive_flux_By;
  double diffusive_flux_Bz;
  double diffusive_flux_energy;
} ideal_mhd_2d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
    const ideal_mhd_2d_state *U, ideal_mhd_2d_gradient *DU, ideal_mhd_2d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
    const ideal_mhd_2d_state *U, ideal_mhd_2d_gradient *DU, ideal_mhd_2d_diffusive_flux *flux);
} ideal_mhd_2d_diffusive_fluxes_2D;

static inline void
ideal_mhd_2d_x_diffusive_flux(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
  const ideal_mhd_2d_state *U, ideal_mhd_2d_gradient *DU, ideal_mhd_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double rho_x = DU->rho_x;
  double momx_x = DU->momx_x;
  double momy_x = DU->momy_x;
  double momz_x = DU->momz_x;
  double Bx_x = DU->Bx_x;
  double By_x = DU->By_x;
  double Bz_x = DU->Bz_x;
  double energy_x = DU->energy_x;
  double rho_y = DU->rho_y;
  double momx_y = DU->momx_y;
  double momy_y = DU->momy_y;
  double momz_y = DU->momz_y;
  double Bx_y = DU->Bx_y;
  double By_y = DU->By_y;
  double Bz_y = DU->Bz_y;
  double energy_y = DU->energy_y;



  diffusive_flux->diffusive_flux_rho = 0.0;
  diffusive_flux->diffusive_flux_momx = 0.0;
  diffusive_flux->diffusive_flux_momy = 0.0;
  diffusive_flux->diffusive_flux_momz = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
  diffusive_flux->diffusive_flux_energy = 0.0;
}

static inline void
ideal_mhd_2d_y_diffusive_flux(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
  const ideal_mhd_2d_state *U, ideal_mhd_2d_gradient *DU, ideal_mhd_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double rho_x = DU->rho_x;
  double momx_x = DU->momx_x;
  double momy_x = DU->momy_x;
  double momz_x = DU->momz_x;
  double Bx_x = DU->Bx_x;
  double By_x = DU->By_x;
  double Bz_x = DU->Bz_x;
  double energy_x = DU->energy_x;
  double rho_y = DU->rho_y;
  double momx_y = DU->momx_y;
  double momy_y = DU->momy_y;
  double momz_y = DU->momz_y;
  double Bx_y = DU->Bx_y;
  double By_y = DU->By_y;
  double Bz_y = DU->Bz_y;
  double energy_y = DU->energy_y;



  diffusive_flux->diffusive_flux_rho = 0.0;
  diffusive_flux->diffusive_flux_momx = 0.0;
  diffusive_flux->diffusive_flux_momy = 0.0;
  diffusive_flux->diffusive_flux_momz = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
  diffusive_flux->diffusive_flux_energy = 0.0;
}

static inline ideal_mhd_2d_diffusive_fluxes_2D
create_diffusive_fluxes()
{
  ideal_mhd_2d_diffusive_fluxes_2D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = ideal_mhd_2d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = ideal_mhd_2d_y_diffusive_flux;
  
  return diffusive_fluxes;
}

typedef struct {
  double source_rho;
  double source_momx;
  double source_momy;
  double source_momz;
  double source_Bx;
  double source_By;
  double source_Bz;
  double source_energy;
} ideal_mhd_2d_source;

static inline void
ideal_mhd_2d_source_term(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
  const ideal_mhd_2d_state *U, ideal_mhd_2d_source *source)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;


  source->source_rho = 0.0;
  source->source_momx = 0.0;
  source->source_momy = 0.0;
  source->source_momz = 0.0;
  source->source_Bx = 0.0;
  source->source_By = 0.0;
  source->source_Bz = 0.0;
  source->source_energy = 0.0;
}

typedef struct {
  double mu1;
  double mu2;
  double mu3;
  double mu4;
  double mu5;
  double mu6;
  double mu7;
  double mu8;
} ideal_mhd_2d_source_speed;

static inline void
ideal_mhd_2d_source_speed_estimate(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
  const ideal_mhd_2d_state *U, ideal_mhd_2d_source_speed *source_speed)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;


  source_speed->mu1 = 0.0;
  source_speed->mu2 = 0.0;
  source_speed->mu3 = 0.0;
  source_speed->mu4 = 0.0;
  source_speed->mu5 = 0.0;
  source_speed->mu6 = 0.0;
  source_speed->mu7 = 0.0;
}

typedef struct {
  double wave_rho;
  double wave_momx;
  double wave_momy;
  double wave_momz;
  double wave_Bx;
  double wave_By;
  double wave_Bz;
  double wave_energy;
} ideal_mhd_2d_hll_wave;

typedef struct {
  ideal_mhd_2d_hll_wave wave1;
  ideal_mhd_2d_hll_wave wave2;
} ideal_mhd_2d_hll_wave_family;

typedef struct {
  void (*x_wave_family)(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
    const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
    const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_wave_family *wave_family);
  void (*y_wave_family)(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
    const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
    const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_wave_family *wave_family);
} ideal_mhd_2d_hll_waves_2D;

static inline void
ideal_mhd_2d_hll_x_wave_family(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
  const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
  const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double rho_L = U_L->rho;
  double rho_R = U_R->rho;
  double momx_L = U_L->momx;
  double momx_R = U_R->momx;
  double momy_L = U_L->momy;
  double momy_R = U_R->momy;
  double momz_L = U_L->momz;
  double momz_R = U_R->momz;
  double Bx_L = U_L->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz_R = U_R->Bz;
  double energy_L = U_L->energy;
  double energy_R = U_R->energy;
  double gas_gamma = P->gas_gamma;

  double expr1 = (rho_R - rho_L);
  double expr2 = (0.5 * expr1);
  double expr3 = (momx_L / rho_L);
  double expr4 = (Bx_L * Bx_L);
  double expr5 = (By_L * By_L);
  double expr6 = (expr4 + expr5 + (Bz_L * Bz_L));
  double expr7 = (sqrt(expr6) / sqrt(rho_L));
  double expr8 = (expr7 * expr7);
  double expr9 = (gas_gamma - 1.0);
  double expr10 = ((momx_L * momx_L) / rho_L);
  double expr11 = ((momy_L * momy_L) / rho_L);
  double expr12 = (0.5 * expr6);
  double expr13 = (expr9 * (energy_L - ((0.5 * (expr10 + expr11 + ((momz_L * momz_L) / rho_L))) + expr12)));
  double expr14 = sqrt(((gas_gamma * expr13) / rho_L));
  double expr15 = (expr14 * expr14);
  double expr16 = (expr8 + expr15);
  double expr17 = (expr16 * expr16);
  double expr18 = sqrt((expr4 / rho_L));
  double expr19 = sqrt((0.5 * (expr8 + expr15 + sqrt((expr17 - (4.0 * expr18 * expr18 * expr14 * expr14))))));
  double expr20 = (momx_R / rho_R);
  double expr21 = (Bx_R * Bx_R);
  double expr22 = (By_R * By_R);
  double expr23 = (expr21 + expr22 + (Bz_R * Bz_R));
  double expr24 = (sqrt(expr23) / sqrt(rho_R));
  double expr25 = (expr24 * expr24);
  double expr26 = ((momx_R * momx_R) / rho_R);
  double expr27 = ((momy_R * momy_R) / rho_R);
  double expr28 = (0.5 * expr23);
  double expr29 = (expr9 * (energy_R - ((0.5 * (expr26 + expr27 + ((momz_R * momz_R) / rho_R))) + expr28)));
  double expr30 = sqrt(((gas_gamma * expr29) / rho_R));
  double expr31 = (expr30 * expr30);
  double expr32 = (expr25 + expr31);
  double expr33 = (expr32 * expr32);
  double expr34 = sqrt((expr21 / rho_R));
  double expr35 = sqrt((0.5 * (expr25 + expr31 + sqrt((expr33 - (4.0 * expr34 * expr34 * expr30 * expr30))))));
  double expr36 = fmin((expr3 - expr19), (expr20 - expr35));
  double expr37 = fmax((expr3 + expr19), (expr20 + expr35));
  double expr38 = (expr36 + expr37);
  double expr39 = (momx_R - momx_L);
  double expr40 = (expr37 - expr36);
  double expr41 = (((0.5 * (expr38 * expr1)) - expr39) / expr40);
  double expr42 = (0.5 * expr39);
  double expr43 = (expr29 + expr28);
  double expr44 = (expr13 + expr12);
  double expr45 = (((0.5 * (expr38 * expr39)) - (((expr26 + expr43) - expr21) - ((expr10 + expr44) - expr4))) / expr40);
  double expr46 = (momy_R - momy_L);
  double expr47 = (0.5 * expr46);
  double expr48 = (((0.5 * (expr38 * expr46)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L * momy_L) /
    rho_L) - (Bx_L * By_L)))) / expr40);
  double expr49 = (momz_R - momz_L);
  double expr50 = (0.5 * expr49);
  double expr51 = (((0.5 * (expr38 * expr49)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L * momz_L) /
    rho_L) - (Bx_L * Bz_L)))) / expr40);
  double expr52 = (Bx_R - Bx_L);
  double expr53 = (0.5 * expr52);
  double expr54 = (0.0 - 0.0);
  double expr55 = (((0.5 * (expr38 * expr52)) - expr54) / expr40);
  double expr56 = (By_R - By_L);
  double expr57 = (0.5 * expr56);
  double expr58 = (By_R * expr20);
  double expr59 = (momy_R / rho_R);
  double expr60 = (Bx_R * expr59);
  double expr61 = (By_L * expr3);
  double expr62 = (momy_L / rho_L);
  double expr63 = (Bx_L * expr62);
  double expr64 = (((0.5 * (expr38 * expr56)) - ((expr58 - expr60) - (expr61 - expr63))) / expr40);
  double expr65 = (Bz_R - Bz_L);
  double expr66 = (0.5 * expr65);
  double expr67 = (momz_R / rho_R);
  double expr68 = (momz_L / rho_L);
  double expr69 = (((0.5 * (expr38 * expr65)) - (((Bz_R * expr20) - (Bx_R * expr67)) - ((Bz_L * expr3) - (Bx_L *
    expr68)))) / expr40);
  double expr70 = (energy_R - energy_L);
  double expr71 = (0.5 * expr70);
  double expr72 = (energy_R + expr43);
  double expr73 = ((Bx_R * expr20) + (By_R * expr59) + (Bz_R * expr67));
  double expr74 = (energy_L + expr44);
  double expr75 = ((Bx_L * expr3) + (By_L * expr62) + (Bz_L * expr68));
  double expr76 = (((0.5 * (expr38 * expr70)) - (((expr72 * expr20) - (Bx_R * expr73)) - ((expr74 * expr3) - (Bx_L *
    expr75)))) / expr40);
  double expr77 = sqrt((expr5 / rho_L));
  double expr78 = sqrt((0.5 * (expr8 + expr15 + sqrt((expr17 - (4.0 * expr77 * expr77 * expr14 * expr14))))));
  double expr79 = sqrt((expr22 / rho_R));
  double expr80 = sqrt((0.5 * (expr25 + expr31 + sqrt((expr33 - (4.0 * expr79 * expr79 * expr30 * expr30))))));
  double expr81 = fmin((expr62 - expr78), (expr59 - expr80));
  double expr82 = fmax((expr62 + expr78), (expr59 + expr80));
  double expr83 = (expr81 + expr82);
  double expr84 = (expr82 - expr81);
  double expr85 = (((0.5 * (expr83 * expr1)) - expr46) / expr84);
  double expr86 = (((0.5 * (expr83 * expr39)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L * momx_L) /
    rho_L) - (By_L * Bx_L)))) / expr84);
  double expr87 = (((0.5 * (expr83 * expr46)) - (((expr27 + expr43) - expr22) - ((expr11 + expr44) - expr5))) / expr84);
  double expr88 = (((0.5 * (expr83 * expr49)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L * momz_L) /
    rho_L) - (By_L * Bz_L)))) / expr84);
  double expr89 = (((0.5 * (expr83 * expr52)) - ((expr60 - expr58) - (expr63 - expr61))) / expr84);
  double expr90 = (((0.5 * (expr83 * expr56)) - expr54) / expr84);
  double expr91 = (((0.5 * (expr83 * expr65)) - (((Bz_R * expr59) - (By_R * expr67)) - ((Bz_L * expr62) - (By_L *
    expr68)))) / expr84);
  double expr92 = (((0.5 * (expr83 * expr70)) - (((expr72 * expr59) - (By_R * expr73)) - ((expr74 * expr62) - (By_L *
    expr75)))) / expr84);

  wave_family->wave1.wave_rho = (expr2 + expr41);
  wave_family->wave1.wave_momx = (expr42 + expr45);
  wave_family->wave1.wave_momy = (expr47 + expr48);
  wave_family->wave1.wave_momz = (expr50 + expr51);
  wave_family->wave1.wave_Bx = (expr53 + expr55);
  wave_family->wave1.wave_By = (expr57 + expr64);
  wave_family->wave1.wave_Bz = (expr66 + expr69);
  wave_family->wave1.wave_energy = (expr71 + expr76);

  wave_family->wave2.wave_rho = (expr2 - expr41);
  wave_family->wave2.wave_momx = (expr42 - expr45);
  wave_family->wave2.wave_momy = (expr47 - expr48);
  wave_family->wave2.wave_momz = (expr50 - expr51);
  wave_family->wave2.wave_Bx = (expr53 - expr55);
  wave_family->wave2.wave_By = (expr57 - expr64);
  wave_family->wave2.wave_Bz = (expr66 - expr69);
  wave_family->wave2.wave_energy = (expr71 - expr76);
}

static inline void
ideal_mhd_2d_hll_y_wave_family(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
  const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
  const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double rho_L = U_L->rho;
  double rho_R = U_R->rho;
  double momx_L = U_L->momx;
  double momx_R = U_R->momx;
  double momy_L = U_L->momy;
  double momy_R = U_R->momy;
  double momz_L = U_L->momz;
  double momz_R = U_R->momz;
  double Bx_L = U_L->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz_R = U_R->Bz;
  double energy_L = U_L->energy;
  double energy_R = U_R->energy;
  double gas_gamma = P->gas_gamma;

  double expr1 = (rho_R - rho_L);
  double expr2 = (0.5 * expr1);
  double expr3 = (momx_L / rho_L);
  double expr4 = (Bx_L * Bx_L);
  double expr5 = (By_L * By_L);
  double expr6 = (expr4 + expr5 + (Bz_L * Bz_L));
  double expr7 = (sqrt(expr6) / sqrt(rho_L));
  double expr8 = (expr7 * expr7);
  double expr9 = (gas_gamma - 1.0);
  double expr10 = ((momx_L * momx_L) / rho_L);
  double expr11 = ((momy_L * momy_L) / rho_L);
  double expr12 = (0.5 * expr6);
  double expr13 = (expr9 * (energy_L - ((0.5 * (expr10 + expr11 + ((momz_L * momz_L) / rho_L))) + expr12)));
  double expr14 = sqrt(((gas_gamma * expr13) / rho_L));
  double expr15 = (expr14 * expr14);
  double expr16 = (expr8 + expr15);
  double expr17 = (expr16 * expr16);
  double expr18 = sqrt((expr4 / rho_L));
  double expr19 = sqrt((0.5 * (expr8 + expr15 + sqrt((expr17 - (4.0 * expr18 * expr18 * expr14 * expr14))))));
  double expr20 = (momx_R / rho_R);
  double expr21 = (Bx_R * Bx_R);
  double expr22 = (By_R * By_R);
  double expr23 = (expr21 + expr22 + (Bz_R * Bz_R));
  double expr24 = (sqrt(expr23) / sqrt(rho_R));
  double expr25 = (expr24 * expr24);
  double expr26 = ((momx_R * momx_R) / rho_R);
  double expr27 = ((momy_R * momy_R) / rho_R);
  double expr28 = (0.5 * expr23);
  double expr29 = (expr9 * (energy_R - ((0.5 * (expr26 + expr27 + ((momz_R * momz_R) / rho_R))) + expr28)));
  double expr30 = sqrt(((gas_gamma * expr29) / rho_R));
  double expr31 = (expr30 * expr30);
  double expr32 = (expr25 + expr31);
  double expr33 = (expr32 * expr32);
  double expr34 = sqrt((expr21 / rho_R));
  double expr35 = sqrt((0.5 * (expr25 + expr31 + sqrt((expr33 - (4.0 * expr34 * expr34 * expr30 * expr30))))));
  double expr36 = fmin((expr3 - expr19), (expr20 - expr35));
  double expr37 = fmax((expr3 + expr19), (expr20 + expr35));
  double expr38 = (expr36 + expr37);
  double expr39 = (momx_R - momx_L);
  double expr40 = (expr37 - expr36);
  double expr41 = (((0.5 * (expr38 * expr1)) - expr39) / expr40);
  double expr42 = (0.5 * expr39);
  double expr43 = (expr29 + expr28);
  double expr44 = (expr13 + expr12);
  double expr45 = (((0.5 * (expr38 * expr39)) - (((expr26 + expr43) - expr21) - ((expr10 + expr44) - expr4))) / expr40);
  double expr46 = (momy_R - momy_L);
  double expr47 = (0.5 * expr46);
  double expr48 = (((0.5 * (expr38 * expr46)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L * momy_L) /
    rho_L) - (Bx_L * By_L)))) / expr40);
  double expr49 = (momz_R - momz_L);
  double expr50 = (0.5 * expr49);
  double expr51 = (((0.5 * (expr38 * expr49)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L * momz_L) /
    rho_L) - (Bx_L * Bz_L)))) / expr40);
  double expr52 = (Bx_R - Bx_L);
  double expr53 = (0.5 * expr52);
  double expr54 = (0.0 - 0.0);
  double expr55 = (((0.5 * (expr38 * expr52)) - expr54) / expr40);
  double expr56 = (By_R - By_L);
  double expr57 = (0.5 * expr56);
  double expr58 = (By_R * expr20);
  double expr59 = (momy_R / rho_R);
  double expr60 = (Bx_R * expr59);
  double expr61 = (By_L * expr3);
  double expr62 = (momy_L / rho_L);
  double expr63 = (Bx_L * expr62);
  double expr64 = (((0.5 * (expr38 * expr56)) - ((expr58 - expr60) - (expr61 - expr63))) / expr40);
  double expr65 = (Bz_R - Bz_L);
  double expr66 = (0.5 * expr65);
  double expr67 = (momz_R / rho_R);
  double expr68 = (momz_L / rho_L);
  double expr69 = (((0.5 * (expr38 * expr65)) - (((Bz_R * expr20) - (Bx_R * expr67)) - ((Bz_L * expr3) - (Bx_L *
    expr68)))) / expr40);
  double expr70 = (energy_R - energy_L);
  double expr71 = (0.5 * expr70);
  double expr72 = (energy_R + expr43);
  double expr73 = ((Bx_R * expr20) + (By_R * expr59) + (Bz_R * expr67));
  double expr74 = (energy_L + expr44);
  double expr75 = ((Bx_L * expr3) + (By_L * expr62) + (Bz_L * expr68));
  double expr76 = (((0.5 * (expr38 * expr70)) - (((expr72 * expr20) - (Bx_R * expr73)) - ((expr74 * expr3) - (Bx_L *
    expr75)))) / expr40);
  double expr77 = sqrt((expr5 / rho_L));
  double expr78 = sqrt((0.5 * (expr8 + expr15 + sqrt((expr17 - (4.0 * expr77 * expr77 * expr14 * expr14))))));
  double expr79 = sqrt((expr22 / rho_R));
  double expr80 = sqrt((0.5 * (expr25 + expr31 + sqrt((expr33 - (4.0 * expr79 * expr79 * expr30 * expr30))))));
  double expr81 = fmin((expr62 - expr78), (expr59 - expr80));
  double expr82 = fmax((expr62 + expr78), (expr59 + expr80));
  double expr83 = (expr81 + expr82);
  double expr84 = (expr82 - expr81);
  double expr85 = (((0.5 * (expr83 * expr1)) - expr46) / expr84);
  double expr86 = (((0.5 * (expr83 * expr39)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L * momx_L) /
    rho_L) - (By_L * Bx_L)))) / expr84);
  double expr87 = (((0.5 * (expr83 * expr46)) - (((expr27 + expr43) - expr22) - ((expr11 + expr44) - expr5))) / expr84);
  double expr88 = (((0.5 * (expr83 * expr49)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L * momz_L) /
    rho_L) - (By_L * Bz_L)))) / expr84);
  double expr89 = (((0.5 * (expr83 * expr52)) - ((expr60 - expr58) - (expr63 - expr61))) / expr84);
  double expr90 = (((0.5 * (expr83 * expr56)) - expr54) / expr84);
  double expr91 = (((0.5 * (expr83 * expr65)) - (((Bz_R * expr59) - (By_R * expr67)) - ((Bz_L * expr62) - (By_L *
    expr68)))) / expr84);
  double expr92 = (((0.5 * (expr83 * expr70)) - (((expr72 * expr59) - (By_R * expr73)) - ((expr74 * expr62) - (By_L *
    expr75)))) / expr84);

  wave_family->wave1.wave_rho = (expr2 + expr85);
  wave_family->wave1.wave_momx = (expr42 + expr86);
  wave_family->wave1.wave_momy = (expr47 + expr87);
  wave_family->wave1.wave_momz = (expr50 + expr88);
  wave_family->wave1.wave_Bx = (expr53 + expr89);
  wave_family->wave1.wave_By = (expr57 + expr90);
  wave_family->wave1.wave_Bz = (expr66 + expr91);
  wave_family->wave1.wave_energy = (expr71 + expr92);

  wave_family->wave2.wave_rho = (expr2 - expr85);
  wave_family->wave2.wave_momx = (expr42 - expr86);
  wave_family->wave2.wave_momy = (expr47 - expr87);
  wave_family->wave2.wave_momz = (expr50 - expr88);
  wave_family->wave2.wave_Bx = (expr53 - expr89);
  wave_family->wave2.wave_By = (expr57 - expr90);
  wave_family->wave2.wave_Bz = (expr66 - expr91);
  wave_family->wave2.wave_energy = (expr71 - expr92);
}

static inline ideal_mhd_2d_hll_waves_2D
create_waves()
{
  ideal_mhd_2d_hll_waves_2D waves;

  waves.x_wave_family = ideal_mhd_2d_hll_x_wave_family;
  waves.y_wave_family = ideal_mhd_2d_hll_y_wave_family;
  
  return waves;
}

static inline bool
ideal_mhd_2d_hll_x_waves_consistent(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_state *U,
  const ideal_mhd_2d_parameters *P)
{
  ideal_mhd_2d_hll_wave_family wave_family;
  ideal_mhd_2d_hll_x_wave_family(C, C, U, U, P, &wave_family);

  double rho_wave1 = wave_family.wave1.wave_rho;
  double rho_wave2 = wave_family.wave2.wave_rho;
  double momx_wave1 = wave_family.wave1.wave_momx;
  double momx_wave2 = wave_family.wave2.wave_momx;
  double momy_wave1 = wave_family.wave1.wave_momy;
  double momy_wave2 = wave_family.wave2.wave_momy;
  double momz_wave1 = wave_family.wave1.wave_momz;
  double momz_wave2 = wave_family.wave2.wave_momz;
  double Bx_wave1 = wave_family.wave1.wave_Bx;
  double Bx_wave2 = wave_family.wave2.wave_Bx;
  double By_wave1 = wave_family.wave1.wave_By;
  double By_wave2 = wave_family.wave2.wave_By;
  double Bz_wave1 = wave_family.wave1.wave_Bz;
  double Bz_wave2 = wave_family.wave2.wave_Bz;
  double energy_wave1 = wave_family.wave1.wave_energy;
  double energy_wave2 = wave_family.wave2.wave_energy;

  return ((fabs(rho_wave1) < 1.0e-8) && (fabs(rho_wave2) < 1.0e-8) &&
    (fabs(momx_wave1) < 1.0e-8) && (fabs(momx_wave2) < 1.0e-8) &&
    (fabs(momy_wave1) < 1.0e-8) && (fabs(momy_wave2) < 1.0e-8) &&
    (fabs(momz_wave1) < 1.0e-8) && (fabs(momz_wave2) < 1.0e-8) &&
    (fabs(Bx_wave1) < 1.0e-8) && (fabs(Bx_wave2) < 1.0e-8) &&
    (fabs(By_wave1) < 1.0e-8) && (fabs(By_wave2) < 1.0e-8) &&
    (fabs(Bz_wave1) < 1.0e-8) && (fabs(Bz_wave2) < 1.0e-8) &&
    (fabs(energy_wave1) < 1.0e-8) && (fabs(energy_wave2) < 1.0e-8));
}

static inline bool
ideal_mhd_2d_hll_y_waves_consistent(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_state *U,
  const ideal_mhd_2d_parameters *P)
{
  ideal_mhd_2d_hll_wave_family wave_family;
  ideal_mhd_2d_hll_y_wave_family(C, C, U, U, P, &wave_family);

  double rho_wave1 = wave_family.wave1.wave_rho;
  double rho_wave2 = wave_family.wave2.wave_rho;
  double momx_wave1 = wave_family.wave1.wave_momx;
  double momx_wave2 = wave_family.wave2.wave_momx;
  double momy_wave1 = wave_family.wave1.wave_momy;
  double momy_wave2 = wave_family.wave2.wave_momy;
  double momz_wave1 = wave_family.wave1.wave_momz;
  double momz_wave2 = wave_family.wave2.wave_momz;
  double Bx_wave1 = wave_family.wave1.wave_Bx;
  double Bx_wave2 = wave_family.wave2.wave_Bx;
  double By_wave1 = wave_family.wave1.wave_By;
  double By_wave2 = wave_family.wave2.wave_By;
  double Bz_wave1 = wave_family.wave1.wave_Bz;
  double Bz_wave2 = wave_family.wave2.wave_Bz;
  double energy_wave1 = wave_family.wave1.wave_energy;
  double energy_wave2 = wave_family.wave2.wave_energy;

  return ((fabs(rho_wave1) < 1.0e-8) && (fabs(rho_wave2) < 1.0e-8) &&
    (fabs(momx_wave1) < 1.0e-8) && (fabs(momx_wave2) < 1.0e-8) &&
    (fabs(momy_wave1) < 1.0e-8) && (fabs(momy_wave2) < 1.0e-8) &&
    (fabs(momz_wave1) < 1.0e-8) && (fabs(momz_wave2) < 1.0e-8) &&
    (fabs(Bx_wave1) < 1.0e-8) && (fabs(Bx_wave2) < 1.0e-8) &&
    (fabs(By_wave1) < 1.0e-8) && (fabs(By_wave2) < 1.0e-8) &&
    (fabs(Bz_wave1) < 1.0e-8) && (fabs(Bz_wave2) < 1.0e-8) &&
    (fabs(energy_wave1) < 1.0e-8) && (fabs(energy_wave2) < 1.0e-8));
}

static inline bool
ideal_mhd_2d_hll_x_waves_valid(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
  const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R, const ideal_mhd_2d_parameters *P)
{
  double rho_L = U_L->rho;
  double rho_R = U_R->rho;
  double momx_L = U_L->momx;
  double momx_R = U_R->momx;
  double momy_L = U_L->momy;
  double momy_R = U_R->momy;
  double momz_L = U_L->momz;
  double momz_R = U_R->momz;
  double Bx_L = U_L->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz_R = U_R->Bz;
  double energy_L = U_L->energy;
  double energy_R = U_R->energy;

  double rho_jump = rho_R - rho_L;
  double momx_jump = momx_R - momx_L;
  double momy_jump = momy_R - momy_L;
  double momz_jump = momz_R - momz_L;
  double Bx_jump = Bx_R - Bx_L;
  double By_jump = By_R - By_L;
  double Bz_jump = Bz_R - Bz_L;
  double energy_jump = energy_R - energy_L;

  ideal_mhd_2d_hll_wave_family wave_family;
  ideal_mhd_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double rho_wave_sum = wave_family.wave1.wave_rho + wave_family.wave2.wave_rho;
  double momx_wave_sum = wave_family.wave1.wave_momx + wave_family.wave2.wave_momx;
  double momy_wave_sum = wave_family.wave1.wave_momy + wave_family.wave2.wave_momy;
  double momz_wave_sum = wave_family.wave1.wave_momz + wave_family.wave2.wave_momz;
  double Bx_wave_sum = wave_family.wave1.wave_Bx + wave_family.wave2.wave_Bx;
  double By_wave_sum = wave_family.wave1.wave_By + wave_family.wave2.wave_By;
  double Bz_wave_sum = wave_family.wave1.wave_Bz + wave_family.wave2.wave_Bz;
  double energy_wave_sum = wave_family.wave1.wave_energy + wave_family.wave2.wave_energy;

  return (fabs(rho_jump - rho_wave_sum) < 1.0e-8) && (fabs(momx_jump - momx_wave_sum) < 1.0e-8) && (fabs(momy_jump -
    momy_wave_sum) < 1.0e-8) && (fabs(momz_jump - momz_wave_sum) < 1.0e-8) && (fabs(Bx_jump - Bx_wave_sum) < 1.0e-8) &&
    (fabs(By_jump - By_wave_sum) < 1.0e-8) && (fabs(Bz_jump - Bz_wave_sum) < 1.0e-8) && (fabs(energy_jump -
    energy_wave_sum) < 1.0e-8);
}

static inline bool
ideal_mhd_2d_hll_y_waves_valid(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
  const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R, const ideal_mhd_2d_parameters *P)
{
  double rho_L = U_L->rho;
  double rho_R = U_R->rho;
  double momx_L = U_L->momx;
  double momx_R = U_R->momx;
  double momy_L = U_L->momy;
  double momy_R = U_R->momy;
  double momz_L = U_L->momz;
  double momz_R = U_R->momz;
  double Bx_L = U_L->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz_R = U_R->Bz;
  double energy_L = U_L->energy;
  double energy_R = U_R->energy;

  double rho_jump = rho_R - rho_L;
  double momx_jump = momx_R - momx_L;
  double momy_jump = momy_R - momy_L;
  double momz_jump = momz_R - momz_L;
  double Bx_jump = Bx_R - Bx_L;
  double By_jump = By_R - By_L;
  double Bz_jump = Bz_R - Bz_L;
  double energy_jump = energy_R - energy_L;

  ideal_mhd_2d_hll_wave_family wave_family;
  ideal_mhd_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double rho_wave_sum = wave_family.wave1.wave_rho + wave_family.wave2.wave_rho;
  double momx_wave_sum = wave_family.wave1.wave_momx + wave_family.wave2.wave_momx;
  double momy_wave_sum = wave_family.wave1.wave_momy + wave_family.wave2.wave_momy;
  double momz_wave_sum = wave_family.wave1.wave_momz + wave_family.wave2.wave_momz;
  double Bx_wave_sum = wave_family.wave1.wave_Bx + wave_family.wave2.wave_Bx;
  double By_wave_sum = wave_family.wave1.wave_By + wave_family.wave2.wave_By;
  double Bz_wave_sum = wave_family.wave1.wave_Bz + wave_family.wave2.wave_Bz;
  double energy_wave_sum = wave_family.wave1.wave_energy + wave_family.wave2.wave_energy;

  return (fabs(rho_jump - rho_wave_sum) < 1.0e-8) && (fabs(momx_jump - momx_wave_sum) < 1.0e-8) && (fabs(momy_jump -
    momy_wave_sum) < 1.0e-8) && (fabs(momz_jump - momz_wave_sum) < 1.0e-8) && (fabs(Bx_jump - Bx_wave_sum) < 1.0e-8) &&
    (fabs(By_jump - By_wave_sum) < 1.0e-8) && (fabs(Bz_jump - Bz_wave_sum) < 1.0e-8) && (fabs(energy_jump -
    energy_wave_sum) < 1.0e-8);
}

typedef struct {
  double speed1;
  double speed2;
} ideal_mhd_2d_hll_speed_family;

typedef struct {
  void (*x_speed_family)(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
    const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
    const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_speed_family *speed_family);
  void (*y_speed_family)(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
    const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
    const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_speed_family *speed_family);
} ideal_mhd_2d_hll_speeds_2D;

static inline void
ideal_mhd_2d_hll_x_speed_family(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
  const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
  const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double rho_L = U_L->rho;
  double rho_R = U_R->rho;
  double momx_L = U_L->momx;
  double momx_R = U_R->momx;
  double momy_L = U_L->momy;
  double momy_R = U_R->momy;
  double momz_L = U_L->momz;
  double momz_R = U_R->momz;
  double Bx_L = U_L->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz_R = U_R->Bz;
  double energy_L = U_L->energy;
  double energy_R = U_R->energy;
  double gas_gamma = P->gas_gamma;

  double expr1 = (momx_L / rho_L);
  double expr2 = (Bx_L * Bx_L);
  double expr3 = (By_L * By_L);
  double expr4 = (expr2 + expr3 + (Bz_L * Bz_L));
  double expr5 = (sqrt(expr4) / sqrt(rho_L));
  double expr6 = (expr5 * expr5);
  double expr7 = (gas_gamma - 1.0);
  double expr8 = sqrt(((gas_gamma * (expr7 * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * expr4))))) / rho_L));
  double expr9 = (expr8 * expr8);
  double expr10 = (expr6 + expr9);
  double expr11 = (expr10 * expr10);
  double expr12 = sqrt((expr2 / rho_L));
  double expr13 = sqrt((0.5 * (expr6 + expr9 + sqrt((expr11 - (4.0 * expr12 * expr12 * expr8 * expr8))))));
  double expr14 = (momx_R / rho_R);
  double expr15 = (Bx_R * Bx_R);
  double expr16 = (By_R * By_R);
  double expr17 = (expr15 + expr16 + (Bz_R * Bz_R));
  double expr18 = (sqrt(expr17) / sqrt(rho_R));
  double expr19 = (expr18 * expr18);
  double expr20 = sqrt(((gas_gamma * (expr7 * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * expr17))))) / rho_R));
  double expr21 = (expr20 * expr20);
  double expr22 = (expr19 + expr21);
  double expr23 = (expr22 * expr22);
  double expr24 = sqrt((expr15 / rho_R));
  double expr25 = sqrt((0.5 * (expr19 + expr21 + sqrt((expr23 - (4.0 * expr24 * expr24 * expr20 * expr20))))));
  double expr26 = (momy_L / rho_L);
  double expr27 = sqrt((expr3 / rho_L));
  double expr28 = sqrt((0.5 * (expr6 + expr9 + sqrt((expr11 - (4.0 * expr27 * expr27 * expr8 * expr8))))));
  double expr29 = (momy_R / rho_R);
  double expr30 = sqrt((expr16 / rho_R));
  double expr31 = sqrt((0.5 * (expr19 + expr21 + sqrt((expr23 - (4.0 * expr30 * expr30 * expr20 * expr20))))));

  speed_family->speed1 = fmin((expr1 - expr13), (expr14 - expr25));
  speed_family->speed2 = fmax((expr1 + expr13), (expr14 + expr25));
}

static inline void
ideal_mhd_2d_hll_y_speed_family(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
  const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
  const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double rho_L = U_L->rho;
  double rho_R = U_R->rho;
  double momx_L = U_L->momx;
  double momx_R = U_R->momx;
  double momy_L = U_L->momy;
  double momy_R = U_R->momy;
  double momz_L = U_L->momz;
  double momz_R = U_R->momz;
  double Bx_L = U_L->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz_R = U_R->Bz;
  double energy_L = U_L->energy;
  double energy_R = U_R->energy;
  double gas_gamma = P->gas_gamma;

  double expr1 = (momx_L / rho_L);
  double expr2 = (Bx_L * Bx_L);
  double expr3 = (By_L * By_L);
  double expr4 = (expr2 + expr3 + (Bz_L * Bz_L));
  double expr5 = (sqrt(expr4) / sqrt(rho_L));
  double expr6 = (expr5 * expr5);
  double expr7 = (gas_gamma - 1.0);
  double expr8 = sqrt(((gas_gamma * (expr7 * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * expr4))))) / rho_L));
  double expr9 = (expr8 * expr8);
  double expr10 = (expr6 + expr9);
  double expr11 = (expr10 * expr10);
  double expr12 = sqrt((expr2 / rho_L));
  double expr13 = sqrt((0.5 * (expr6 + expr9 + sqrt((expr11 - (4.0 * expr12 * expr12 * expr8 * expr8))))));
  double expr14 = (momx_R / rho_R);
  double expr15 = (Bx_R * Bx_R);
  double expr16 = (By_R * By_R);
  double expr17 = (expr15 + expr16 + (Bz_R * Bz_R));
  double expr18 = (sqrt(expr17) / sqrt(rho_R));
  double expr19 = (expr18 * expr18);
  double expr20 = sqrt(((gas_gamma * (expr7 * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * expr17))))) / rho_R));
  double expr21 = (expr20 * expr20);
  double expr22 = (expr19 + expr21);
  double expr23 = (expr22 * expr22);
  double expr24 = sqrt((expr15 / rho_R));
  double expr25 = sqrt((0.5 * (expr19 + expr21 + sqrt((expr23 - (4.0 * expr24 * expr24 * expr20 * expr20))))));
  double expr26 = (momy_L / rho_L);
  double expr27 = sqrt((expr3 / rho_L));
  double expr28 = sqrt((0.5 * (expr6 + expr9 + sqrt((expr11 - (4.0 * expr27 * expr27 * expr8 * expr8))))));
  double expr29 = (momy_R / rho_R);
  double expr30 = sqrt((expr16 / rho_R));
  double expr31 = sqrt((0.5 * (expr19 + expr21 + sqrt((expr23 - (4.0 * expr30 * expr30 * expr20 * expr20))))));

  speed_family->speed1 = fmin((expr26 - expr28), (expr29 - expr31));
  speed_family->speed2 = fmax((expr26 + expr28), (expr29 + expr31));
}

static inline ideal_mhd_2d_hll_speeds_2D
create_speeds()
{
  ideal_mhd_2d_hll_speeds_2D speeds;

  speeds.x_speed_family = ideal_mhd_2d_hll_x_speed_family;
  speeds.y_speed_family = ideal_mhd_2d_hll_y_speed_family;

  return speeds;
}

typedef struct {
  double fluctuation_rho;
  double fluctuation_momx;
  double fluctuation_momy;
  double fluctuation_momz;
  double fluctuation_Bx;
  double fluctuation_By;
  double fluctuation_Bz;
  double fluctuation_energy;
} ideal_mhd_2d_hll_fluctuation;

typedef struct {
  void (*x_fluctuation)(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
    const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
    const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_fluctuation *fluctuation);
  void (*y_fluctuation)(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
    const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
    const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_fluctuation *fluctuation);
} ideal_mhd_2d_hll_fluctuations_2D;

static inline void
ideal_mhd_2d_hll_x_left_fluctuation(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
  const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
  const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_fluctuation *left_fluctuation)
{
  ideal_mhd_2d_hll_wave_family wave_family;
  ideal_mhd_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  ideal_mhd_2d_hll_speed_family speed_family;
  ideal_mhd_2d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_rho = 
    (wave_family.wave1.wave_rho * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_rho * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_momx = 
    (wave_family.wave1.wave_momx * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_momx * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_momy = 
    (wave_family.wave1.wave_momy * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_momy * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_momz = 
    (wave_family.wave1.wave_momz * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_momz * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Bx = 
    (wave_family.wave1.wave_Bx * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bx * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_By = 
    (wave_family.wave1.wave_By * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_By * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Bz = 
    (wave_family.wave1.wave_Bz * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bz * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_energy = 
    (wave_family.wave1.wave_energy * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_energy * fmin(speed_family.speed2, 0.0));
}

static inline void
ideal_mhd_2d_hll_y_left_fluctuation(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
  const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
  const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_fluctuation *left_fluctuation)
{
  ideal_mhd_2d_hll_wave_family wave_family;
  ideal_mhd_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  ideal_mhd_2d_hll_speed_family speed_family;
  ideal_mhd_2d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  left_fluctuation->fluctuation_rho = 
    (wave_family.wave1.wave_rho * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_rho * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_momx = 
    (wave_family.wave1.wave_momx * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_momx * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_momy = 
    (wave_family.wave1.wave_momy * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_momy * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_momz = 
    (wave_family.wave1.wave_momz * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_momz * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Bx = 
    (wave_family.wave1.wave_Bx * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bx * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_By = 
    (wave_family.wave1.wave_By * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_By * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_Bz = 
    (wave_family.wave1.wave_Bz * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bz * fmin(speed_family.speed2, 0.0));

  left_fluctuation->fluctuation_energy = 
    (wave_family.wave1.wave_energy * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_energy * fmin(speed_family.speed2, 0.0));
}

static inline void
ideal_mhd_2d_hll_x_right_fluctuation(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
  const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
  const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_fluctuation *right_fluctuation)
{
  ideal_mhd_2d_hll_wave_family wave_family;
  ideal_mhd_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  ideal_mhd_2d_hll_speed_family speed_family;
  ideal_mhd_2d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_rho = 
    (wave_family.wave1.wave_rho * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_rho * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_momx = 
    (wave_family.wave1.wave_momx * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_momx * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_momy = 
    (wave_family.wave1.wave_momy * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_momy * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_momz = 
    (wave_family.wave1.wave_momz * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_momz * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Bx = 
    (wave_family.wave1.wave_Bx * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bx * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_By = 
    (wave_family.wave1.wave_By * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_By * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Bz = 
    (wave_family.wave1.wave_Bz * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bz * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_energy = 
    (wave_family.wave1.wave_energy * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_energy * fmax(speed_family.speed2, 0.0));
}

static inline void
ideal_mhd_2d_hll_y_right_fluctuation(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
  const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R,
  const ideal_mhd_2d_parameters *P, ideal_mhd_2d_hll_fluctuation *right_fluctuation)
{
  ideal_mhd_2d_hll_wave_family wave_family;
  ideal_mhd_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  ideal_mhd_2d_hll_speed_family speed_family;
  ideal_mhd_2d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

  right_fluctuation->fluctuation_rho = 
    (wave_family.wave1.wave_rho * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_rho * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_momx = 
    (wave_family.wave1.wave_momx * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_momx * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_momy = 
    (wave_family.wave1.wave_momy * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_momy * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_momz = 
    (wave_family.wave1.wave_momz * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_momz * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Bx = 
    (wave_family.wave1.wave_Bx * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bx * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_By = 
    (wave_family.wave1.wave_By * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_By * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_Bz = 
    (wave_family.wave1.wave_Bz * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_Bz * fmax(speed_family.speed2, 0.0));

  right_fluctuation->fluctuation_energy = 
    (wave_family.wave1.wave_energy * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_energy * fmax(speed_family.speed2, 0.0));
}

static inline ideal_mhd_2d_hll_fluctuations_2D
create_left_fluctuations()
{
  ideal_mhd_2d_hll_fluctuations_2D left_fluctuations;

  left_fluctuations.x_fluctuation = ideal_mhd_2d_hll_x_left_fluctuation;
  left_fluctuations.y_fluctuation = ideal_mhd_2d_hll_y_left_fluctuation;

  return left_fluctuations;
}

static inline ideal_mhd_2d_hll_fluctuations_2D
create_right_fluctuations()
{
  ideal_mhd_2d_hll_fluctuations_2D right_fluctuations;

  right_fluctuations.x_fluctuation = ideal_mhd_2d_hll_x_right_fluctuation;
  right_fluctuations.y_fluctuation = ideal_mhd_2d_hll_y_right_fluctuation;

  return right_fluctuations;
}

static inline bool
ideal_mhd_2d_hll_x_left_fluctuations_consistent(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_state *U,
  const ideal_mhd_2d_parameters *P)
{
  ideal_mhd_2d_hll_fluctuation left_fluctuation;
  ideal_mhd_2d_hll_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double rho_left_fluctuation = left_fluctuation.fluctuation_rho;
  double momx_left_fluctuation = left_fluctuation.fluctuation_momx;
  double momy_left_fluctuation = left_fluctuation.fluctuation_momy;
  double momz_left_fluctuation = left_fluctuation.fluctuation_momz;
  double Bx_left_fluctuation = left_fluctuation.fluctuation_Bx;
  double By_left_fluctuation = left_fluctuation.fluctuation_By;
  double Bz_left_fluctuation = left_fluctuation.fluctuation_Bz;
  double energy_left_fluctuation = left_fluctuation.fluctuation_energy;

  return ((fabs(rho_left_fluctuation) < 1.0e-8) && (fabs(momx_left_fluctuation) < 1.0e-8) &&
    (fabs(momy_left_fluctuation) < 1.0e-8) && (fabs(momz_left_fluctuation) < 1.0e-8) && (fabs(Bx_left_fluctuation) <
    1.0e-8) && (fabs(By_left_fluctuation) < 1.0e-8) && (fabs(Bz_left_fluctuation) < 1.0e-8) &&
    (fabs(energy_left_fluctuation) < 1.0e-8));
}

static inline bool
ideal_mhd_2d_hll_y_left_fluctuations_consistent(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_state *U,
  const ideal_mhd_2d_parameters *P)
{
  ideal_mhd_2d_hll_fluctuation left_fluctuation;
  ideal_mhd_2d_hll_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double rho_left_fluctuation = left_fluctuation.fluctuation_rho;
  double momx_left_fluctuation = left_fluctuation.fluctuation_momx;
  double momy_left_fluctuation = left_fluctuation.fluctuation_momy;
  double momz_left_fluctuation = left_fluctuation.fluctuation_momz;
  double Bx_left_fluctuation = left_fluctuation.fluctuation_Bx;
  double By_left_fluctuation = left_fluctuation.fluctuation_By;
  double Bz_left_fluctuation = left_fluctuation.fluctuation_Bz;
  double energy_left_fluctuation = left_fluctuation.fluctuation_energy;

  return ((fabs(rho_left_fluctuation) < 1.0e-8) && (fabs(momx_left_fluctuation) < 1.0e-8) &&
    (fabs(momy_left_fluctuation) < 1.0e-8) && (fabs(momz_left_fluctuation) < 1.0e-8) && (fabs(Bx_left_fluctuation) <
    1.0e-8) && (fabs(By_left_fluctuation) < 1.0e-8) && (fabs(Bz_left_fluctuation) < 1.0e-8) &&
    (fabs(energy_left_fluctuation) < 1.0e-8));
}

static inline bool
ideal_mhd_2d_hll_x_right_fluctuations_consistent(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_state *U,
  const ideal_mhd_2d_parameters *P)
{
  ideal_mhd_2d_hll_fluctuation right_fluctuation;
  ideal_mhd_2d_hll_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double rho_right_fluctuation = right_fluctuation.fluctuation_rho;
  double momx_right_fluctuation = right_fluctuation.fluctuation_momx;
  double momy_right_fluctuation = right_fluctuation.fluctuation_momy;
  double momz_right_fluctuation = right_fluctuation.fluctuation_momz;
  double Bx_right_fluctuation = right_fluctuation.fluctuation_Bx;
  double By_right_fluctuation = right_fluctuation.fluctuation_By;
  double Bz_right_fluctuation = right_fluctuation.fluctuation_Bz;
  double energy_right_fluctuation = right_fluctuation.fluctuation_energy;

  return ((fabs(rho_right_fluctuation) < 1.0e-8) && (fabs(momx_right_fluctuation) < 1.0e-8) &&
    (fabs(momy_right_fluctuation) < 1.0e-8) && (fabs(momz_right_fluctuation) < 1.0e-8) && (fabs(Bx_right_fluctuation) <
    1.0e-8) && (fabs(By_right_fluctuation) < 1.0e-8) && (fabs(Bz_right_fluctuation) < 1.0e-8) &&
    (fabs(energy_right_fluctuation) < 1.0e-8));
}

static inline bool
ideal_mhd_2d_hll_y_right_fluctuations_consistent(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_state *U,
  const ideal_mhd_2d_parameters *P)
{
  ideal_mhd_2d_hll_fluctuation right_fluctuation;
  ideal_mhd_2d_hll_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double rho_right_fluctuation = right_fluctuation.fluctuation_rho;
  double momx_right_fluctuation = right_fluctuation.fluctuation_momx;
  double momy_right_fluctuation = right_fluctuation.fluctuation_momy;
  double momz_right_fluctuation = right_fluctuation.fluctuation_momz;
  double Bx_right_fluctuation = right_fluctuation.fluctuation_Bx;
  double By_right_fluctuation = right_fluctuation.fluctuation_By;
  double Bz_right_fluctuation = right_fluctuation.fluctuation_Bz;
  double energy_right_fluctuation = right_fluctuation.fluctuation_energy;

  return ((fabs(rho_right_fluctuation) < 1.0e-8) && (fabs(momx_right_fluctuation) < 1.0e-8) &&
    (fabs(momy_right_fluctuation) < 1.0e-8) && (fabs(momz_right_fluctuation) < 1.0e-8) && (fabs(Bx_right_fluctuation) <
    1.0e-8) && (fabs(By_right_fluctuation) < 1.0e-8) && (fabs(Bz_right_fluctuation) < 1.0e-8) &&
    (fabs(energy_right_fluctuation) < 1.0e-8));
}

static inline bool
ideal_mhd_2d_hll_x_fluctuations_valid(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
  const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R, const ideal_mhd_2d_parameters *P)
{
  ideal_mhd_2d_flux left_flux;
  ideal_mhd_2d_x_flux(C_L, P, U_L, &left_flux);

  ideal_mhd_2d_flux right_flux;
  ideal_mhd_2d_x_flux(C_R, P, U_R, &right_flux);

  double rho_flux_jump = right_flux.flux_rho - left_flux.flux_rho;
  double momx_flux_jump = right_flux.flux_momx - left_flux.flux_momx;
  double momy_flux_jump = right_flux.flux_momy - left_flux.flux_momy;
  double momz_flux_jump = right_flux.flux_momz - left_flux.flux_momz;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double energy_flux_jump = right_flux.flux_energy - left_flux.flux_energy;

  ideal_mhd_2d_hll_fluctuation left_fluctuation;
  ideal_mhd_2d_hll_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  ideal_mhd_2d_hll_fluctuation right_fluctuation;
  ideal_mhd_2d_hll_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double rho_fluctuation_sum = left_fluctuation.fluctuation_rho + right_fluctuation.fluctuation_rho;
  double momx_fluctuation_sum = left_fluctuation.fluctuation_momx + right_fluctuation.fluctuation_momx;
  double momy_fluctuation_sum = left_fluctuation.fluctuation_momy + right_fluctuation.fluctuation_momy;
  double momz_fluctuation_sum = left_fluctuation.fluctuation_momz + right_fluctuation.fluctuation_momz;
  double Bx_fluctuation_sum = left_fluctuation.fluctuation_Bx + right_fluctuation.fluctuation_Bx;
  double By_fluctuation_sum = left_fluctuation.fluctuation_By + right_fluctuation.fluctuation_By;
  double Bz_fluctuation_sum = left_fluctuation.fluctuation_Bz + right_fluctuation.fluctuation_Bz;
  double energy_fluctuation_sum = left_fluctuation.fluctuation_energy + right_fluctuation.fluctuation_energy;

  return (fabs(rho_flux_jump - rho_fluctuation_sum) < 1.0e-8) && (fabs(momx_flux_jump - momx_fluctuation_sum) < 1.0e-8)
    && (fabs(momy_flux_jump - momy_fluctuation_sum) < 1.0e-8) && (fabs(momz_flux_jump - momz_fluctuation_sum) < 1.0e-8)
    && (fabs(Bx_flux_jump - Bx_fluctuation_sum) < 1.0e-8) && (fabs(By_flux_jump - By_fluctuation_sum) < 1.0e-8) &&
    (fabs(Bz_flux_jump - Bz_fluctuation_sum) < 1.0e-8) && (fabs(energy_flux_jump - energy_fluctuation_sum) < 1.0e-8);
}

static inline bool
ideal_mhd_2d_hll_y_fluctuations_valid(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C_R,
  const ideal_mhd_2d_state *U_L, const ideal_mhd_2d_state *U_R, const ideal_mhd_2d_parameters *P)
{
  ideal_mhd_2d_flux left_flux;
  ideal_mhd_2d_y_flux(C_L, P, U_L, &left_flux);

  ideal_mhd_2d_flux right_flux;
  ideal_mhd_2d_y_flux(C_R, P, U_R, &right_flux);

  double rho_flux_jump = right_flux.flux_rho - left_flux.flux_rho;
  double momx_flux_jump = right_flux.flux_momx - left_flux.flux_momx;
  double momy_flux_jump = right_flux.flux_momy - left_flux.flux_momy;
  double momz_flux_jump = right_flux.flux_momz - left_flux.flux_momz;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double energy_flux_jump = right_flux.flux_energy - left_flux.flux_energy;

  ideal_mhd_2d_hll_fluctuation left_fluctuation;
  ideal_mhd_2d_hll_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  ideal_mhd_2d_hll_fluctuation right_fluctuation;
  ideal_mhd_2d_hll_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double rho_fluctuation_sum = left_fluctuation.fluctuation_rho + right_fluctuation.fluctuation_rho;
  double momx_fluctuation_sum = left_fluctuation.fluctuation_momx + right_fluctuation.fluctuation_momx;
  double momy_fluctuation_sum = left_fluctuation.fluctuation_momy + right_fluctuation.fluctuation_momy;
  double momz_fluctuation_sum = left_fluctuation.fluctuation_momz + right_fluctuation.fluctuation_momz;
  double Bx_fluctuation_sum = left_fluctuation.fluctuation_Bx + right_fluctuation.fluctuation_Bx;
  double By_fluctuation_sum = left_fluctuation.fluctuation_By + right_fluctuation.fluctuation_By;
  double Bz_fluctuation_sum = left_fluctuation.fluctuation_Bz + right_fluctuation.fluctuation_Bz;
  double energy_fluctuation_sum = left_fluctuation.fluctuation_energy + right_fluctuation.fluctuation_energy;

  return (fabs(rho_flux_jump - rho_fluctuation_sum) < 1.0e-8) && (fabs(momx_flux_jump - momx_fluctuation_sum) < 1.0e-8)
    && (fabs(momy_flux_jump - momy_fluctuation_sum) < 1.0e-8) && (fabs(momz_flux_jump - momz_fluctuation_sum) < 1.0e-8)
    && (fabs(Bx_flux_jump - Bx_fluctuation_sum) < 1.0e-8) && (fabs(By_flux_jump - By_fluctuation_sum) < 1.0e-8) &&
    (fabs(Bz_flux_jump - Bz_fluctuation_sum) < 1.0e-8) && (fabs(energy_flux_jump - energy_fluctuation_sum) < 1.0e-8);
}

typedef struct {
  double dg_state_rho_0;
  double dg_state_rho_1;
  double dg_state_rho_2;
  double dg_state_rho_3;
  double dg_state_rho_4;
  double dg_state_rho_5;
  double dg_state_rho_6;
  double dg_state_rho_7;
  double dg_state_rho_8;
  double dg_state_momx_0;
  double dg_state_momx_1;
  double dg_state_momx_2;
  double dg_state_momx_3;
  double dg_state_momx_4;
  double dg_state_momx_5;
  double dg_state_momx_6;
  double dg_state_momx_7;
  double dg_state_momx_8;
  double dg_state_momy_0;
  double dg_state_momy_1;
  double dg_state_momy_2;
  double dg_state_momy_3;
  double dg_state_momy_4;
  double dg_state_momy_5;
  double dg_state_momy_6;
  double dg_state_momy_7;
  double dg_state_momy_8;
  double dg_state_momz_0;
  double dg_state_momz_1;
  double dg_state_momz_2;
  double dg_state_momz_3;
  double dg_state_momz_4;
  double dg_state_momz_5;
  double dg_state_momz_6;
  double dg_state_momz_7;
  double dg_state_momz_8;
  double dg_state_Bx_0;
  double dg_state_Bx_1;
  double dg_state_Bx_2;
  double dg_state_Bx_3;
  double dg_state_Bx_4;
  double dg_state_Bx_5;
  double dg_state_Bx_6;
  double dg_state_Bx_7;
  double dg_state_Bx_8;
  double dg_state_By_0;
  double dg_state_By_1;
  double dg_state_By_2;
  double dg_state_By_3;
  double dg_state_By_4;
  double dg_state_By_5;
  double dg_state_By_6;
  double dg_state_By_7;
  double dg_state_By_8;
  double dg_state_Bz_0;
  double dg_state_Bz_1;
  double dg_state_Bz_2;
  double dg_state_Bz_3;
  double dg_state_Bz_4;
  double dg_state_Bz_5;
  double dg_state_Bz_6;
  double dg_state_Bz_7;
  double dg_state_Bz_8;
  double dg_state_energy_0;
  double dg_state_energy_1;
  double dg_state_energy_2;
  double dg_state_energy_3;
  double dg_state_energy_4;
  double dg_state_energy_5;
  double dg_state_energy_6;
  double dg_state_energy_7;
  double dg_state_energy_8;
} ideal_mhd_2d_p2_modal_dg_ideal_mhd_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
  double dg_basis_2;
} ideal_mhd_2d_p2_modal_dg_ideal_mhd_basis;

typedef struct {
  void (*x_basis)(const double xi, ideal_mhd_2d_p2_modal_dg_ideal_mhd_basis *basis);
  void (*y_basis)(const double eta, ideal_mhd_2d_p2_modal_dg_ideal_mhd_basis *basis);
} ideal_mhd_2d_p2_modal_dg_ideal_mhd_basis_2D;

static inline void
ideal_mhd_2d_p2_modal_dg_ideal_mhd_x_basis(const double xi, ideal_mhd_2d_p2_modal_dg_ideal_mhd_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
  basis->dg_basis_2 = (0.5 * ((3.0 * xi * xi) - 1.0));
}

static inline void
ideal_mhd_2d_p2_modal_dg_ideal_mhd_y_basis(const double eta, ideal_mhd_2d_p2_modal_dg_ideal_mhd_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
  basis->dg_basis_2 = (0.5 * ((3.0 * eta * eta) - 1.0));
}

static inline ideal_mhd_2d_p2_modal_dg_ideal_mhd_basis_2D
create_basis()
{
  ideal_mhd_2d_p2_modal_dg_ideal_mhd_basis_2D basis;

  basis.x_basis = ideal_mhd_2d_p2_modal_dg_ideal_mhd_x_basis;
  basis.y_basis = ideal_mhd_2d_p2_modal_dg_ideal_mhd_y_basis;

  return basis;
}

typedef struct {
  double dg_reconstruction_rho;
  double dg_reconstruction_momx;
  double dg_reconstruction_momy;
  double dg_reconstruction_momz;
  double dg_reconstruction_Bx;
  double dg_reconstruction_By;
  double dg_reconstruction_Bz;
  double dg_reconstruction_energy;
} ideal_mhd_2d_p2_modal_dg_ideal_mhd_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
    const ideal_mhd_2d_p2_modal_dg_ideal_mhd_state *dg_state, ideal_mhd_2d_p2_modal_dg_ideal_mhd_reconstruction *dg_reconstruction);
  void (*y_dg_reconstruction)(const double xi, const double eta, const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
    const ideal_mhd_2d_p2_modal_dg_ideal_mhd_state *dg_state, ideal_mhd_2d_p2_modal_dg_ideal_mhd_reconstruction *dg_reconstruction);
} ideal_mhd_2d_p2_modal_dg_ideal_mhd_reconstruction_2D;

static inline void
ideal_mhd_2d_p2_modal_dg_ideal_mhd_x_left_reconstruction(const double xi, const double eta, const ideal_mhd_2d_coordinates *C,
  const ideal_mhd_2d_parameters *P, const ideal_mhd_2d_p2_modal_dg_ideal_mhd_state *dg_state,
  ideal_mhd_2d_p2_modal_dg_ideal_mhd_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho_0 = dg_state->dg_state_rho_0;
  double rho_1 = dg_state->dg_state_rho_1;
  double rho_2 = dg_state->dg_state_rho_2;
  double rho_3 = dg_state->dg_state_rho_3;
  double rho_4 = dg_state->dg_state_rho_4;
  double rho_5 = dg_state->dg_state_rho_5;
  double rho_6 = dg_state->dg_state_rho_6;
  double rho_7 = dg_state->dg_state_rho_7;
  double rho_8 = dg_state->dg_state_rho_8;
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momx_3 = dg_state->dg_state_momx_3;
  double momx_4 = dg_state->dg_state_momx_4;
  double momx_5 = dg_state->dg_state_momx_5;
  double momx_6 = dg_state->dg_state_momx_6;
  double momx_7 = dg_state->dg_state_momx_7;
  double momx_8 = dg_state->dg_state_momx_8;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momy_3 = dg_state->dg_state_momy_3;
  double momy_4 = dg_state->dg_state_momy_4;
  double momy_5 = dg_state->dg_state_momy_5;
  double momy_6 = dg_state->dg_state_momy_6;
  double momy_7 = dg_state->dg_state_momy_7;
  double momy_8 = dg_state->dg_state_momy_8;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double momz_3 = dg_state->dg_state_momz_3;
  double momz_4 = dg_state->dg_state_momz_4;
  double momz_5 = dg_state->dg_state_momz_5;
  double momz_6 = dg_state->dg_state_momz_6;
  double momz_7 = dg_state->dg_state_momz_7;
  double momz_8 = dg_state->dg_state_momz_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double energy_3 = dg_state->dg_state_energy_3;
  double energy_4 = dg_state->dg_state_energy_4;
  double energy_5 = dg_state->dg_state_energy_5;
  double energy_6 = dg_state->dg_state_energy_6;
  double energy_7 = dg_state->dg_state_energy_7;
  double energy_8 = dg_state->dg_state_energy_8;

  left_reconstruction->dg_reconstruction_rho = (((rho_0 - rho_1) + rho_2) + (eta * ((rho_3 - rho_4) + rho_5)) + ((0.5 *
    ((3.0 * eta * eta) - 1.0)) * ((rho_6 - rho_7) + rho_8)));
  left_reconstruction->dg_reconstruction_momx = (((momx_0 - momx_1) + momx_2) + (eta * ((momx_3 - momx_4) + momx_5)) +
    ((0.5 * ((3.0 * eta * eta) - 1.0)) * ((momx_6 - momx_7) + momx_8)));
  left_reconstruction->dg_reconstruction_momy = (((momy_0 - momy_1) + momy_2) + (eta * ((momy_3 - momy_4) + momy_5)) +
    ((0.5 * ((3.0 * eta * eta) - 1.0)) * ((momy_6 - momy_7) + momy_8)));
  left_reconstruction->dg_reconstruction_momz = (((momz_0 - momz_1) + momz_2) + (eta * ((momz_3 - momz_4) + momz_5)) +
    ((0.5 * ((3.0 * eta * eta) - 1.0)) * ((momz_6 - momz_7) + momz_8)));
  left_reconstruction->dg_reconstruction_Bx = (((Bx_0 - Bx_1) + Bx_2) + (eta * ((Bx_3 - Bx_4) + Bx_5)) + ((0.5 * ((3.0 *
    eta * eta) - 1.0)) * ((Bx_6 - Bx_7) + Bx_8)));
  left_reconstruction->dg_reconstruction_By = (((By_0 - By_1) + By_2) + (eta * ((By_3 - By_4) + By_5)) + ((0.5 * ((3.0 *
    eta * eta) - 1.0)) * ((By_6 - By_7) + By_8)));
  left_reconstruction->dg_reconstruction_Bz = (((Bz_0 - Bz_1) + Bz_2) + (eta * ((Bz_3 - Bz_4) + Bz_5)) + ((0.5 * ((3.0 *
    eta * eta) - 1.0)) * ((Bz_6 - Bz_7) + Bz_8)));
  left_reconstruction->dg_reconstruction_energy = (((energy_0 - energy_1) + energy_2) + (eta * ((energy_3 - energy_4) +
    energy_5)) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * ((energy_6 - energy_7) + energy_8)));
}

static inline void
ideal_mhd_2d_p2_modal_dg_ideal_mhd_y_left_reconstruction(const double xi, const double eta, const ideal_mhd_2d_coordinates *C,
  const ideal_mhd_2d_parameters *P, const ideal_mhd_2d_p2_modal_dg_ideal_mhd_state *dg_state,
  ideal_mhd_2d_p2_modal_dg_ideal_mhd_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho_0 = dg_state->dg_state_rho_0;
  double rho_1 = dg_state->dg_state_rho_1;
  double rho_2 = dg_state->dg_state_rho_2;
  double rho_3 = dg_state->dg_state_rho_3;
  double rho_4 = dg_state->dg_state_rho_4;
  double rho_5 = dg_state->dg_state_rho_5;
  double rho_6 = dg_state->dg_state_rho_6;
  double rho_7 = dg_state->dg_state_rho_7;
  double rho_8 = dg_state->dg_state_rho_8;
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momx_3 = dg_state->dg_state_momx_3;
  double momx_4 = dg_state->dg_state_momx_4;
  double momx_5 = dg_state->dg_state_momx_5;
  double momx_6 = dg_state->dg_state_momx_6;
  double momx_7 = dg_state->dg_state_momx_7;
  double momx_8 = dg_state->dg_state_momx_8;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momy_3 = dg_state->dg_state_momy_3;
  double momy_4 = dg_state->dg_state_momy_4;
  double momy_5 = dg_state->dg_state_momy_5;
  double momy_6 = dg_state->dg_state_momy_6;
  double momy_7 = dg_state->dg_state_momy_7;
  double momy_8 = dg_state->dg_state_momy_8;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double momz_3 = dg_state->dg_state_momz_3;
  double momz_4 = dg_state->dg_state_momz_4;
  double momz_5 = dg_state->dg_state_momz_5;
  double momz_6 = dg_state->dg_state_momz_6;
  double momz_7 = dg_state->dg_state_momz_7;
  double momz_8 = dg_state->dg_state_momz_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double energy_3 = dg_state->dg_state_energy_3;
  double energy_4 = dg_state->dg_state_energy_4;
  double energy_5 = dg_state->dg_state_energy_5;
  double energy_6 = dg_state->dg_state_energy_6;
  double energy_7 = dg_state->dg_state_energy_7;
  double energy_8 = dg_state->dg_state_energy_8;

  left_reconstruction->dg_reconstruction_rho = (((rho_0 - rho_3) + rho_6) + (xi * ((rho_1 - rho_4) + rho_7)) + ((0.5 *
    ((3.0 * xi * xi) - 1.0)) * ((rho_2 - rho_5) + rho_8)));
  left_reconstruction->dg_reconstruction_momx = (((momx_0 - momx_3) + momx_6) + (xi * ((momx_1 - momx_4) + momx_7)) +
    ((0.5 * ((3.0 * xi * xi) - 1.0)) * ((momx_2 - momx_5) + momx_8)));
  left_reconstruction->dg_reconstruction_momy = (((momy_0 - momy_3) + momy_6) + (xi * ((momy_1 - momy_4) + momy_7)) +
    ((0.5 * ((3.0 * xi * xi) - 1.0)) * ((momy_2 - momy_5) + momy_8)));
  left_reconstruction->dg_reconstruction_momz = (((momz_0 - momz_3) + momz_6) + (xi * ((momz_1 - momz_4) + momz_7)) +
    ((0.5 * ((3.0 * xi * xi) - 1.0)) * ((momz_2 - momz_5) + momz_8)));
  left_reconstruction->dg_reconstruction_Bx = (((Bx_0 - Bx_3) + Bx_6) + (xi * ((Bx_1 - Bx_4) + Bx_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Bx_2 - Bx_5) + Bx_8)));
  left_reconstruction->dg_reconstruction_By = (((By_0 - By_3) + By_6) + (xi * ((By_1 - By_4) + By_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((By_2 - By_5) + By_8)));
  left_reconstruction->dg_reconstruction_Bz = (((Bz_0 - Bz_3) + Bz_6) + (xi * ((Bz_1 - Bz_4) + Bz_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Bz_2 - Bz_5) + Bz_8)));
  left_reconstruction->dg_reconstruction_energy = (((energy_0 - energy_3) + energy_6) + (xi * ((energy_1 - energy_4) +
    energy_7)) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * ((energy_2 - energy_5) + energy_8)));
}

static inline void
ideal_mhd_2d_p2_modal_dg_ideal_mhd_x_right_reconstruction(const double xi, const double eta, const ideal_mhd_2d_coordinates *C,
  const ideal_mhd_2d_parameters *P, const ideal_mhd_2d_p2_modal_dg_ideal_mhd_state *dg_state,
  ideal_mhd_2d_p2_modal_dg_ideal_mhd_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho_0 = dg_state->dg_state_rho_0;
  double rho_1 = dg_state->dg_state_rho_1;
  double rho_2 = dg_state->dg_state_rho_2;
  double rho_3 = dg_state->dg_state_rho_3;
  double rho_4 = dg_state->dg_state_rho_4;
  double rho_5 = dg_state->dg_state_rho_5;
  double rho_6 = dg_state->dg_state_rho_6;
  double rho_7 = dg_state->dg_state_rho_7;
  double rho_8 = dg_state->dg_state_rho_8;
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momx_3 = dg_state->dg_state_momx_3;
  double momx_4 = dg_state->dg_state_momx_4;
  double momx_5 = dg_state->dg_state_momx_5;
  double momx_6 = dg_state->dg_state_momx_6;
  double momx_7 = dg_state->dg_state_momx_7;
  double momx_8 = dg_state->dg_state_momx_8;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momy_3 = dg_state->dg_state_momy_3;
  double momy_4 = dg_state->dg_state_momy_4;
  double momy_5 = dg_state->dg_state_momy_5;
  double momy_6 = dg_state->dg_state_momy_6;
  double momy_7 = dg_state->dg_state_momy_7;
  double momy_8 = dg_state->dg_state_momy_8;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double momz_3 = dg_state->dg_state_momz_3;
  double momz_4 = dg_state->dg_state_momz_4;
  double momz_5 = dg_state->dg_state_momz_5;
  double momz_6 = dg_state->dg_state_momz_6;
  double momz_7 = dg_state->dg_state_momz_7;
  double momz_8 = dg_state->dg_state_momz_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double energy_3 = dg_state->dg_state_energy_3;
  double energy_4 = dg_state->dg_state_energy_4;
  double energy_5 = dg_state->dg_state_energy_5;
  double energy_6 = dg_state->dg_state_energy_6;
  double energy_7 = dg_state->dg_state_energy_7;
  double energy_8 = dg_state->dg_state_energy_8;

  right_reconstruction->dg_reconstruction_rho = (((rho_0 + rho_1) + rho_2) + (eta * ((rho_3 + rho_4) + rho_5)) + ((0.5 *
    ((3.0 * eta * eta) - 1.0)) * ((rho_6 + rho_7) + rho_8)));
  right_reconstruction->dg_reconstruction_momx = (((momx_0 + momx_1) + momx_2) + (eta * ((momx_3 + momx_4) + momx_5)) +
    ((0.5 * ((3.0 * eta * eta) - 1.0)) * ((momx_6 + momx_7) + momx_8)));
  right_reconstruction->dg_reconstruction_momy = (((momy_0 + momy_1) + momy_2) + (eta * ((momy_3 + momy_4) + momy_5)) +
    ((0.5 * ((3.0 * eta * eta) - 1.0)) * ((momy_6 + momy_7) + momy_8)));
  right_reconstruction->dg_reconstruction_momz = (((momz_0 + momz_1) + momz_2) + (eta * ((momz_3 + momz_4) + momz_5)) +
    ((0.5 * ((3.0 * eta * eta) - 1.0)) * ((momz_6 + momz_7) + momz_8)));
  right_reconstruction->dg_reconstruction_Bx = (((Bx_0 + Bx_1) + Bx_2) + (eta * ((Bx_3 + Bx_4) + Bx_5)) + ((0.5 * ((3.0
    * eta * eta) - 1.0)) * ((Bx_6 + Bx_7) + Bx_8)));
  right_reconstruction->dg_reconstruction_By = (((By_0 + By_1) + By_2) + (eta * ((By_3 + By_4) + By_5)) + ((0.5 * ((3.0
    * eta * eta) - 1.0)) * ((By_6 + By_7) + By_8)));
  right_reconstruction->dg_reconstruction_Bz = (((Bz_0 + Bz_1) + Bz_2) + (eta * ((Bz_3 + Bz_4) + Bz_5)) + ((0.5 * ((3.0
    * eta * eta) - 1.0)) * ((Bz_6 + Bz_7) + Bz_8)));
  right_reconstruction->dg_reconstruction_energy = (((energy_0 + energy_1) + energy_2) + (eta * ((energy_3 + energy_4) +
    energy_5)) + ((0.5 * ((3.0 * eta * eta) - 1.0)) * ((energy_6 + energy_7) + energy_8)));
}

static inline void
ideal_mhd_2d_p2_modal_dg_ideal_mhd_y_right_reconstruction(const double xi, const double eta, const ideal_mhd_2d_coordinates *C,
  const ideal_mhd_2d_parameters *P, const ideal_mhd_2d_p2_modal_dg_ideal_mhd_state *dg_state,
  ideal_mhd_2d_p2_modal_dg_ideal_mhd_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho_0 = dg_state->dg_state_rho_0;
  double rho_1 = dg_state->dg_state_rho_1;
  double rho_2 = dg_state->dg_state_rho_2;
  double rho_3 = dg_state->dg_state_rho_3;
  double rho_4 = dg_state->dg_state_rho_4;
  double rho_5 = dg_state->dg_state_rho_5;
  double rho_6 = dg_state->dg_state_rho_6;
  double rho_7 = dg_state->dg_state_rho_7;
  double rho_8 = dg_state->dg_state_rho_8;
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momx_3 = dg_state->dg_state_momx_3;
  double momx_4 = dg_state->dg_state_momx_4;
  double momx_5 = dg_state->dg_state_momx_5;
  double momx_6 = dg_state->dg_state_momx_6;
  double momx_7 = dg_state->dg_state_momx_7;
  double momx_8 = dg_state->dg_state_momx_8;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momy_3 = dg_state->dg_state_momy_3;
  double momy_4 = dg_state->dg_state_momy_4;
  double momy_5 = dg_state->dg_state_momy_5;
  double momy_6 = dg_state->dg_state_momy_6;
  double momy_7 = dg_state->dg_state_momy_7;
  double momy_8 = dg_state->dg_state_momy_8;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double momz_3 = dg_state->dg_state_momz_3;
  double momz_4 = dg_state->dg_state_momz_4;
  double momz_5 = dg_state->dg_state_momz_5;
  double momz_6 = dg_state->dg_state_momz_6;
  double momz_7 = dg_state->dg_state_momz_7;
  double momz_8 = dg_state->dg_state_momz_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double energy_3 = dg_state->dg_state_energy_3;
  double energy_4 = dg_state->dg_state_energy_4;
  double energy_5 = dg_state->dg_state_energy_5;
  double energy_6 = dg_state->dg_state_energy_6;
  double energy_7 = dg_state->dg_state_energy_7;
  double energy_8 = dg_state->dg_state_energy_8;

  right_reconstruction->dg_reconstruction_rho = (((rho_0 + rho_3) + rho_6) + (xi * ((rho_1 + rho_4) + rho_7)) + ((0.5 *
    ((3.0 * xi * xi) - 1.0)) * ((rho_2 + rho_5) + rho_8)));
  right_reconstruction->dg_reconstruction_momx = (((momx_0 + momx_3) + momx_6) + (xi * ((momx_1 + momx_4) + momx_7)) +
    ((0.5 * ((3.0 * xi * xi) - 1.0)) * ((momx_2 + momx_5) + momx_8)));
  right_reconstruction->dg_reconstruction_momy = (((momy_0 + momy_3) + momy_6) + (xi * ((momy_1 + momy_4) + momy_7)) +
    ((0.5 * ((3.0 * xi * xi) - 1.0)) * ((momy_2 + momy_5) + momy_8)));
  right_reconstruction->dg_reconstruction_momz = (((momz_0 + momz_3) + momz_6) + (xi * ((momz_1 + momz_4) + momz_7)) +
    ((0.5 * ((3.0 * xi * xi) - 1.0)) * ((momz_2 + momz_5) + momz_8)));
  right_reconstruction->dg_reconstruction_Bx = (((Bx_0 + Bx_3) + Bx_6) + (xi * ((Bx_1 + Bx_4) + Bx_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Bx_2 + Bx_5) + Bx_8)));
  right_reconstruction->dg_reconstruction_By = (((By_0 + By_3) + By_6) + (xi * ((By_1 + By_4) + By_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((By_2 + By_5) + By_8)));
  right_reconstruction->dg_reconstruction_Bz = (((Bz_0 + Bz_3) + Bz_6) + (xi * ((Bz_1 + Bz_4) + Bz_7)) + ((0.5 * ((3.0 *
    xi * xi) - 1.0)) * ((Bz_2 + Bz_5) + Bz_8)));
  right_reconstruction->dg_reconstruction_energy = (((energy_0 + energy_3) + energy_6) + (xi * ((energy_1 + energy_4) +
    energy_7)) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * ((energy_2 + energy_5) + energy_8)));
}

static inline ideal_mhd_2d_p2_modal_dg_ideal_mhd_reconstruction_2D
create_left_reconstruction()
{
  ideal_mhd_2d_p2_modal_dg_ideal_mhd_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = ideal_mhd_2d_p2_modal_dg_ideal_mhd_x_left_reconstruction;
  left_reconstruction.y_dg_reconstruction = ideal_mhd_2d_p2_modal_dg_ideal_mhd_y_left_reconstruction;

  return left_reconstruction;
}

static inline ideal_mhd_2d_p2_modal_dg_ideal_mhd_reconstruction_2D
create_right_reconstruction()
{
  ideal_mhd_2d_p2_modal_dg_ideal_mhd_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = ideal_mhd_2d_p2_modal_dg_ideal_mhd_x_right_reconstruction;
  right_reconstruction.y_dg_reconstruction = ideal_mhd_2d_p2_modal_dg_ideal_mhd_y_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_rho_0;
  double dg_volume_integral_rho_1;
  double dg_volume_integral_rho_2;
  double dg_volume_integral_rho_3;
  double dg_volume_integral_rho_4;
  double dg_volume_integral_rho_5;
  double dg_volume_integral_rho_6;
  double dg_volume_integral_rho_7;
  double dg_volume_integral_rho_8;
  double dg_volume_integral_momx_0;
  double dg_volume_integral_momx_1;
  double dg_volume_integral_momx_2;
  double dg_volume_integral_momx_3;
  double dg_volume_integral_momx_4;
  double dg_volume_integral_momx_5;
  double dg_volume_integral_momx_6;
  double dg_volume_integral_momx_7;
  double dg_volume_integral_momx_8;
  double dg_volume_integral_momy_0;
  double dg_volume_integral_momy_1;
  double dg_volume_integral_momy_2;
  double dg_volume_integral_momy_3;
  double dg_volume_integral_momy_4;
  double dg_volume_integral_momy_5;
  double dg_volume_integral_momy_6;
  double dg_volume_integral_momy_7;
  double dg_volume_integral_momy_8;
  double dg_volume_integral_momz_0;
  double dg_volume_integral_momz_1;
  double dg_volume_integral_momz_2;
  double dg_volume_integral_momz_3;
  double dg_volume_integral_momz_4;
  double dg_volume_integral_momz_5;
  double dg_volume_integral_momz_6;
  double dg_volume_integral_momz_7;
  double dg_volume_integral_momz_8;
  double dg_volume_integral_Bx_0;
  double dg_volume_integral_Bx_1;
  double dg_volume_integral_Bx_2;
  double dg_volume_integral_Bx_3;
  double dg_volume_integral_Bx_4;
  double dg_volume_integral_Bx_5;
  double dg_volume_integral_Bx_6;
  double dg_volume_integral_Bx_7;
  double dg_volume_integral_Bx_8;
  double dg_volume_integral_By_0;
  double dg_volume_integral_By_1;
  double dg_volume_integral_By_2;
  double dg_volume_integral_By_3;
  double dg_volume_integral_By_4;
  double dg_volume_integral_By_5;
  double dg_volume_integral_By_6;
  double dg_volume_integral_By_7;
  double dg_volume_integral_By_8;
  double dg_volume_integral_Bz_0;
  double dg_volume_integral_Bz_1;
  double dg_volume_integral_Bz_2;
  double dg_volume_integral_Bz_3;
  double dg_volume_integral_Bz_4;
  double dg_volume_integral_Bz_5;
  double dg_volume_integral_Bz_6;
  double dg_volume_integral_Bz_7;
  double dg_volume_integral_Bz_8;
  double dg_volume_integral_energy_0;
  double dg_volume_integral_energy_1;
  double dg_volume_integral_energy_2;
  double dg_volume_integral_energy_3;
  double dg_volume_integral_energy_4;
  double dg_volume_integral_energy_5;
  double dg_volume_integral_energy_6;
  double dg_volume_integral_energy_7;
  double dg_volume_integral_energy_8;
} ideal_mhd_2d_p2_modal_dg_ideal_mhd_volume_integral;

typedef struct {
  void (*x_volume_integral)(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
    const ideal_mhd_2d_p2_modal_dg_ideal_mhd_state *dg_state, ideal_mhd_2d_p2_modal_dg_ideal_mhd_volume_integral *volume_integral);
  void (*y_volume_integral)(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
    const ideal_mhd_2d_p2_modal_dg_ideal_mhd_state *dg_state, ideal_mhd_2d_p2_modal_dg_ideal_mhd_volume_integral *volume_integral);
} ideal_mhd_2d_p2_modal_dg_ideal_mhd_volume_integrals_2D;

static inline void
ideal_mhd_2d_p2_modal_dg_ideal_mhd_x_volume_integral(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
  const ideal_mhd_2d_p2_modal_dg_ideal_mhd_state *dg_state, ideal_mhd_2d_p2_modal_dg_ideal_mhd_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho_0 = dg_state->dg_state_rho_0;
  double rho_1 = dg_state->dg_state_rho_1;
  double rho_2 = dg_state->dg_state_rho_2;
  double rho_3 = dg_state->dg_state_rho_3;
  double rho_4 = dg_state->dg_state_rho_4;
  double rho_5 = dg_state->dg_state_rho_5;
  double rho_6 = dg_state->dg_state_rho_6;
  double rho_7 = dg_state->dg_state_rho_7;
  double rho_8 = dg_state->dg_state_rho_8;
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momx_3 = dg_state->dg_state_momx_3;
  double momx_4 = dg_state->dg_state_momx_4;
  double momx_5 = dg_state->dg_state_momx_5;
  double momx_6 = dg_state->dg_state_momx_6;
  double momx_7 = dg_state->dg_state_momx_7;
  double momx_8 = dg_state->dg_state_momx_8;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momy_3 = dg_state->dg_state_momy_3;
  double momy_4 = dg_state->dg_state_momy_4;
  double momy_5 = dg_state->dg_state_momy_5;
  double momy_6 = dg_state->dg_state_momy_6;
  double momy_7 = dg_state->dg_state_momy_7;
  double momy_8 = dg_state->dg_state_momy_8;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double momz_3 = dg_state->dg_state_momz_3;
  double momz_4 = dg_state->dg_state_momz_4;
  double momz_5 = dg_state->dg_state_momz_5;
  double momz_6 = dg_state->dg_state_momz_6;
  double momz_7 = dg_state->dg_state_momz_7;
  double momz_8 = dg_state->dg_state_momz_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double energy_3 = dg_state->dg_state_energy_3;
  double energy_4 = dg_state->dg_state_energy_4;
  double energy_5 = dg_state->dg_state_energy_5;
  double energy_6 = dg_state->dg_state_energy_6;
  double energy_7 = dg_state->dg_state_energy_7;
  double energy_8 = dg_state->dg_state_energy_8;
  double expr1 = (5.0 / 9.0);
  double expr2 = (1.0 * 1.0 * momx_0);
  double expr3 = sqrt((3.0 / 5.0));
  double expr4 = -(expr3);
  double expr5 = (expr4 * 1.0 * momx_1);
  double expr6 = (0.4 * 1.0 * momx_2);
  double expr7 = (1.0 * expr4 * momx_3);
  double expr8 = (0.4 * expr4 * momx_5);
  double expr9 = (1.0 * 0.4 * momx_6);
  double expr10 = (expr4 * 0.4 * momx_7);
  double expr11 = (0.4 * 0.4 * momx_8);
  double expr12 = (expr2 + expr5 + expr6 + expr7 + (expr4 * expr4 * momx_4) + expr8 + expr9 + expr10 + expr11);
  double expr13 = (8.0 / 9.0);
  double expr14 = (0.0 * 1.0 * momx_1);
  double expr15 = (-0.5 * 1.0 * momx_2);
  double expr16 = (0.0 * 0.4 * momx_7);
  double expr17 = (-0.5 * 0.4 * momx_8);
  double expr18 = (expr2 + expr14 + expr15 + expr7 + (0.0 * expr4 * momx_4) + (-0.5 * expr4 * momx_5) + expr9 + expr16 +
    expr17);
  double expr19 = (expr3 * 1.0 * momx_1);
  double expr20 = (expr3 * 0.4 * momx_7);
  double expr21 = (expr2 + expr19 + expr6 + expr7 + (expr3 * expr4 * momx_4) + expr8 + expr9 + expr20 + expr11);
  double expr22 = (1.0 * 0.0 * momx_3);
  double expr23 = (0.4 * 0.0 * momx_5);
  double expr24 = (1.0 * -0.5 * momx_6);
  double expr25 = (0.4 * -0.5 * momx_8);
  double expr26 = (expr2 + expr5 + expr6 + expr22 + (expr4 * 0.0 * momx_4) + expr23 + expr24 + (expr4 * -0.5 * momx_7) +
    expr25);
  double expr27 = (expr2 + expr14 + expr15 + expr22 + (0.0 * 0.0 * momx_4) + (-0.5 * 0.0 * momx_5) + expr24 + (0.0 *
    -0.5 * momx_7) + (-0.5 * -0.5 * momx_8));
  double expr28 = (expr2 + expr19 + expr6 + expr22 + (expr3 * 0.0 * momx_4) + expr23 + expr24 + (expr3 * -0.5 * momx_7)
    + expr25);
  double expr29 = (1.0 * expr3 * momx_3);
  double expr30 = (0.4 * expr3 * momx_5);
  double expr31 = (expr2 + expr5 + expr6 + expr29 + (expr4 * expr3 * momx_4) + expr30 + expr9 + expr10 + expr11);
  double expr32 = (expr2 + expr14 + expr15 + expr29 + (0.0 * expr3 * momx_4) + (-0.5 * expr3 * momx_5) + expr9 + expr16
    + expr17);
  double expr33 = (expr2 + expr19 + expr6 + expr29 + (expr3 * expr3 * momx_4) + expr30 + expr9 + expr20 + expr11);
  double expr34 = (1.0 * 1.0 * rho_0);
  double expr35 = (expr4 * 1.0 * rho_1);
  double expr36 = (0.4 * 1.0 * rho_2);
  double expr37 = (1.0 * expr4 * rho_3);
  double expr38 = (0.4 * expr4 * rho_5);
  double expr39 = (1.0 * 0.4 * rho_6);
  double expr40 = (expr4 * 0.4 * rho_7);
  double expr41 = (0.4 * 0.4 * rho_8);
  double expr42 = (expr34 + expr35 + expr36 + expr37 + (expr4 * expr4 * rho_4) + expr38 + expr39 + expr40 + expr41);
  double expr43 = ((expr12 * expr12) / expr42);
  double expr44 = (gas_gamma - 1.0);
  double expr45 = (1.0 * 1.0 * energy_0);
  double expr46 = (expr4 * 1.0 * energy_1);
  double expr47 = (0.4 * 1.0 * energy_2);
  double expr48 = (1.0 * expr4 * energy_3);
  double expr49 = (0.4 * expr4 * energy_5);
  double expr50 = (1.0 * 0.4 * energy_6);
  double expr51 = (expr4 * 0.4 * energy_7);
  double expr52 = (0.4 * 0.4 * energy_8);
  double expr53 = (expr45 + expr46 + expr47 + expr48 + (expr4 * expr4 * energy_4) + expr49 + expr50 + expr51 + expr52);
  double expr54 = (1.0 * 1.0 * momy_0);
  double expr55 = (expr4 * 1.0 * momy_1);
  double expr56 = (0.4 * 1.0 * momy_2);
  double expr57 = (1.0 * expr4 * momy_3);
  double expr58 = (0.4 * expr4 * momy_5);
  double expr59 = (1.0 * 0.4 * momy_6);
  double expr60 = (expr4 * 0.4 * momy_7);
  double expr61 = (0.4 * 0.4 * momy_8);
  double expr62 = (expr54 + expr55 + expr56 + expr57 + (expr4 * expr4 * momy_4) + expr58 + expr59 + expr60 + expr61);
  double expr63 = ((expr62 * expr62) / expr42);
  double expr64 = (1.0 * 1.0 * momz_0);
  double expr65 = (expr4 * 1.0 * momz_1);
  double expr66 = (0.4 * 1.0 * momz_2);
  double expr67 = (1.0 * expr4 * momz_3);
  double expr68 = (0.4 * expr4 * momz_5);
  double expr69 = (1.0 * 0.4 * momz_6);
  double expr70 = (expr4 * 0.4 * momz_7);
  double expr71 = (0.4 * 0.4 * momz_8);
  double expr72 = (expr64 + expr65 + expr66 + expr67 + (expr4 * expr4 * momz_4) + expr68 + expr69 + expr70 + expr71);
  double expr73 = (1.0 * 1.0 * Bx_0);
  double expr74 = (expr4 * 1.0 * Bx_1);
  double expr75 = (0.4 * 1.0 * Bx_2);
  double expr76 = (1.0 * expr4 * Bx_3);
  double expr77 = (0.4 * expr4 * Bx_5);
  double expr78 = (1.0 * 0.4 * Bx_6);
  double expr79 = (expr4 * 0.4 * Bx_7);
  double expr80 = (0.4 * 0.4 * Bx_8);
  double expr81 = (expr73 + expr74 + expr75 + expr76 + (expr4 * expr4 * Bx_4) + expr77 + expr78 + expr79 + expr80);
  double expr82 = (expr81 * expr81);
  double expr83 = (1.0 * 1.0 * By_0);
  double expr84 = (expr4 * 1.0 * By_1);
  double expr85 = (0.4 * 1.0 * By_2);
  double expr86 = (1.0 * expr4 * By_3);
  double expr87 = (0.4 * expr4 * By_5);
  double expr88 = (1.0 * 0.4 * By_6);
  double expr89 = (expr4 * 0.4 * By_7);
  double expr90 = (0.4 * 0.4 * By_8);
  double expr91 = (expr83 + expr84 + expr85 + expr86 + (expr4 * expr4 * By_4) + expr87 + expr88 + expr89 + expr90);
  double expr92 = (expr91 * expr91);
  double expr93 = (1.0 * 1.0 * Bz_0);
  double expr94 = (expr4 * 1.0 * Bz_1);
  double expr95 = (0.4 * 1.0 * Bz_2);
  double expr96 = (1.0 * expr4 * Bz_3);
  double expr97 = (0.4 * expr4 * Bz_5);
  double expr98 = (1.0 * 0.4 * Bz_6);
  double expr99 = (expr4 * 0.4 * Bz_7);
  double expr100 = (0.4 * 0.4 * Bz_8);
  double expr101 = (expr93 + expr94 + expr95 + expr96 + (expr4 * expr4 * Bz_4) + expr97 + expr98 + expr99 + expr100);
  double expr102 = (0.5 * (expr82 + expr92 + (expr101 * expr101)));
  double expr103 = ((expr44 * (expr53 - ((0.5 * (expr43 + expr63 + ((expr72 * expr72) / expr42))) + expr102))) +
    expr102);
  double expr104 = ((expr43 + expr103) - expr82);
  double expr105 = (0.0 * 1.0 * rho_1);
  double expr106 = (-0.5 * 1.0 * rho_2);
  double expr107 = (0.0 * 0.4 * rho_7);
  double expr108 = (-0.5 * 0.4 * rho_8);
  double expr109 = (expr34 + expr105 + expr106 + expr37 + (0.0 * expr4 * rho_4) + (-0.5 * expr4 * rho_5) + expr39 +
    expr107 + expr108);
  double expr110 = ((expr18 * expr18) / expr109);
  double expr111 = (0.0 * 1.0 * energy_1);
  double expr112 = (-0.5 * 1.0 * energy_2);
  double expr113 = (0.0 * 0.4 * energy_7);
  double expr114 = (-0.5 * 0.4 * energy_8);
  double expr115 = (expr45 + expr111 + expr112 + expr48 + (0.0 * expr4 * energy_4) + (-0.5 * expr4 * energy_5) + expr50
    + expr113 + expr114);
  double expr116 = (0.0 * 1.0 * momy_1);
  double expr117 = (-0.5 * 1.0 * momy_2);
  double expr118 = (0.0 * 0.4 * momy_7);
  double expr119 = (-0.5 * 0.4 * momy_8);
  double expr120 = (expr54 + expr116 + expr117 + expr57 + (0.0 * expr4 * momy_4) + (-0.5 * expr4 * momy_5) + expr59 +
    expr118 + expr119);
  double expr121 = ((expr120 * expr120) / expr109);
  double expr122 = (0.0 * 1.0 * momz_1);
  double expr123 = (-0.5 * 1.0 * momz_2);
  double expr124 = (0.0 * 0.4 * momz_7);
  double expr125 = (-0.5 * 0.4 * momz_8);
  double expr126 = (expr64 + expr122 + expr123 + expr67 + (0.0 * expr4 * momz_4) + (-0.5 * expr4 * momz_5) + expr69 +
    expr124 + expr125);
  double expr127 = (0.0 * 1.0 * Bx_1);
  double expr128 = (-0.5 * 1.0 * Bx_2);
  double expr129 = (0.0 * 0.4 * Bx_7);
  double expr130 = (-0.5 * 0.4 * Bx_8);
  double expr131 = (expr73 + expr127 + expr128 + expr76 + (0.0 * expr4 * Bx_4) + (-0.5 * expr4 * Bx_5) + expr78 +
    expr129 + expr130);
  double expr132 = (expr131 * expr131);
  double expr133 = (0.0 * 1.0 * By_1);
  double expr134 = (-0.5 * 1.0 * By_2);
  double expr135 = (0.0 * 0.4 * By_7);
  double expr136 = (-0.5 * 0.4 * By_8);
  double expr137 = (expr83 + expr133 + expr134 + expr86 + (0.0 * expr4 * By_4) + (-0.5 * expr4 * By_5) + expr88 +
    expr135 + expr136);
  double expr138 = (expr137 * expr137);
  double expr139 = (0.0 * 1.0 * Bz_1);
  double expr140 = (-0.5 * 1.0 * Bz_2);
  double expr141 = (0.0 * 0.4 * Bz_7);
  double expr142 = (-0.5 * 0.4 * Bz_8);
  double expr143 = (expr93 + expr139 + expr140 + expr96 + (0.0 * expr4 * Bz_4) + (-0.5 * expr4 * Bz_5) + expr98 +
    expr141 + expr142);
  double expr144 = (0.5 * (expr132 + expr138 + (expr143 * expr143)));
  double expr145 = ((expr44 * (expr115 - ((0.5 * (expr110 + expr121 + ((expr126 * expr126) / expr109))) + expr144))) +
    expr144);
  double expr146 = ((expr110 + expr145) - expr132);
  double expr147 = (expr3 * 1.0 * rho_1);
  double expr148 = (expr3 * 0.4 * rho_7);
  double expr149 = (expr34 + expr147 + expr36 + expr37 + (expr3 * expr4 * rho_4) + expr38 + expr39 + expr148 + expr41);
  double expr150 = ((expr21 * expr21) / expr149);
  double expr151 = (expr3 * 1.0 * energy_1);
  double expr152 = (expr3 * 0.4 * energy_7);
  double expr153 = (expr45 + expr151 + expr47 + expr48 + (expr3 * expr4 * energy_4) + expr49 + expr50 + expr152 +
    expr52);
  double expr154 = (expr3 * 1.0 * momy_1);
  double expr155 = (expr3 * 0.4 * momy_7);
  double expr156 = (expr54 + expr154 + expr56 + expr57 + (expr3 * expr4 * momy_4) + expr58 + expr59 + expr155 + expr61);
  double expr157 = ((expr156 * expr156) / expr149);
  double expr158 = (expr3 * 1.0 * momz_1);
  double expr159 = (expr3 * 0.4 * momz_7);
  double expr160 = (expr64 + expr158 + expr66 + expr67 + (expr3 * expr4 * momz_4) + expr68 + expr69 + expr159 + expr71);
  double expr161 = (expr3 * 1.0 * Bx_1);
  double expr162 = (expr3 * 0.4 * Bx_7);
  double expr163 = (expr73 + expr161 + expr75 + expr76 + (expr3 * expr4 * Bx_4) + expr77 + expr78 + expr162 + expr80);
  double expr164 = (expr163 * expr163);
  double expr165 = (expr3 * 1.0 * By_1);
  double expr166 = (expr3 * 0.4 * By_7);
  double expr167 = (expr83 + expr165 + expr85 + expr86 + (expr3 * expr4 * By_4) + expr87 + expr88 + expr166 + expr90);
  double expr168 = (expr167 * expr167);
  double expr169 = (expr3 * 1.0 * Bz_1);
  double expr170 = (expr3 * 0.4 * Bz_7);
  double expr171 = (expr93 + expr169 + expr95 + expr96 + (expr3 * expr4 * Bz_4) + expr97 + expr98 + expr170 + expr100);
  double expr172 = (0.5 * (expr164 + expr168 + (expr171 * expr171)));
  double expr173 = ((expr44 * (expr153 - ((0.5 * (expr150 + expr157 + ((expr160 * expr160) / expr149))) + expr172))) +
    expr172);
  double expr174 = ((expr150 + expr173) - expr164);
  double expr175 = (1.0 * 0.0 * rho_3);
  double expr176 = (0.4 * 0.0 * rho_5);
  double expr177 = (1.0 * -0.5 * rho_6);
  double expr178 = (0.4 * -0.5 * rho_8);
  double expr179 = (expr34 + expr35 + expr36 + expr175 + (expr4 * 0.0 * rho_4) + expr176 + expr177 + (expr4 * -0.5 *
    rho_7) + expr178);
  double expr180 = ((expr26 * expr26) / expr179);
  double expr181 = (1.0 * 0.0 * energy_3);
  double expr182 = (0.4 * 0.0 * energy_5);
  double expr183 = (1.0 * -0.5 * energy_6);
  double expr184 = (0.4 * -0.5 * energy_8);
  double expr185 = (expr45 + expr46 + expr47 + expr181 + (expr4 * 0.0 * energy_4) + expr182 + expr183 + (expr4 * -0.5 *
    energy_7) + expr184);
  double expr186 = (1.0 * 0.0 * momy_3);
  double expr187 = (0.4 * 0.0 * momy_5);
  double expr188 = (1.0 * -0.5 * momy_6);
  double expr189 = (0.4 * -0.5 * momy_8);
  double expr190 = (expr54 + expr55 + expr56 + expr186 + (expr4 * 0.0 * momy_4) + expr187 + expr188 + (expr4 * -0.5 *
    momy_7) + expr189);
  double expr191 = ((expr190 * expr190) / expr179);
  double expr192 = (1.0 * 0.0 * momz_3);
  double expr193 = (0.4 * 0.0 * momz_5);
  double expr194 = (1.0 * -0.5 * momz_6);
  double expr195 = (0.4 * -0.5 * momz_8);
  double expr196 = (expr64 + expr65 + expr66 + expr192 + (expr4 * 0.0 * momz_4) + expr193 + expr194 + (expr4 * -0.5 *
    momz_7) + expr195);
  double expr197 = (1.0 * 0.0 * Bx_3);
  double expr198 = (0.4 * 0.0 * Bx_5);
  double expr199 = (1.0 * -0.5 * Bx_6);
  double expr200 = (0.4 * -0.5 * Bx_8);
  double expr201 = (expr73 + expr74 + expr75 + expr197 + (expr4 * 0.0 * Bx_4) + expr198 + expr199 + (expr4 * -0.5 *
    Bx_7) + expr200);
  double expr202 = (expr201 * expr201);
  double expr203 = (1.0 * 0.0 * By_3);
  double expr204 = (0.4 * 0.0 * By_5);
  double expr205 = (1.0 * -0.5 * By_6);
  double expr206 = (0.4 * -0.5 * By_8);
  double expr207 = (expr83 + expr84 + expr85 + expr203 + (expr4 * 0.0 * By_4) + expr204 + expr205 + (expr4 * -0.5 *
    By_7) + expr206);
  double expr208 = (expr207 * expr207);
  double expr209 = (1.0 * 0.0 * Bz_3);
  double expr210 = (0.4 * 0.0 * Bz_5);
  double expr211 = (1.0 * -0.5 * Bz_6);
  double expr212 = (0.4 * -0.5 * Bz_8);
  double expr213 = (expr93 + expr94 + expr95 + expr209 + (expr4 * 0.0 * Bz_4) + expr210 + expr211 + (expr4 * -0.5 *
    Bz_7) + expr212);
  double expr214 = (0.5 * (expr202 + expr208 + (expr213 * expr213)));
  double expr215 = ((expr44 * (expr185 - ((0.5 * (expr180 + expr191 + ((expr196 * expr196) / expr179))) + expr214))) +
    expr214);
  double expr216 = ((expr180 + expr215) - expr202);
  double expr217 = (expr34 + expr105 + expr106 + expr175 + (0.0 * 0.0 * rho_4) + (-0.5 * 0.0 * rho_5) + expr177 + (0.0 *
    -0.5 * rho_7) + (-0.5 * -0.5 * rho_8));
  double expr218 = ((expr27 * expr27) / expr217);
  double expr219 = (expr45 + expr111 + expr112 + expr181 + (0.0 * 0.0 * energy_4) + (-0.5 * 0.0 * energy_5) + expr183 +
    (0.0 * -0.5 * energy_7) + (-0.5 * -0.5 * energy_8));
  double expr220 = (expr54 + expr116 + expr117 + expr186 + (0.0 * 0.0 * momy_4) + (-0.5 * 0.0 * momy_5) + expr188 + (0.0
    * -0.5 * momy_7) + (-0.5 * -0.5 * momy_8));
  double expr221 = ((expr220 * expr220) / expr217);
  double expr222 = (expr64 + expr122 + expr123 + expr192 + (0.0 * 0.0 * momz_4) + (-0.5 * 0.0 * momz_5) + expr194 + (0.0
    * -0.5 * momz_7) + (-0.5 * -0.5 * momz_8));
  double expr223 = (expr73 + expr127 + expr128 + expr197 + (0.0 * 0.0 * Bx_4) + (-0.5 * 0.0 * Bx_5) + expr199 + (0.0 *
    -0.5 * Bx_7) + (-0.5 * -0.5 * Bx_8));
  double expr224 = (expr223 * expr223);
  double expr225 = (expr83 + expr133 + expr134 + expr203 + (0.0 * 0.0 * By_4) + (-0.5 * 0.0 * By_5) + expr205 + (0.0 *
    -0.5 * By_7) + (-0.5 * -0.5 * By_8));
  double expr226 = (expr225 * expr225);
  double expr227 = (expr93 + expr139 + expr140 + expr209 + (0.0 * 0.0 * Bz_4) + (-0.5 * 0.0 * Bz_5) + expr211 + (0.0 *
    -0.5 * Bz_7) + (-0.5 * -0.5 * Bz_8));
  double expr228 = (0.5 * (expr224 + expr226 + (expr227 * expr227)));
  double expr229 = ((expr44 * (expr219 - ((0.5 * (expr218 + expr221 + ((expr222 * expr222) / expr217))) + expr228))) +
    expr228);
  double expr230 = ((expr218 + expr229) - expr224);
  double expr231 = (expr34 + expr147 + expr36 + expr175 + (expr3 * 0.0 * rho_4) + expr176 + expr177 + (expr3 * -0.5 *
    rho_7) + expr178);
  double expr232 = ((expr28 * expr28) / expr231);
  double expr233 = (expr45 + expr151 + expr47 + expr181 + (expr3 * 0.0 * energy_4) + expr182 + expr183 + (expr3 * -0.5 *
    energy_7) + expr184);
  double expr234 = (expr54 + expr154 + expr56 + expr186 + (expr3 * 0.0 * momy_4) + expr187 + expr188 + (expr3 * -0.5 *
    momy_7) + expr189);
  double expr235 = ((expr234 * expr234) / expr231);
  double expr236 = (expr64 + expr158 + expr66 + expr192 + (expr3 * 0.0 * momz_4) + expr193 + expr194 + (expr3 * -0.5 *
    momz_7) + expr195);
  double expr237 = (expr73 + expr161 + expr75 + expr197 + (expr3 * 0.0 * Bx_4) + expr198 + expr199 + (expr3 * -0.5 *
    Bx_7) + expr200);
  double expr238 = (expr237 * expr237);
  double expr239 = (expr83 + expr165 + expr85 + expr203 + (expr3 * 0.0 * By_4) + expr204 + expr205 + (expr3 * -0.5 *
    By_7) + expr206);
  double expr240 = (expr239 * expr239);
  double expr241 = (expr93 + expr169 + expr95 + expr209 + (expr3 * 0.0 * Bz_4) + expr210 + expr211 + (expr3 * -0.5 *
    Bz_7) + expr212);
  double expr242 = (0.5 * (expr238 + expr240 + (expr241 * expr241)));
  double expr243 = ((expr44 * (expr233 - ((0.5 * (expr232 + expr235 + ((expr236 * expr236) / expr231))) + expr242))) +
    expr242);
  double expr244 = ((expr232 + expr243) - expr238);
  double expr245 = (1.0 * expr3 * rho_3);
  double expr246 = (0.4 * expr3 * rho_5);
  double expr247 = (expr34 + expr35 + expr36 + expr245 + (expr4 * expr3 * rho_4) + expr246 + expr39 + expr40 + expr41);
  double expr248 = ((expr31 * expr31) / expr247);
  double expr249 = (1.0 * expr3 * energy_3);
  double expr250 = (0.4 * expr3 * energy_5);
  double expr251 = (expr45 + expr46 + expr47 + expr249 + (expr4 * expr3 * energy_4) + expr250 + expr50 + expr51 +
    expr52);
  double expr252 = (1.0 * expr3 * momy_3);
  double expr253 = (0.4 * expr3 * momy_5);
  double expr254 = (expr54 + expr55 + expr56 + expr252 + (expr4 * expr3 * momy_4) + expr253 + expr59 + expr60 + expr61);
  double expr255 = ((expr254 * expr254) / expr247);
  double expr256 = (1.0 * expr3 * momz_3);
  double expr257 = (0.4 * expr3 * momz_5);
  double expr258 = (expr64 + expr65 + expr66 + expr256 + (expr4 * expr3 * momz_4) + expr257 + expr69 + expr70 + expr71);
  double expr259 = (1.0 * expr3 * Bx_3);
  double expr260 = (0.4 * expr3 * Bx_5);
  double expr261 = (expr73 + expr74 + expr75 + expr259 + (expr4 * expr3 * Bx_4) + expr260 + expr78 + expr79 + expr80);
  double expr262 = (expr261 * expr261);
  double expr263 = (1.0 * expr3 * By_3);
  double expr264 = (0.4 * expr3 * By_5);
  double expr265 = (expr83 + expr84 + expr85 + expr263 + (expr4 * expr3 * By_4) + expr264 + expr88 + expr89 + expr90);
  double expr266 = (expr265 * expr265);
  double expr267 = (1.0 * expr3 * Bz_3);
  double expr268 = (0.4 * expr3 * Bz_5);
  double expr269 = (expr93 + expr94 + expr95 + expr267 + (expr4 * expr3 * Bz_4) + expr268 + expr98 + expr99 + expr100);
  double expr270 = (0.5 * (expr262 + expr266 + (expr269 * expr269)));
  double expr271 = ((expr44 * (expr251 - ((0.5 * (expr248 + expr255 + ((expr258 * expr258) / expr247))) + expr270))) +
    expr270);
  double expr272 = ((expr248 + expr271) - expr262);
  double expr273 = (expr34 + expr105 + expr106 + expr245 + (0.0 * expr3 * rho_4) + (-0.5 * expr3 * rho_5) + expr39 +
    expr107 + expr108);
  double expr274 = ((expr32 * expr32) / expr273);
  double expr275 = (expr45 + expr111 + expr112 + expr249 + (0.0 * expr3 * energy_4) + (-0.5 * expr3 * energy_5) + expr50
    + expr113 + expr114);
  double expr276 = (expr54 + expr116 + expr117 + expr252 + (0.0 * expr3 * momy_4) + (-0.5 * expr3 * momy_5) + expr59 +
    expr118 + expr119);
  double expr277 = ((expr276 * expr276) / expr273);
  double expr278 = (expr64 + expr122 + expr123 + expr256 + (0.0 * expr3 * momz_4) + (-0.5 * expr3 * momz_5) + expr69 +
    expr124 + expr125);
  double expr279 = (expr73 + expr127 + expr128 + expr259 + (0.0 * expr3 * Bx_4) + (-0.5 * expr3 * Bx_5) + expr78 +
    expr129 + expr130);
  double expr280 = (expr279 * expr279);
  double expr281 = (expr83 + expr133 + expr134 + expr263 + (0.0 * expr3 * By_4) + (-0.5 * expr3 * By_5) + expr88 +
    expr135 + expr136);
  double expr282 = (expr281 * expr281);
  double expr283 = (expr93 + expr139 + expr140 + expr267 + (0.0 * expr3 * Bz_4) + (-0.5 * expr3 * Bz_5) + expr98 +
    expr141 + expr142);
  double expr284 = (0.5 * (expr280 + expr282 + (expr283 * expr283)));
  double expr285 = ((expr44 * (expr275 - ((0.5 * (expr274 + expr277 + ((expr278 * expr278) / expr273))) + expr284))) +
    expr284);
  double expr286 = ((expr274 + expr285) - expr280);
  double expr287 = (expr34 + expr147 + expr36 + expr245 + (expr3 * expr3 * rho_4) + expr246 + expr39 + expr148 +
    expr41);
  double expr288 = ((expr33 * expr33) / expr287);
  double expr289 = (expr45 + expr151 + expr47 + expr249 + (expr3 * expr3 * energy_4) + expr250 + expr50 + expr152 +
    expr52);
  double expr290 = (expr54 + expr154 + expr56 + expr252 + (expr3 * expr3 * momy_4) + expr253 + expr59 + expr155 +
    expr61);
  double expr291 = ((expr290 * expr290) / expr287);
  double expr292 = (expr64 + expr158 + expr66 + expr256 + (expr3 * expr3 * momz_4) + expr257 + expr69 + expr159 +
    expr71);
  double expr293 = (expr73 + expr161 + expr75 + expr259 + (expr3 * expr3 * Bx_4) + expr260 + expr78 + expr162 + expr80);
  double expr294 = (expr293 * expr293);
  double expr295 = (expr83 + expr165 + expr85 + expr263 + (expr3 * expr3 * By_4) + expr264 + expr88 + expr166 + expr90);
  double expr296 = (expr295 * expr295);
  double expr297 = (expr93 + expr169 + expr95 + expr267 + (expr3 * expr3 * Bz_4) + expr268 + expr98 + expr170 +
    expr100);
  double expr298 = (0.5 * (expr294 + expr296 + (expr297 * expr297)));
  double expr299 = ((expr44 * (expr289 - ((0.5 * (expr288 + expr291 + ((expr292 * expr292) / expr287))) + expr298))) +
    expr298);
  double expr300 = ((expr288 + expr299) - expr294);
  double expr301 = (((expr12 * expr62) / expr42) - (expr81 * expr91));
  double expr302 = (((expr18 * expr120) / expr109) - (expr131 * expr137));
  double expr303 = (((expr21 * expr156) / expr149) - (expr163 * expr167));
  double expr304 = (((expr26 * expr190) / expr179) - (expr201 * expr207));
  double expr305 = (((expr27 * expr220) / expr217) - (expr223 * expr225));
  double expr306 = (((expr28 * expr234) / expr231) - (expr237 * expr239));
  double expr307 = (((expr31 * expr254) / expr247) - (expr261 * expr265));
  double expr308 = (((expr32 * expr276) / expr273) - (expr279 * expr281));
  double expr309 = (((expr33 * expr290) / expr287) - (expr293 * expr295));
  double expr310 = (((expr12 * expr72) / expr42) - (expr81 * expr101));
  double expr311 = (((expr18 * expr126) / expr109) - (expr131 * expr143));
  double expr312 = (((expr21 * expr160) / expr149) - (expr163 * expr171));
  double expr313 = (((expr26 * expr196) / expr179) - (expr201 * expr213));
  double expr314 = (((expr27 * expr222) / expr217) - (expr223 * expr227));
  double expr315 = (((expr28 * expr236) / expr231) - (expr237 * expr241));
  double expr316 = (((expr31 * expr258) / expr247) - (expr261 * expr269));
  double expr317 = (((expr32 * expr278) / expr273) - (expr279 * expr283));
  double expr318 = (((expr33 * expr292) / expr287) - (expr293 * expr297));
  double expr319 = (expr1 * expr1 * 1.0 * 1.0 * 0.0);
  double expr320 = (expr13 * expr1 * 1.0 * 1.0 * 0.0);
  double expr321 = (expr1 * expr13 * 1.0 * 1.0 * 0.0);
  double expr322 = (expr319 + expr320 + expr319 + expr321 + (expr13 * expr13 * 1.0 * 1.0 * 0.0) + expr321 + expr319 +
    expr320 + expr319);
  double expr323 = (expr12 / expr42);
  double expr324 = (expr91 * expr323);
  double expr325 = (expr62 / expr42);
  double expr326 = (expr81 * expr325);
  double expr327 = (expr324 - expr326);
  double expr328 = (expr18 / expr109);
  double expr329 = (expr137 * expr328);
  double expr330 = (expr120 / expr109);
  double expr331 = (expr131 * expr330);
  double expr332 = (expr329 - expr331);
  double expr333 = (expr21 / expr149);
  double expr334 = (expr167 * expr333);
  double expr335 = (expr156 / expr149);
  double expr336 = (expr163 * expr335);
  double expr337 = (expr334 - expr336);
  double expr338 = (expr26 / expr179);
  double expr339 = (expr207 * expr338);
  double expr340 = (expr190 / expr179);
  double expr341 = (expr201 * expr340);
  double expr342 = (expr339 - expr341);
  double expr343 = (expr27 / expr217);
  double expr344 = (expr225 * expr343);
  double expr345 = (expr220 / expr217);
  double expr346 = (expr223 * expr345);
  double expr347 = (expr344 - expr346);
  double expr348 = (expr28 / expr231);
  double expr349 = (expr239 * expr348);
  double expr350 = (expr234 / expr231);
  double expr351 = (expr237 * expr350);
  double expr352 = (expr349 - expr351);
  double expr353 = (expr31 / expr247);
  double expr354 = (expr265 * expr353);
  double expr355 = (expr254 / expr247);
  double expr356 = (expr261 * expr355);
  double expr357 = (expr354 - expr356);
  double expr358 = (expr32 / expr273);
  double expr359 = (expr281 * expr358);
  double expr360 = (expr276 / expr273);
  double expr361 = (expr279 * expr360);
  double expr362 = (expr359 - expr361);
  double expr363 = (expr33 / expr287);
  double expr364 = (expr295 * expr363);
  double expr365 = (expr290 / expr287);
  double expr366 = (expr293 * expr365);
  double expr367 = (expr364 - expr366);
  double expr368 = (expr72 / expr42);
  double expr369 = ((expr101 * expr323) - (expr81 * expr368));
  double expr370 = (expr126 / expr109);
  double expr371 = ((expr143 * expr328) - (expr131 * expr370));
  double expr372 = (expr160 / expr149);
  double expr373 = ((expr171 * expr333) - (expr163 * expr372));
  double expr374 = (expr196 / expr179);
  double expr375 = ((expr213 * expr338) - (expr201 * expr374));
  double expr376 = (expr222 / expr217);
  double expr377 = ((expr227 * expr343) - (expr223 * expr376));
  double expr378 = (expr236 / expr231);
  double expr379 = ((expr241 * expr348) - (expr237 * expr378));
  double expr380 = (expr258 / expr247);
  double expr381 = ((expr269 * expr353) - (expr261 * expr380));
  double expr382 = (expr278 / expr273);
  double expr383 = ((expr283 * expr358) - (expr279 * expr382));
  double expr384 = (expr292 / expr287);
  double expr385 = ((expr297 * expr363) - (expr293 * expr384));
  double expr386 = (expr53 + expr103);
  double expr387 = ((expr81 * expr323) + (expr91 * expr325) + (expr101 * expr368));
  double expr388 = ((expr386 * expr323) - (expr81 * expr387));
  double expr389 = (expr115 + expr145);
  double expr390 = ((expr131 * expr328) + (expr137 * expr330) + (expr143 * expr370));
  double expr391 = ((expr389 * expr328) - (expr131 * expr390));
  double expr392 = (expr153 + expr173);
  double expr393 = ((expr163 * expr333) + (expr167 * expr335) + (expr171 * expr372));
  double expr394 = ((expr392 * expr333) - (expr163 * expr393));
  double expr395 = (expr185 + expr215);
  double expr396 = ((expr201 * expr338) + (expr207 * expr340) + (expr213 * expr374));
  double expr397 = ((expr395 * expr338) - (expr201 * expr396));
  double expr398 = (expr219 + expr229);
  double expr399 = ((expr223 * expr343) + (expr225 * expr345) + (expr227 * expr376));
  double expr400 = ((expr398 * expr343) - (expr223 * expr399));
  double expr401 = (expr233 + expr243);
  double expr402 = ((expr237 * expr348) + (expr239 * expr350) + (expr241 * expr378));
  double expr403 = ((expr401 * expr348) - (expr237 * expr402));
  double expr404 = (expr251 + expr271);
  double expr405 = ((expr261 * expr353) + (expr265 * expr355) + (expr269 * expr380));
  double expr406 = ((expr404 * expr353) - (expr261 * expr405));
  double expr407 = (expr275 + expr285);
  double expr408 = ((expr279 * expr358) + (expr281 * expr360) + (expr283 * expr382));
  double expr409 = ((expr407 * expr358) - (expr279 * expr408));
  double expr410 = (expr289 + expr299);
  double expr411 = ((expr293 * expr363) + (expr295 * expr365) + (expr297 * expr384));
  double expr412 = ((expr410 * expr363) - (expr293 * expr411));
  double expr413 = (-3.0 * expr3);
  double expr414 = (3.0 * expr3);
  double expr415 = (expr1 * expr1 * expr413 * 1.0 * 0.0);
  double expr416 = (expr13 * expr1 * 0.0 * 1.0 * 0.0);
  double expr417 = (expr1 * expr1 * expr414 * 1.0 * 0.0);
  double expr418 = (expr13 * expr13 * 0.0 * 1.0 * 0.0);
  double expr419 = (expr1 * expr1 * 1.0 * expr4 * 0.0);
  double expr420 = (expr1 * expr13 * 1.0 * 0.0 * 0.0);
  double expr421 = (expr13 * expr13 * 1.0 * 0.0 * 0.0);
  double expr422 = (expr1 * expr1 * 1.0 * expr3 * 0.0);
  double expr423 = (expr13 * expr13 * 0.0 * 0.0 * 0.0);
  double expr424 = (expr1 * expr1 * 1.0 * 0.4 * 0.0);
  double expr425 = (expr13 * expr1 * 1.0 * 0.4 * 0.0);
  double expr426 = (expr1 * expr13 * 1.0 * -0.5 * 0.0);
  double expr427 = (expr1 * expr1 * expr413 * 0.4 * 0.0);
  double expr428 = (expr13 * expr1 * 0.0 * 0.4 * 0.0);
  double expr429 = (expr1 * expr1 * expr414 * 0.4 * 0.0);
  double expr430 = (((expr62 * expr12) / expr42) - (expr91 * expr81));
  double expr431 = (((expr120 * expr18) / expr109) - (expr137 * expr131));
  double expr432 = (((expr156 * expr21) / expr149) - (expr167 * expr163));
  double expr433 = (((expr190 * expr26) / expr179) - (expr207 * expr201));
  double expr434 = (((expr220 * expr27) / expr217) - (expr225 * expr223));
  double expr435 = (((expr234 * expr28) / expr231) - (expr239 * expr237));
  double expr436 = (((expr254 * expr31) / expr247) - (expr265 * expr261));
  double expr437 = (((expr276 * expr32) / expr273) - (expr281 * expr279));
  double expr438 = (((expr290 * expr33) / expr287) - (expr295 * expr293));
  double expr439 = ((expr63 + expr103) - expr92);
  double expr440 = ((expr121 + expr145) - expr138);
  double expr441 = ((expr157 + expr173) - expr168);
  double expr442 = ((expr191 + expr215) - expr208);
  double expr443 = ((expr221 + expr229) - expr226);
  double expr444 = ((expr235 + expr243) - expr240);
  double expr445 = ((expr255 + expr271) - expr266);
  double expr446 = ((expr277 + expr285) - expr282);
  double expr447 = ((expr291 + expr299) - expr296);
  double expr448 = (((expr62 * expr72) / expr42) - (expr91 * expr101));
  double expr449 = (((expr120 * expr126) / expr109) - (expr137 * expr143));
  double expr450 = (((expr156 * expr160) / expr149) - (expr167 * expr171));
  double expr451 = (((expr190 * expr196) / expr179) - (expr207 * expr213));
  double expr452 = (((expr220 * expr222) / expr217) - (expr225 * expr227));
  double expr453 = (((expr234 * expr236) / expr231) - (expr239 * expr241));
  double expr454 = (((expr254 * expr258) / expr247) - (expr265 * expr269));
  double expr455 = (((expr276 * expr278) / expr273) - (expr281 * expr283));
  double expr456 = (((expr290 * expr292) / expr287) - (expr295 * expr297));
  double expr457 = (expr326 - expr324);
  double expr458 = (expr331 - expr329);
  double expr459 = (expr336 - expr334);
  double expr460 = (expr341 - expr339);
  double expr461 = (expr346 - expr344);
  double expr462 = (expr351 - expr349);
  double expr463 = (expr356 - expr354);
  double expr464 = (expr361 - expr359);
  double expr465 = (expr366 - expr364);
  double expr466 = ((expr101 * expr325) - (expr91 * expr368));
  double expr467 = ((expr143 * expr330) - (expr137 * expr370));
  double expr468 = ((expr171 * expr335) - (expr167 * expr372));
  double expr469 = ((expr213 * expr340) - (expr207 * expr374));
  double expr470 = ((expr227 * expr345) - (expr225 * expr376));
  double expr471 = ((expr241 * expr350) - (expr239 * expr378));
  double expr472 = ((expr269 * expr355) - (expr265 * expr380));
  double expr473 = ((expr283 * expr360) - (expr281 * expr382));
  double expr474 = ((expr297 * expr365) - (expr295 * expr384));
  double expr475 = ((expr386 * expr325) - (expr91 * expr387));
  double expr476 = ((expr389 * expr330) - (expr137 * expr390));
  double expr477 = ((expr392 * expr335) - (expr167 * expr393));
  double expr478 = ((expr395 * expr340) - (expr207 * expr396));
  double expr479 = ((expr398 * expr345) - (expr225 * expr399));
  double expr480 = ((expr401 * expr350) - (expr239 * expr402));
  double expr481 = ((expr404 * expr355) - (expr265 * expr405));
  double expr482 = ((expr407 * expr360) - (expr281 * expr408));
  double expr483 = ((expr410 * expr365) - (expr295 * expr411));
  double expr484 = (expr1 * expr1 * expr4 * 1.0 * 0.0);
  double expr485 = (expr1 * expr1 * expr3 * 1.0 * 0.0);
  double expr486 = (expr1 * expr1 * 0.4 * 1.0 * 0.0);
  double expr487 = (expr13 * expr1 * -0.5 * 1.0 * 0.0);
  double expr488 = (expr1 * expr13 * 0.4 * 1.0 * 0.0);
  double expr489 = (expr1 * expr1 * 1.0 * expr413 * 0.0);
  double expr490 = (expr1 * expr1 * 1.0 * expr414 * 0.0);
  double expr491 = (expr1 * expr1 * 0.4 * expr413 * 0.0);
  double expr492 = (expr1 * expr13 * 0.4 * 0.0 * 0.0);
  double expr493 = (expr1 * expr1 * 0.4 * expr414 * 0.0);

  volume_integral->dg_volume_integral_rho_0 = 0.0;
  volume_integral->dg_volume_integral_rho_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr12) + (expr13 * expr1 * 1.0 * 1.0 *
    expr18) + (expr1 * expr1 * 1.0 * 1.0 * expr21) + (expr1 * expr13 * 1.0 * 1.0 * expr26) + (expr13 * expr13 * 1.0 *
    1.0 * expr27) + (expr1 * expr13 * 1.0 * 1.0 * expr28) + (expr1 * expr1 * 1.0 * 1.0 * expr31) + (expr13 * expr1 * 1.0
    * 1.0 * expr32) + (expr1 * expr1 * 1.0 * 1.0 * expr33));
  volume_integral->dg_volume_integral_rho_2 = ((expr1 * expr1 * expr413 * 1.0 * expr12) + (expr13 * expr1 * 0.0 * 1.0 *
    expr18) + (expr1 * expr1 * expr414 * 1.0 * expr21) + (expr1 * expr13 * expr413 * 1.0 * expr26) + (expr13 * expr13 *
    0.0 * 1.0 * expr27) + (expr1 * expr13 * expr414 * 1.0 * expr28) + (expr1 * expr1 * expr413 * 1.0 * expr31) + (expr13
    * expr1 * 0.0 * 1.0 * expr32) + (expr1 * expr1 * expr414 * 1.0 * expr33));
  volume_integral->dg_volume_integral_rho_3 = 0.0;
  volume_integral->dg_volume_integral_rho_4 = ((expr1 * expr1 * 1.0 * expr4 * expr12) + (expr13 * expr1 * 1.0 * expr4 *
    expr18) + (expr1 * expr1 * 1.0 * expr4 * expr21) + (expr1 * expr13 * 1.0 * 0.0 * expr26) + (expr13 * expr13 * 1.0 *
    0.0 * expr27) + (expr1 * expr13 * 1.0 * 0.0 * expr28) + (expr1 * expr1 * 1.0 * expr3 * expr31) + (expr13 * expr1 *
    1.0 * expr3 * expr32) + (expr1 * expr1 * 1.0 * expr3 * expr33));
  volume_integral->dg_volume_integral_rho_5 = ((expr1 * expr1 * expr413 * expr4 * expr12) + (expr13 * expr1 * 0.0 *
    expr4 * expr18) + (expr1 * expr1 * expr414 * expr4 * expr21) + (expr1 * expr13 * expr413 * 0.0 * expr26) + (expr13 *
    expr13 * 0.0 * 0.0 * expr27) + (expr1 * expr13 * expr414 * 0.0 * expr28) + (expr1 * expr1 * expr413 * expr3 *
    expr31) + (expr13 * expr1 * 0.0 * expr3 * expr32) + (expr1 * expr1 * expr414 * expr3 * expr33));
  volume_integral->dg_volume_integral_rho_6 = 0.0;
  volume_integral->dg_volume_integral_rho_7 = ((expr1 * expr1 * 1.0 * 0.4 * expr12) + (expr13 * expr1 * 1.0 * 0.4 *
    expr18) + (expr1 * expr1 * 1.0 * 0.4 * expr21) + (expr1 * expr13 * 1.0 * -0.5 * expr26) + (expr13 * expr13 * 1.0 *
    -0.5 * expr27) + (expr1 * expr13 * 1.0 * -0.5 * expr28) + (expr1 * expr1 * 1.0 * 0.4 * expr31) + (expr13 * expr1 *
    1.0 * 0.4 * expr32) + (expr1 * expr1 * 1.0 * 0.4 * expr33));
  volume_integral->dg_volume_integral_rho_8 = ((expr1 * expr1 * expr413 * 0.4 * expr12) + (expr13 * expr1 * 0.0 * 0.4 *
    expr18) + (expr1 * expr1 * expr414 * 0.4 * expr21) + (expr1 * expr13 * expr413 * -0.5 * expr26) + (expr13 * expr13 *
    0.0 * -0.5 * expr27) + (expr1 * expr13 * expr414 * -0.5 * expr28) + (expr1 * expr1 * expr413 * 0.4 * expr31) +
    (expr13 * expr1 * 0.0 * 0.4 * expr32) + (expr1 * expr1 * expr414 * 0.4 * expr33));

  volume_integral->dg_volume_integral_momx_0 = 0.0;
  volume_integral->dg_volume_integral_momx_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr104) + (expr13 * expr1 * 1.0 * 1.0 *
    expr146) + (expr1 * expr1 * 1.0 * 1.0 * expr174) + (expr1 * expr13 * 1.0 * 1.0 * expr216) + (expr13 * expr13 * 1.0 *
    1.0 * expr230) + (expr1 * expr13 * 1.0 * 1.0 * expr244) + (expr1 * expr1 * 1.0 * 1.0 * expr272) + (expr13 * expr1 *
    1.0 * 1.0 * expr286) + (expr1 * expr1 * 1.0 * 1.0 * expr300));
  volume_integral->dg_volume_integral_momx_2 = ((expr1 * expr1 * expr413 * 1.0 * expr104) + (expr13 * expr1 * 0.0 * 1.0
    * expr146) + (expr1 * expr1 * expr414 * 1.0 * expr174) + (expr1 * expr13 * expr413 * 1.0 * expr216) + (expr13 *
    expr13 * 0.0 * 1.0 * expr230) + (expr1 * expr13 * expr414 * 1.0 * expr244) + (expr1 * expr1 * expr413 * 1.0 *
    expr272) + (expr13 * expr1 * 0.0 * 1.0 * expr286) + (expr1 * expr1 * expr414 * 1.0 * expr300));
  volume_integral->dg_volume_integral_momx_3 = 0.0;
  volume_integral->dg_volume_integral_momx_4 = ((expr1 * expr1 * 1.0 * expr4 * expr104) + (expr13 * expr1 * 1.0 * expr4
    * expr146) + (expr1 * expr1 * 1.0 * expr4 * expr174) + (expr1 * expr13 * 1.0 * 0.0 * expr216) + (expr13 * expr13 *
    1.0 * 0.0 * expr230) + (expr1 * expr13 * 1.0 * 0.0 * expr244) + (expr1 * expr1 * 1.0 * expr3 * expr272) + (expr13 *
    expr1 * 1.0 * expr3 * expr286) + (expr1 * expr1 * 1.0 * expr3 * expr300));
  volume_integral->dg_volume_integral_momx_5 = ((expr1 * expr1 * expr413 * expr4 * expr104) + (expr13 * expr1 * 0.0 *
    expr4 * expr146) + (expr1 * expr1 * expr414 * expr4 * expr174) + (expr1 * expr13 * expr413 * 0.0 * expr216) +
    (expr13 * expr13 * 0.0 * 0.0 * expr230) + (expr1 * expr13 * expr414 * 0.0 * expr244) + (expr1 * expr1 * expr413 *
    expr3 * expr272) + (expr13 * expr1 * 0.0 * expr3 * expr286) + (expr1 * expr1 * expr414 * expr3 * expr300));
  volume_integral->dg_volume_integral_momx_6 = 0.0;
  volume_integral->dg_volume_integral_momx_7 = ((expr1 * expr1 * 1.0 * 0.4 * expr104) + (expr13 * expr1 * 1.0 * 0.4 *
    expr146) + (expr1 * expr1 * 1.0 * 0.4 * expr174) + (expr1 * expr13 * 1.0 * -0.5 * expr216) + (expr13 * expr13 * 1.0
    * -0.5 * expr230) + (expr1 * expr13 * 1.0 * -0.5 * expr244) + (expr1 * expr1 * 1.0 * 0.4 * expr272) + (expr13 *
    expr1 * 1.0 * 0.4 * expr286) + (expr1 * expr1 * 1.0 * 0.4 * expr300));
  volume_integral->dg_volume_integral_momx_8 = ((expr1 * expr1 * expr413 * 0.4 * expr104) + (expr13 * expr1 * 0.0 * 0.4
    * expr146) + (expr1 * expr1 * expr414 * 0.4 * expr174) + (expr1 * expr13 * expr413 * -0.5 * expr216) + (expr13 *
    expr13 * 0.0 * -0.5 * expr230) + (expr1 * expr13 * expr414 * -0.5 * expr244) + (expr1 * expr1 * expr413 * 0.4 *
    expr272) + (expr13 * expr1 * 0.0 * 0.4 * expr286) + (expr1 * expr1 * expr414 * 0.4 * expr300));

  volume_integral->dg_volume_integral_momy_0 = 0.0;
  volume_integral->dg_volume_integral_momy_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr301) + (expr13 * expr1 * 1.0 * 1.0 *
    expr302) + (expr1 * expr1 * 1.0 * 1.0 * expr303) + (expr1 * expr13 * 1.0 * 1.0 * expr304) + (expr13 * expr13 * 1.0 *
    1.0 * expr305) + (expr1 * expr13 * 1.0 * 1.0 * expr306) + (expr1 * expr1 * 1.0 * 1.0 * expr307) + (expr13 * expr1 *
    1.0 * 1.0 * expr308) + (expr1 * expr1 * 1.0 * 1.0 * expr309));
  volume_integral->dg_volume_integral_momy_2 = ((expr1 * expr1 * expr413 * 1.0 * expr301) + (expr13 * expr1 * 0.0 * 1.0
    * expr302) + (expr1 * expr1 * expr414 * 1.0 * expr303) + (expr1 * expr13 * expr413 * 1.0 * expr304) + (expr13 *
    expr13 * 0.0 * 1.0 * expr305) + (expr1 * expr13 * expr414 * 1.0 * expr306) + (expr1 * expr1 * expr413 * 1.0 *
    expr307) + (expr13 * expr1 * 0.0 * 1.0 * expr308) + (expr1 * expr1 * expr414 * 1.0 * expr309));
  volume_integral->dg_volume_integral_momy_3 = 0.0;
  volume_integral->dg_volume_integral_momy_4 = ((expr1 * expr1 * 1.0 * expr4 * expr301) + (expr13 * expr1 * 1.0 * expr4
    * expr302) + (expr1 * expr1 * 1.0 * expr4 * expr303) + (expr1 * expr13 * 1.0 * 0.0 * expr304) + (expr13 * expr13 *
    1.0 * 0.0 * expr305) + (expr1 * expr13 * 1.0 * 0.0 * expr306) + (expr1 * expr1 * 1.0 * expr3 * expr307) + (expr13 *
    expr1 * 1.0 * expr3 * expr308) + (expr1 * expr1 * 1.0 * expr3 * expr309));
  volume_integral->dg_volume_integral_momy_5 = ((expr1 * expr1 * expr413 * expr4 * expr301) + (expr13 * expr1 * 0.0 *
    expr4 * expr302) + (expr1 * expr1 * expr414 * expr4 * expr303) + (expr1 * expr13 * expr413 * 0.0 * expr304) +
    (expr13 * expr13 * 0.0 * 0.0 * expr305) + (expr1 * expr13 * expr414 * 0.0 * expr306) + (expr1 * expr1 * expr413 *
    expr3 * expr307) + (expr13 * expr1 * 0.0 * expr3 * expr308) + (expr1 * expr1 * expr414 * expr3 * expr309));
  volume_integral->dg_volume_integral_momy_6 = 0.0;
  volume_integral->dg_volume_integral_momy_7 = ((expr1 * expr1 * 1.0 * 0.4 * expr301) + (expr13 * expr1 * 1.0 * 0.4 *
    expr302) + (expr1 * expr1 * 1.0 * 0.4 * expr303) + (expr1 * expr13 * 1.0 * -0.5 * expr304) + (expr13 * expr13 * 1.0
    * -0.5 * expr305) + (expr1 * expr13 * 1.0 * -0.5 * expr306) + (expr1 * expr1 * 1.0 * 0.4 * expr307) + (expr13 *
    expr1 * 1.0 * 0.4 * expr308) + (expr1 * expr1 * 1.0 * 0.4 * expr309));
  volume_integral->dg_volume_integral_momy_8 = ((expr1 * expr1 * expr413 * 0.4 * expr301) + (expr13 * expr1 * 0.0 * 0.4
    * expr302) + (expr1 * expr1 * expr414 * 0.4 * expr303) + (expr1 * expr13 * expr413 * -0.5 * expr304) + (expr13 *
    expr13 * 0.0 * -0.5 * expr305) + (expr1 * expr13 * expr414 * -0.5 * expr306) + (expr1 * expr1 * expr413 * 0.4 *
    expr307) + (expr13 * expr1 * 0.0 * 0.4 * expr308) + (expr1 * expr1 * expr414 * 0.4 * expr309));

  volume_integral->dg_volume_integral_momz_0 = 0.0;
  volume_integral->dg_volume_integral_momz_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr310) + (expr13 * expr1 * 1.0 * 1.0 *
    expr311) + (expr1 * expr1 * 1.0 * 1.0 * expr312) + (expr1 * expr13 * 1.0 * 1.0 * expr313) + (expr13 * expr13 * 1.0 *
    1.0 * expr314) + (expr1 * expr13 * 1.0 * 1.0 * expr315) + (expr1 * expr1 * 1.0 * 1.0 * expr316) + (expr13 * expr1 *
    1.0 * 1.0 * expr317) + (expr1 * expr1 * 1.0 * 1.0 * expr318));
  volume_integral->dg_volume_integral_momz_2 = ((expr1 * expr1 * expr413 * 1.0 * expr310) + (expr13 * expr1 * 0.0 * 1.0
    * expr311) + (expr1 * expr1 * expr414 * 1.0 * expr312) + (expr1 * expr13 * expr413 * 1.0 * expr313) + (expr13 *
    expr13 * 0.0 * 1.0 * expr314) + (expr1 * expr13 * expr414 * 1.0 * expr315) + (expr1 * expr1 * expr413 * 1.0 *
    expr316) + (expr13 * expr1 * 0.0 * 1.0 * expr317) + (expr1 * expr1 * expr414 * 1.0 * expr318));
  volume_integral->dg_volume_integral_momz_3 = 0.0;
  volume_integral->dg_volume_integral_momz_4 = ((expr1 * expr1 * 1.0 * expr4 * expr310) + (expr13 * expr1 * 1.0 * expr4
    * expr311) + (expr1 * expr1 * 1.0 * expr4 * expr312) + (expr1 * expr13 * 1.0 * 0.0 * expr313) + (expr13 * expr13 *
    1.0 * 0.0 * expr314) + (expr1 * expr13 * 1.0 * 0.0 * expr315) + (expr1 * expr1 * 1.0 * expr3 * expr316) + (expr13 *
    expr1 * 1.0 * expr3 * expr317) + (expr1 * expr1 * 1.0 * expr3 * expr318));
  volume_integral->dg_volume_integral_momz_5 = ((expr1 * expr1 * expr413 * expr4 * expr310) + (expr13 * expr1 * 0.0 *
    expr4 * expr311) + (expr1 * expr1 * expr414 * expr4 * expr312) + (expr1 * expr13 * expr413 * 0.0 * expr313) +
    (expr13 * expr13 * 0.0 * 0.0 * expr314) + (expr1 * expr13 * expr414 * 0.0 * expr315) + (expr1 * expr1 * expr413 *
    expr3 * expr316) + (expr13 * expr1 * 0.0 * expr3 * expr317) + (expr1 * expr1 * expr414 * expr3 * expr318));
  volume_integral->dg_volume_integral_momz_6 = 0.0;
  volume_integral->dg_volume_integral_momz_7 = ((expr1 * expr1 * 1.0 * 0.4 * expr310) + (expr13 * expr1 * 1.0 * 0.4 *
    expr311) + (expr1 * expr1 * 1.0 * 0.4 * expr312) + (expr1 * expr13 * 1.0 * -0.5 * expr313) + (expr13 * expr13 * 1.0
    * -0.5 * expr314) + (expr1 * expr13 * 1.0 * -0.5 * expr315) + (expr1 * expr1 * 1.0 * 0.4 * expr316) + (expr13 *
    expr1 * 1.0 * 0.4 * expr317) + (expr1 * expr1 * 1.0 * 0.4 * expr318));
  volume_integral->dg_volume_integral_momz_8 = ((expr1 * expr1 * expr413 * 0.4 * expr310) + (expr13 * expr1 * 0.0 * 0.4
    * expr311) + (expr1 * expr1 * expr414 * 0.4 * expr312) + (expr1 * expr13 * expr413 * -0.5 * expr313) + (expr13 *
    expr13 * 0.0 * -0.5 * expr314) + (expr1 * expr13 * expr414 * -0.5 * expr315) + (expr1 * expr1 * expr413 * 0.4 *
    expr316) + (expr13 * expr1 * 0.0 * 0.4 * expr317) + (expr1 * expr1 * expr414 * 0.4 * expr318));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = expr322;
  volume_integral->dg_volume_integral_Bx_2 = (expr415 + expr416 + expr417 + (expr1 * expr13 * expr413 * 1.0 * 0.0) +
    expr418 + (expr1 * expr13 * expr414 * 1.0 * 0.0) + expr415 + expr416 + expr417);
  volume_integral->dg_volume_integral_Bx_3 = 0.0;
  volume_integral->dg_volume_integral_Bx_4 = (expr419 + (expr13 * expr1 * 1.0 * expr4 * 0.0) + expr419 + expr420 +
    expr421 + expr420 + expr422 + (expr13 * expr1 * 1.0 * expr3 * 0.0) + expr422);
  volume_integral->dg_volume_integral_Bx_5 = ((expr1 * expr1 * expr413 * expr4 * 0.0) + (expr13 * expr1 * 0.0 * expr4 *
    0.0) + (expr1 * expr1 * expr414 * expr4 * 0.0) + (expr1 * expr13 * expr413 * 0.0 * 0.0) + expr423 + (expr1 * expr13
    * expr414 * 0.0 * 0.0) + (expr1 * expr1 * expr413 * expr3 * 0.0) + (expr13 * expr1 * 0.0 * expr3 * 0.0) + (expr1 *
    expr1 * expr414 * expr3 * 0.0));
  volume_integral->dg_volume_integral_Bx_6 = 0.0;
  volume_integral->dg_volume_integral_Bx_7 = (expr424 + expr425 + expr424 + expr426 + (expr13 * expr13 * 1.0 * -0.5 *
    0.0) + expr426 + expr424 + expr425 + expr424);
  volume_integral->dg_volume_integral_Bx_8 = (expr427 + expr428 + expr429 + (expr1 * expr13 * expr413 * -0.5 * 0.0) +
    (expr13 * expr13 * 0.0 * -0.5 * 0.0) + (expr1 * expr13 * expr414 * -0.5 * 0.0) + expr427 + expr428 + expr429);

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr327) + (expr13 * expr1 * 1.0 * 1.0 *
    expr332) + (expr1 * expr1 * 1.0 * 1.0 * expr337) + (expr1 * expr13 * 1.0 * 1.0 * expr342) + (expr13 * expr13 * 1.0 *
    1.0 * expr347) + (expr1 * expr13 * 1.0 * 1.0 * expr352) + (expr1 * expr1 * 1.0 * 1.0 * expr357) + (expr13 * expr1 *
    1.0 * 1.0 * expr362) + (expr1 * expr1 * 1.0 * 1.0 * expr367));
  volume_integral->dg_volume_integral_By_2 = ((expr1 * expr1 * expr413 * 1.0 * expr327) + (expr13 * expr1 * 0.0 * 1.0 *
    expr332) + (expr1 * expr1 * expr414 * 1.0 * expr337) + (expr1 * expr13 * expr413 * 1.0 * expr342) + (expr13 * expr13
    * 0.0 * 1.0 * expr347) + (expr1 * expr13 * expr414 * 1.0 * expr352) + (expr1 * expr1 * expr413 * 1.0 * expr357) +
    (expr13 * expr1 * 0.0 * 1.0 * expr362) + (expr1 * expr1 * expr414 * 1.0 * expr367));
  volume_integral->dg_volume_integral_By_3 = 0.0;
  volume_integral->dg_volume_integral_By_4 = ((expr1 * expr1 * 1.0 * expr4 * expr327) + (expr13 * expr1 * 1.0 * expr4 *
    expr332) + (expr1 * expr1 * 1.0 * expr4 * expr337) + (expr1 * expr13 * 1.0 * 0.0 * expr342) + (expr13 * expr13 * 1.0
    * 0.0 * expr347) + (expr1 * expr13 * 1.0 * 0.0 * expr352) + (expr1 * expr1 * 1.0 * expr3 * expr357) + (expr13 *
    expr1 * 1.0 * expr3 * expr362) + (expr1 * expr1 * 1.0 * expr3 * expr367));
  volume_integral->dg_volume_integral_By_5 = ((expr1 * expr1 * expr413 * expr4 * expr327) + (expr13 * expr1 * 0.0 *
    expr4 * expr332) + (expr1 * expr1 * expr414 * expr4 * expr337) + (expr1 * expr13 * expr413 * 0.0 * expr342) +
    (expr13 * expr13 * 0.0 * 0.0 * expr347) + (expr1 * expr13 * expr414 * 0.0 * expr352) + (expr1 * expr1 * expr413 *
    expr3 * expr357) + (expr13 * expr1 * 0.0 * expr3 * expr362) + (expr1 * expr1 * expr414 * expr3 * expr367));
  volume_integral->dg_volume_integral_By_6 = 0.0;
  volume_integral->dg_volume_integral_By_7 = ((expr1 * expr1 * 1.0 * 0.4 * expr327) + (expr13 * expr1 * 1.0 * 0.4 *
    expr332) + (expr1 * expr1 * 1.0 * 0.4 * expr337) + (expr1 * expr13 * 1.0 * -0.5 * expr342) + (expr13 * expr13 * 1.0
    * -0.5 * expr347) + (expr1 * expr13 * 1.0 * -0.5 * expr352) + (expr1 * expr1 * 1.0 * 0.4 * expr357) + (expr13 *
    expr1 * 1.0 * 0.4 * expr362) + (expr1 * expr1 * 1.0 * 0.4 * expr367));
  volume_integral->dg_volume_integral_By_8 = ((expr1 * expr1 * expr413 * 0.4 * expr327) + (expr13 * expr1 * 0.0 * 0.4 *
    expr332) + (expr1 * expr1 * expr414 * 0.4 * expr337) + (expr1 * expr13 * expr413 * -0.5 * expr342) + (expr13 *
    expr13 * 0.0 * -0.5 * expr347) + (expr1 * expr13 * expr414 * -0.5 * expr352) + (expr1 * expr1 * expr413 * 0.4 *
    expr357) + (expr13 * expr1 * 0.0 * 0.4 * expr362) + (expr1 * expr1 * expr414 * 0.4 * expr367));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr369) + (expr13 * expr1 * 1.0 * 1.0 *
    expr371) + (expr1 * expr1 * 1.0 * 1.0 * expr373) + (expr1 * expr13 * 1.0 * 1.0 * expr375) + (expr13 * expr13 * 1.0 *
    1.0 * expr377) + (expr1 * expr13 * 1.0 * 1.0 * expr379) + (expr1 * expr1 * 1.0 * 1.0 * expr381) + (expr13 * expr1 *
    1.0 * 1.0 * expr383) + (expr1 * expr1 * 1.0 * 1.0 * expr385));
  volume_integral->dg_volume_integral_Bz_2 = ((expr1 * expr1 * expr413 * 1.0 * expr369) + (expr13 * expr1 * 0.0 * 1.0 *
    expr371) + (expr1 * expr1 * expr414 * 1.0 * expr373) + (expr1 * expr13 * expr413 * 1.0 * expr375) + (expr13 * expr13
    * 0.0 * 1.0 * expr377) + (expr1 * expr13 * expr414 * 1.0 * expr379) + (expr1 * expr1 * expr413 * 1.0 * expr381) +
    (expr13 * expr1 * 0.0 * 1.0 * expr383) + (expr1 * expr1 * expr414 * 1.0 * expr385));
  volume_integral->dg_volume_integral_Bz_3 = 0.0;
  volume_integral->dg_volume_integral_Bz_4 = ((expr1 * expr1 * 1.0 * expr4 * expr369) + (expr13 * expr1 * 1.0 * expr4 *
    expr371) + (expr1 * expr1 * 1.0 * expr4 * expr373) + (expr1 * expr13 * 1.0 * 0.0 * expr375) + (expr13 * expr13 * 1.0
    * 0.0 * expr377) + (expr1 * expr13 * 1.0 * 0.0 * expr379) + (expr1 * expr1 * 1.0 * expr3 * expr381) + (expr13 *
    expr1 * 1.0 * expr3 * expr383) + (expr1 * expr1 * 1.0 * expr3 * expr385));
  volume_integral->dg_volume_integral_Bz_5 = ((expr1 * expr1 * expr413 * expr4 * expr369) + (expr13 * expr1 * 0.0 *
    expr4 * expr371) + (expr1 * expr1 * expr414 * expr4 * expr373) + (expr1 * expr13 * expr413 * 0.0 * expr375) +
    (expr13 * expr13 * 0.0 * 0.0 * expr377) + (expr1 * expr13 * expr414 * 0.0 * expr379) + (expr1 * expr1 * expr413 *
    expr3 * expr381) + (expr13 * expr1 * 0.0 * expr3 * expr383) + (expr1 * expr1 * expr414 * expr3 * expr385));
  volume_integral->dg_volume_integral_Bz_6 = 0.0;
  volume_integral->dg_volume_integral_Bz_7 = ((expr1 * expr1 * 1.0 * 0.4 * expr369) + (expr13 * expr1 * 1.0 * 0.4 *
    expr371) + (expr1 * expr1 * 1.0 * 0.4 * expr373) + (expr1 * expr13 * 1.0 * -0.5 * expr375) + (expr13 * expr13 * 1.0
    * -0.5 * expr377) + (expr1 * expr13 * 1.0 * -0.5 * expr379) + (expr1 * expr1 * 1.0 * 0.4 * expr381) + (expr13 *
    expr1 * 1.0 * 0.4 * expr383) + (expr1 * expr1 * 1.0 * 0.4 * expr385));
  volume_integral->dg_volume_integral_Bz_8 = ((expr1 * expr1 * expr413 * 0.4 * expr369) + (expr13 * expr1 * 0.0 * 0.4 *
    expr371) + (expr1 * expr1 * expr414 * 0.4 * expr373) + (expr1 * expr13 * expr413 * -0.5 * expr375) + (expr13 *
    expr13 * 0.0 * -0.5 * expr377) + (expr1 * expr13 * expr414 * -0.5 * expr379) + (expr1 * expr1 * expr413 * 0.4 *
    expr381) + (expr13 * expr1 * 0.0 * 0.4 * expr383) + (expr1 * expr1 * expr414 * 0.4 * expr385));

  volume_integral->dg_volume_integral_energy_0 = 0.0;
  volume_integral->dg_volume_integral_energy_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr388) + (expr13 * expr1 * 1.0 * 1.0 *
    expr391) + (expr1 * expr1 * 1.0 * 1.0 * expr394) + (expr1 * expr13 * 1.0 * 1.0 * expr397) + (expr13 * expr13 * 1.0 *
    1.0 * expr400) + (expr1 * expr13 * 1.0 * 1.0 * expr403) + (expr1 * expr1 * 1.0 * 1.0 * expr406) + (expr13 * expr1 *
    1.0 * 1.0 * expr409) + (expr1 * expr1 * 1.0 * 1.0 * expr412));
  volume_integral->dg_volume_integral_energy_2 = ((expr1 * expr1 * expr413 * 1.0 * expr388) + (expr13 * expr1 * 0.0 *
    1.0 * expr391) + (expr1 * expr1 * expr414 * 1.0 * expr394) + (expr1 * expr13 * expr413 * 1.0 * expr397) + (expr13 *
    expr13 * 0.0 * 1.0 * expr400) + (expr1 * expr13 * expr414 * 1.0 * expr403) + (expr1 * expr1 * expr413 * 1.0 *
    expr406) + (expr13 * expr1 * 0.0 * 1.0 * expr409) + (expr1 * expr1 * expr414 * 1.0 * expr412));
  volume_integral->dg_volume_integral_energy_3 = 0.0;
  volume_integral->dg_volume_integral_energy_4 = ((expr1 * expr1 * 1.0 * expr4 * expr388) + (expr13 * expr1 * 1.0 *
    expr4 * expr391) + (expr1 * expr1 * 1.0 * expr4 * expr394) + (expr1 * expr13 * 1.0 * 0.0 * expr397) + (expr13 *
    expr13 * 1.0 * 0.0 * expr400) + (expr1 * expr13 * 1.0 * 0.0 * expr403) + (expr1 * expr1 * 1.0 * expr3 * expr406) +
    (expr13 * expr1 * 1.0 * expr3 * expr409) + (expr1 * expr1 * 1.0 * expr3 * expr412));
  volume_integral->dg_volume_integral_energy_5 = ((expr1 * expr1 * expr413 * expr4 * expr388) + (expr13 * expr1 * 0.0 *
    expr4 * expr391) + (expr1 * expr1 * expr414 * expr4 * expr394) + (expr1 * expr13 * expr413 * 0.0 * expr397) +
    (expr13 * expr13 * 0.0 * 0.0 * expr400) + (expr1 * expr13 * expr414 * 0.0 * expr403) + (expr1 * expr1 * expr413 *
    expr3 * expr406) + (expr13 * expr1 * 0.0 * expr3 * expr409) + (expr1 * expr1 * expr414 * expr3 * expr412));
  volume_integral->dg_volume_integral_energy_6 = 0.0;
  volume_integral->dg_volume_integral_energy_7 = ((expr1 * expr1 * 1.0 * 0.4 * expr388) + (expr13 * expr1 * 1.0 * 0.4 *
    expr391) + (expr1 * expr1 * 1.0 * 0.4 * expr394) + (expr1 * expr13 * 1.0 * -0.5 * expr397) + (expr13 * expr13 * 1.0
    * -0.5 * expr400) + (expr1 * expr13 * 1.0 * -0.5 * expr403) + (expr1 * expr1 * 1.0 * 0.4 * expr406) + (expr13 *
    expr1 * 1.0 * 0.4 * expr409) + (expr1 * expr1 * 1.0 * 0.4 * expr412));
  volume_integral->dg_volume_integral_energy_8 = ((expr1 * expr1 * expr413 * 0.4 * expr388) + (expr13 * expr1 * 0.0 *
    0.4 * expr391) + (expr1 * expr1 * expr414 * 0.4 * expr394) + (expr1 * expr13 * expr413 * -0.5 * expr397) + (expr13 *
    expr13 * 0.0 * -0.5 * expr400) + (expr1 * expr13 * expr414 * -0.5 * expr403) + (expr1 * expr1 * expr413 * 0.4 *
    expr406) + (expr13 * expr1 * 0.0 * 0.4 * expr409) + (expr1 * expr1 * expr414 * 0.4 * expr412));
}

static inline void
ideal_mhd_2d_p2_modal_dg_ideal_mhd_y_volume_integral(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_parameters *P,
  const ideal_mhd_2d_p2_modal_dg_ideal_mhd_state *dg_state, ideal_mhd_2d_p2_modal_dg_ideal_mhd_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double rho_0 = dg_state->dg_state_rho_0;
  double rho_1 = dg_state->dg_state_rho_1;
  double rho_2 = dg_state->dg_state_rho_2;
  double rho_3 = dg_state->dg_state_rho_3;
  double rho_4 = dg_state->dg_state_rho_4;
  double rho_5 = dg_state->dg_state_rho_5;
  double rho_6 = dg_state->dg_state_rho_6;
  double rho_7 = dg_state->dg_state_rho_7;
  double rho_8 = dg_state->dg_state_rho_8;
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momx_3 = dg_state->dg_state_momx_3;
  double momx_4 = dg_state->dg_state_momx_4;
  double momx_5 = dg_state->dg_state_momx_5;
  double momx_6 = dg_state->dg_state_momx_6;
  double momx_7 = dg_state->dg_state_momx_7;
  double momx_8 = dg_state->dg_state_momx_8;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momy_3 = dg_state->dg_state_momy_3;
  double momy_4 = dg_state->dg_state_momy_4;
  double momy_5 = dg_state->dg_state_momy_5;
  double momy_6 = dg_state->dg_state_momy_6;
  double momy_7 = dg_state->dg_state_momy_7;
  double momy_8 = dg_state->dg_state_momy_8;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double momz_3 = dg_state->dg_state_momz_3;
  double momz_4 = dg_state->dg_state_momz_4;
  double momz_5 = dg_state->dg_state_momz_5;
  double momz_6 = dg_state->dg_state_momz_6;
  double momz_7 = dg_state->dg_state_momz_7;
  double momz_8 = dg_state->dg_state_momz_8;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double Bx_4 = dg_state->dg_state_Bx_4;
  double Bx_5 = dg_state->dg_state_Bx_5;
  double Bx_6 = dg_state->dg_state_Bx_6;
  double Bx_7 = dg_state->dg_state_Bx_7;
  double Bx_8 = dg_state->dg_state_Bx_8;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double By_4 = dg_state->dg_state_By_4;
  double By_5 = dg_state->dg_state_By_5;
  double By_6 = dg_state->dg_state_By_6;
  double By_7 = dg_state->dg_state_By_7;
  double By_8 = dg_state->dg_state_By_8;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double Bz_4 = dg_state->dg_state_Bz_4;
  double Bz_5 = dg_state->dg_state_Bz_5;
  double Bz_6 = dg_state->dg_state_Bz_6;
  double Bz_7 = dg_state->dg_state_Bz_7;
  double Bz_8 = dg_state->dg_state_Bz_8;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double energy_3 = dg_state->dg_state_energy_3;
  double energy_4 = dg_state->dg_state_energy_4;
  double energy_5 = dg_state->dg_state_energy_5;
  double energy_6 = dg_state->dg_state_energy_6;
  double energy_7 = dg_state->dg_state_energy_7;
  double energy_8 = dg_state->dg_state_energy_8;
  double expr1 = (5.0 / 9.0);
  double expr2 = (1.0 * 1.0 * momx_0);
  double expr3 = sqrt((3.0 / 5.0));
  double expr4 = -(expr3);
  double expr5 = (expr4 * 1.0 * momx_1);
  double expr6 = (0.4 * 1.0 * momx_2);
  double expr7 = (1.0 * expr4 * momx_3);
  double expr8 = (0.4 * expr4 * momx_5);
  double expr9 = (1.0 * 0.4 * momx_6);
  double expr10 = (expr4 * 0.4 * momx_7);
  double expr11 = (0.4 * 0.4 * momx_8);
  double expr12 = (expr2 + expr5 + expr6 + expr7 + (expr4 * expr4 * momx_4) + expr8 + expr9 + expr10 + expr11);
  double expr13 = (8.0 / 9.0);
  double expr14 = (0.0 * 1.0 * momx_1);
  double expr15 = (-0.5 * 1.0 * momx_2);
  double expr16 = (0.0 * 0.4 * momx_7);
  double expr17 = (-0.5 * 0.4 * momx_8);
  double expr18 = (expr2 + expr14 + expr15 + expr7 + (0.0 * expr4 * momx_4) + (-0.5 * expr4 * momx_5) + expr9 + expr16 +
    expr17);
  double expr19 = (expr3 * 1.0 * momx_1);
  double expr20 = (expr3 * 0.4 * momx_7);
  double expr21 = (expr2 + expr19 + expr6 + expr7 + (expr3 * expr4 * momx_4) + expr8 + expr9 + expr20 + expr11);
  double expr22 = (1.0 * 0.0 * momx_3);
  double expr23 = (0.4 * 0.0 * momx_5);
  double expr24 = (1.0 * -0.5 * momx_6);
  double expr25 = (0.4 * -0.5 * momx_8);
  double expr26 = (expr2 + expr5 + expr6 + expr22 + (expr4 * 0.0 * momx_4) + expr23 + expr24 + (expr4 * -0.5 * momx_7) +
    expr25);
  double expr27 = (expr2 + expr14 + expr15 + expr22 + (0.0 * 0.0 * momx_4) + (-0.5 * 0.0 * momx_5) + expr24 + (0.0 *
    -0.5 * momx_7) + (-0.5 * -0.5 * momx_8));
  double expr28 = (expr2 + expr19 + expr6 + expr22 + (expr3 * 0.0 * momx_4) + expr23 + expr24 + (expr3 * -0.5 * momx_7)
    + expr25);
  double expr29 = (1.0 * expr3 * momx_3);
  double expr30 = (0.4 * expr3 * momx_5);
  double expr31 = (expr2 + expr5 + expr6 + expr29 + (expr4 * expr3 * momx_4) + expr30 + expr9 + expr10 + expr11);
  double expr32 = (expr2 + expr14 + expr15 + expr29 + (0.0 * expr3 * momx_4) + (-0.5 * expr3 * momx_5) + expr9 + expr16
    + expr17);
  double expr33 = (expr2 + expr19 + expr6 + expr29 + (expr3 * expr3 * momx_4) + expr30 + expr9 + expr20 + expr11);
  double expr34 = (1.0 * 1.0 * rho_0);
  double expr35 = (expr4 * 1.0 * rho_1);
  double expr36 = (0.4 * 1.0 * rho_2);
  double expr37 = (1.0 * expr4 * rho_3);
  double expr38 = (0.4 * expr4 * rho_5);
  double expr39 = (1.0 * 0.4 * rho_6);
  double expr40 = (expr4 * 0.4 * rho_7);
  double expr41 = (0.4 * 0.4 * rho_8);
  double expr42 = (expr34 + expr35 + expr36 + expr37 + (expr4 * expr4 * rho_4) + expr38 + expr39 + expr40 + expr41);
  double expr43 = ((expr12 * expr12) / expr42);
  double expr44 = (gas_gamma - 1.0);
  double expr45 = (1.0 * 1.0 * energy_0);
  double expr46 = (expr4 * 1.0 * energy_1);
  double expr47 = (0.4 * 1.0 * energy_2);
  double expr48 = (1.0 * expr4 * energy_3);
  double expr49 = (0.4 * expr4 * energy_5);
  double expr50 = (1.0 * 0.4 * energy_6);
  double expr51 = (expr4 * 0.4 * energy_7);
  double expr52 = (0.4 * 0.4 * energy_8);
  double expr53 = (expr45 + expr46 + expr47 + expr48 + (expr4 * expr4 * energy_4) + expr49 + expr50 + expr51 + expr52);
  double expr54 = (1.0 * 1.0 * momy_0);
  double expr55 = (expr4 * 1.0 * momy_1);
  double expr56 = (0.4 * 1.0 * momy_2);
  double expr57 = (1.0 * expr4 * momy_3);
  double expr58 = (0.4 * expr4 * momy_5);
  double expr59 = (1.0 * 0.4 * momy_6);
  double expr60 = (expr4 * 0.4 * momy_7);
  double expr61 = (0.4 * 0.4 * momy_8);
  double expr62 = (expr54 + expr55 + expr56 + expr57 + (expr4 * expr4 * momy_4) + expr58 + expr59 + expr60 + expr61);
  double expr63 = ((expr62 * expr62) / expr42);
  double expr64 = (1.0 * 1.0 * momz_0);
  double expr65 = (expr4 * 1.0 * momz_1);
  double expr66 = (0.4 * 1.0 * momz_2);
  double expr67 = (1.0 * expr4 * momz_3);
  double expr68 = (0.4 * expr4 * momz_5);
  double expr69 = (1.0 * 0.4 * momz_6);
  double expr70 = (expr4 * 0.4 * momz_7);
  double expr71 = (0.4 * 0.4 * momz_8);
  double expr72 = (expr64 + expr65 + expr66 + expr67 + (expr4 * expr4 * momz_4) + expr68 + expr69 + expr70 + expr71);
  double expr73 = (1.0 * 1.0 * Bx_0);
  double expr74 = (expr4 * 1.0 * Bx_1);
  double expr75 = (0.4 * 1.0 * Bx_2);
  double expr76 = (1.0 * expr4 * Bx_3);
  double expr77 = (0.4 * expr4 * Bx_5);
  double expr78 = (1.0 * 0.4 * Bx_6);
  double expr79 = (expr4 * 0.4 * Bx_7);
  double expr80 = (0.4 * 0.4 * Bx_8);
  double expr81 = (expr73 + expr74 + expr75 + expr76 + (expr4 * expr4 * Bx_4) + expr77 + expr78 + expr79 + expr80);
  double expr82 = (expr81 * expr81);
  double expr83 = (1.0 * 1.0 * By_0);
  double expr84 = (expr4 * 1.0 * By_1);
  double expr85 = (0.4 * 1.0 * By_2);
  double expr86 = (1.0 * expr4 * By_3);
  double expr87 = (0.4 * expr4 * By_5);
  double expr88 = (1.0 * 0.4 * By_6);
  double expr89 = (expr4 * 0.4 * By_7);
  double expr90 = (0.4 * 0.4 * By_8);
  double expr91 = (expr83 + expr84 + expr85 + expr86 + (expr4 * expr4 * By_4) + expr87 + expr88 + expr89 + expr90);
  double expr92 = (expr91 * expr91);
  double expr93 = (1.0 * 1.0 * Bz_0);
  double expr94 = (expr4 * 1.0 * Bz_1);
  double expr95 = (0.4 * 1.0 * Bz_2);
  double expr96 = (1.0 * expr4 * Bz_3);
  double expr97 = (0.4 * expr4 * Bz_5);
  double expr98 = (1.0 * 0.4 * Bz_6);
  double expr99 = (expr4 * 0.4 * Bz_7);
  double expr100 = (0.4 * 0.4 * Bz_8);
  double expr101 = (expr93 + expr94 + expr95 + expr96 + (expr4 * expr4 * Bz_4) + expr97 + expr98 + expr99 + expr100);
  double expr102 = (0.5 * (expr82 + expr92 + (expr101 * expr101)));
  double expr103 = ((expr44 * (expr53 - ((0.5 * (expr43 + expr63 + ((expr72 * expr72) / expr42))) + expr102))) +
    expr102);
  double expr104 = ((expr43 + expr103) - expr82);
  double expr105 = (0.0 * 1.0 * rho_1);
  double expr106 = (-0.5 * 1.0 * rho_2);
  double expr107 = (0.0 * 0.4 * rho_7);
  double expr108 = (-0.5 * 0.4 * rho_8);
  double expr109 = (expr34 + expr105 + expr106 + expr37 + (0.0 * expr4 * rho_4) + (-0.5 * expr4 * rho_5) + expr39 +
    expr107 + expr108);
  double expr110 = ((expr18 * expr18) / expr109);
  double expr111 = (0.0 * 1.0 * energy_1);
  double expr112 = (-0.5 * 1.0 * energy_2);
  double expr113 = (0.0 * 0.4 * energy_7);
  double expr114 = (-0.5 * 0.4 * energy_8);
  double expr115 = (expr45 + expr111 + expr112 + expr48 + (0.0 * expr4 * energy_4) + (-0.5 * expr4 * energy_5) + expr50
    + expr113 + expr114);
  double expr116 = (0.0 * 1.0 * momy_1);
  double expr117 = (-0.5 * 1.0 * momy_2);
  double expr118 = (0.0 * 0.4 * momy_7);
  double expr119 = (-0.5 * 0.4 * momy_8);
  double expr120 = (expr54 + expr116 + expr117 + expr57 + (0.0 * expr4 * momy_4) + (-0.5 * expr4 * momy_5) + expr59 +
    expr118 + expr119);
  double expr121 = ((expr120 * expr120) / expr109);
  double expr122 = (0.0 * 1.0 * momz_1);
  double expr123 = (-0.5 * 1.0 * momz_2);
  double expr124 = (0.0 * 0.4 * momz_7);
  double expr125 = (-0.5 * 0.4 * momz_8);
  double expr126 = (expr64 + expr122 + expr123 + expr67 + (0.0 * expr4 * momz_4) + (-0.5 * expr4 * momz_5) + expr69 +
    expr124 + expr125);
  double expr127 = (0.0 * 1.0 * Bx_1);
  double expr128 = (-0.5 * 1.0 * Bx_2);
  double expr129 = (0.0 * 0.4 * Bx_7);
  double expr130 = (-0.5 * 0.4 * Bx_8);
  double expr131 = (expr73 + expr127 + expr128 + expr76 + (0.0 * expr4 * Bx_4) + (-0.5 * expr4 * Bx_5) + expr78 +
    expr129 + expr130);
  double expr132 = (expr131 * expr131);
  double expr133 = (0.0 * 1.0 * By_1);
  double expr134 = (-0.5 * 1.0 * By_2);
  double expr135 = (0.0 * 0.4 * By_7);
  double expr136 = (-0.5 * 0.4 * By_8);
  double expr137 = (expr83 + expr133 + expr134 + expr86 + (0.0 * expr4 * By_4) + (-0.5 * expr4 * By_5) + expr88 +
    expr135 + expr136);
  double expr138 = (expr137 * expr137);
  double expr139 = (0.0 * 1.0 * Bz_1);
  double expr140 = (-0.5 * 1.0 * Bz_2);
  double expr141 = (0.0 * 0.4 * Bz_7);
  double expr142 = (-0.5 * 0.4 * Bz_8);
  double expr143 = (expr93 + expr139 + expr140 + expr96 + (0.0 * expr4 * Bz_4) + (-0.5 * expr4 * Bz_5) + expr98 +
    expr141 + expr142);
  double expr144 = (0.5 * (expr132 + expr138 + (expr143 * expr143)));
  double expr145 = ((expr44 * (expr115 - ((0.5 * (expr110 + expr121 + ((expr126 * expr126) / expr109))) + expr144))) +
    expr144);
  double expr146 = ((expr110 + expr145) - expr132);
  double expr147 = (expr3 * 1.0 * rho_1);
  double expr148 = (expr3 * 0.4 * rho_7);
  double expr149 = (expr34 + expr147 + expr36 + expr37 + (expr3 * expr4 * rho_4) + expr38 + expr39 + expr148 + expr41);
  double expr150 = ((expr21 * expr21) / expr149);
  double expr151 = (expr3 * 1.0 * energy_1);
  double expr152 = (expr3 * 0.4 * energy_7);
  double expr153 = (expr45 + expr151 + expr47 + expr48 + (expr3 * expr4 * energy_4) + expr49 + expr50 + expr152 +
    expr52);
  double expr154 = (expr3 * 1.0 * momy_1);
  double expr155 = (expr3 * 0.4 * momy_7);
  double expr156 = (expr54 + expr154 + expr56 + expr57 + (expr3 * expr4 * momy_4) + expr58 + expr59 + expr155 + expr61);
  double expr157 = ((expr156 * expr156) / expr149);
  double expr158 = (expr3 * 1.0 * momz_1);
  double expr159 = (expr3 * 0.4 * momz_7);
  double expr160 = (expr64 + expr158 + expr66 + expr67 + (expr3 * expr4 * momz_4) + expr68 + expr69 + expr159 + expr71);
  double expr161 = (expr3 * 1.0 * Bx_1);
  double expr162 = (expr3 * 0.4 * Bx_7);
  double expr163 = (expr73 + expr161 + expr75 + expr76 + (expr3 * expr4 * Bx_4) + expr77 + expr78 + expr162 + expr80);
  double expr164 = (expr163 * expr163);
  double expr165 = (expr3 * 1.0 * By_1);
  double expr166 = (expr3 * 0.4 * By_7);
  double expr167 = (expr83 + expr165 + expr85 + expr86 + (expr3 * expr4 * By_4) + expr87 + expr88 + expr166 + expr90);
  double expr168 = (expr167 * expr167);
  double expr169 = (expr3 * 1.0 * Bz_1);
  double expr170 = (expr3 * 0.4 * Bz_7);
  double expr171 = (expr93 + expr169 + expr95 + expr96 + (expr3 * expr4 * Bz_4) + expr97 + expr98 + expr170 + expr100);
  double expr172 = (0.5 * (expr164 + expr168 + (expr171 * expr171)));
  double expr173 = ((expr44 * (expr153 - ((0.5 * (expr150 + expr157 + ((expr160 * expr160) / expr149))) + expr172))) +
    expr172);
  double expr174 = ((expr150 + expr173) - expr164);
  double expr175 = (1.0 * 0.0 * rho_3);
  double expr176 = (0.4 * 0.0 * rho_5);
  double expr177 = (1.0 * -0.5 * rho_6);
  double expr178 = (0.4 * -0.5 * rho_8);
  double expr179 = (expr34 + expr35 + expr36 + expr175 + (expr4 * 0.0 * rho_4) + expr176 + expr177 + (expr4 * -0.5 *
    rho_7) + expr178);
  double expr180 = ((expr26 * expr26) / expr179);
  double expr181 = (1.0 * 0.0 * energy_3);
  double expr182 = (0.4 * 0.0 * energy_5);
  double expr183 = (1.0 * -0.5 * energy_6);
  double expr184 = (0.4 * -0.5 * energy_8);
  double expr185 = (expr45 + expr46 + expr47 + expr181 + (expr4 * 0.0 * energy_4) + expr182 + expr183 + (expr4 * -0.5 *
    energy_7) + expr184);
  double expr186 = (1.0 * 0.0 * momy_3);
  double expr187 = (0.4 * 0.0 * momy_5);
  double expr188 = (1.0 * -0.5 * momy_6);
  double expr189 = (0.4 * -0.5 * momy_8);
  double expr190 = (expr54 + expr55 + expr56 + expr186 + (expr4 * 0.0 * momy_4) + expr187 + expr188 + (expr4 * -0.5 *
    momy_7) + expr189);
  double expr191 = ((expr190 * expr190) / expr179);
  double expr192 = (1.0 * 0.0 * momz_3);
  double expr193 = (0.4 * 0.0 * momz_5);
  double expr194 = (1.0 * -0.5 * momz_6);
  double expr195 = (0.4 * -0.5 * momz_8);
  double expr196 = (expr64 + expr65 + expr66 + expr192 + (expr4 * 0.0 * momz_4) + expr193 + expr194 + (expr4 * -0.5 *
    momz_7) + expr195);
  double expr197 = (1.0 * 0.0 * Bx_3);
  double expr198 = (0.4 * 0.0 * Bx_5);
  double expr199 = (1.0 * -0.5 * Bx_6);
  double expr200 = (0.4 * -0.5 * Bx_8);
  double expr201 = (expr73 + expr74 + expr75 + expr197 + (expr4 * 0.0 * Bx_4) + expr198 + expr199 + (expr4 * -0.5 *
    Bx_7) + expr200);
  double expr202 = (expr201 * expr201);
  double expr203 = (1.0 * 0.0 * By_3);
  double expr204 = (0.4 * 0.0 * By_5);
  double expr205 = (1.0 * -0.5 * By_6);
  double expr206 = (0.4 * -0.5 * By_8);
  double expr207 = (expr83 + expr84 + expr85 + expr203 + (expr4 * 0.0 * By_4) + expr204 + expr205 + (expr4 * -0.5 *
    By_7) + expr206);
  double expr208 = (expr207 * expr207);
  double expr209 = (1.0 * 0.0 * Bz_3);
  double expr210 = (0.4 * 0.0 * Bz_5);
  double expr211 = (1.0 * -0.5 * Bz_6);
  double expr212 = (0.4 * -0.5 * Bz_8);
  double expr213 = (expr93 + expr94 + expr95 + expr209 + (expr4 * 0.0 * Bz_4) + expr210 + expr211 + (expr4 * -0.5 *
    Bz_7) + expr212);
  double expr214 = (0.5 * (expr202 + expr208 + (expr213 * expr213)));
  double expr215 = ((expr44 * (expr185 - ((0.5 * (expr180 + expr191 + ((expr196 * expr196) / expr179))) + expr214))) +
    expr214);
  double expr216 = ((expr180 + expr215) - expr202);
  double expr217 = (expr34 + expr105 + expr106 + expr175 + (0.0 * 0.0 * rho_4) + (-0.5 * 0.0 * rho_5) + expr177 + (0.0 *
    -0.5 * rho_7) + (-0.5 * -0.5 * rho_8));
  double expr218 = ((expr27 * expr27) / expr217);
  double expr219 = (expr45 + expr111 + expr112 + expr181 + (0.0 * 0.0 * energy_4) + (-0.5 * 0.0 * energy_5) + expr183 +
    (0.0 * -0.5 * energy_7) + (-0.5 * -0.5 * energy_8));
  double expr220 = (expr54 + expr116 + expr117 + expr186 + (0.0 * 0.0 * momy_4) + (-0.5 * 0.0 * momy_5) + expr188 + (0.0
    * -0.5 * momy_7) + (-0.5 * -0.5 * momy_8));
  double expr221 = ((expr220 * expr220) / expr217);
  double expr222 = (expr64 + expr122 + expr123 + expr192 + (0.0 * 0.0 * momz_4) + (-0.5 * 0.0 * momz_5) + expr194 + (0.0
    * -0.5 * momz_7) + (-0.5 * -0.5 * momz_8));
  double expr223 = (expr73 + expr127 + expr128 + expr197 + (0.0 * 0.0 * Bx_4) + (-0.5 * 0.0 * Bx_5) + expr199 + (0.0 *
    -0.5 * Bx_7) + (-0.5 * -0.5 * Bx_8));
  double expr224 = (expr223 * expr223);
  double expr225 = (expr83 + expr133 + expr134 + expr203 + (0.0 * 0.0 * By_4) + (-0.5 * 0.0 * By_5) + expr205 + (0.0 *
    -0.5 * By_7) + (-0.5 * -0.5 * By_8));
  double expr226 = (expr225 * expr225);
  double expr227 = (expr93 + expr139 + expr140 + expr209 + (0.0 * 0.0 * Bz_4) + (-0.5 * 0.0 * Bz_5) + expr211 + (0.0 *
    -0.5 * Bz_7) + (-0.5 * -0.5 * Bz_8));
  double expr228 = (0.5 * (expr224 + expr226 + (expr227 * expr227)));
  double expr229 = ((expr44 * (expr219 - ((0.5 * (expr218 + expr221 + ((expr222 * expr222) / expr217))) + expr228))) +
    expr228);
  double expr230 = ((expr218 + expr229) - expr224);
  double expr231 = (expr34 + expr147 + expr36 + expr175 + (expr3 * 0.0 * rho_4) + expr176 + expr177 + (expr3 * -0.5 *
    rho_7) + expr178);
  double expr232 = ((expr28 * expr28) / expr231);
  double expr233 = (expr45 + expr151 + expr47 + expr181 + (expr3 * 0.0 * energy_4) + expr182 + expr183 + (expr3 * -0.5 *
    energy_7) + expr184);
  double expr234 = (expr54 + expr154 + expr56 + expr186 + (expr3 * 0.0 * momy_4) + expr187 + expr188 + (expr3 * -0.5 *
    momy_7) + expr189);
  double expr235 = ((expr234 * expr234) / expr231);
  double expr236 = (expr64 + expr158 + expr66 + expr192 + (expr3 * 0.0 * momz_4) + expr193 + expr194 + (expr3 * -0.5 *
    momz_7) + expr195);
  double expr237 = (expr73 + expr161 + expr75 + expr197 + (expr3 * 0.0 * Bx_4) + expr198 + expr199 + (expr3 * -0.5 *
    Bx_7) + expr200);
  double expr238 = (expr237 * expr237);
  double expr239 = (expr83 + expr165 + expr85 + expr203 + (expr3 * 0.0 * By_4) + expr204 + expr205 + (expr3 * -0.5 *
    By_7) + expr206);
  double expr240 = (expr239 * expr239);
  double expr241 = (expr93 + expr169 + expr95 + expr209 + (expr3 * 0.0 * Bz_4) + expr210 + expr211 + (expr3 * -0.5 *
    Bz_7) + expr212);
  double expr242 = (0.5 * (expr238 + expr240 + (expr241 * expr241)));
  double expr243 = ((expr44 * (expr233 - ((0.5 * (expr232 + expr235 + ((expr236 * expr236) / expr231))) + expr242))) +
    expr242);
  double expr244 = ((expr232 + expr243) - expr238);
  double expr245 = (1.0 * expr3 * rho_3);
  double expr246 = (0.4 * expr3 * rho_5);
  double expr247 = (expr34 + expr35 + expr36 + expr245 + (expr4 * expr3 * rho_4) + expr246 + expr39 + expr40 + expr41);
  double expr248 = ((expr31 * expr31) / expr247);
  double expr249 = (1.0 * expr3 * energy_3);
  double expr250 = (0.4 * expr3 * energy_5);
  double expr251 = (expr45 + expr46 + expr47 + expr249 + (expr4 * expr3 * energy_4) + expr250 + expr50 + expr51 +
    expr52);
  double expr252 = (1.0 * expr3 * momy_3);
  double expr253 = (0.4 * expr3 * momy_5);
  double expr254 = (expr54 + expr55 + expr56 + expr252 + (expr4 * expr3 * momy_4) + expr253 + expr59 + expr60 + expr61);
  double expr255 = ((expr254 * expr254) / expr247);
  double expr256 = (1.0 * expr3 * momz_3);
  double expr257 = (0.4 * expr3 * momz_5);
  double expr258 = (expr64 + expr65 + expr66 + expr256 + (expr4 * expr3 * momz_4) + expr257 + expr69 + expr70 + expr71);
  double expr259 = (1.0 * expr3 * Bx_3);
  double expr260 = (0.4 * expr3 * Bx_5);
  double expr261 = (expr73 + expr74 + expr75 + expr259 + (expr4 * expr3 * Bx_4) + expr260 + expr78 + expr79 + expr80);
  double expr262 = (expr261 * expr261);
  double expr263 = (1.0 * expr3 * By_3);
  double expr264 = (0.4 * expr3 * By_5);
  double expr265 = (expr83 + expr84 + expr85 + expr263 + (expr4 * expr3 * By_4) + expr264 + expr88 + expr89 + expr90);
  double expr266 = (expr265 * expr265);
  double expr267 = (1.0 * expr3 * Bz_3);
  double expr268 = (0.4 * expr3 * Bz_5);
  double expr269 = (expr93 + expr94 + expr95 + expr267 + (expr4 * expr3 * Bz_4) + expr268 + expr98 + expr99 + expr100);
  double expr270 = (0.5 * (expr262 + expr266 + (expr269 * expr269)));
  double expr271 = ((expr44 * (expr251 - ((0.5 * (expr248 + expr255 + ((expr258 * expr258) / expr247))) + expr270))) +
    expr270);
  double expr272 = ((expr248 + expr271) - expr262);
  double expr273 = (expr34 + expr105 + expr106 + expr245 + (0.0 * expr3 * rho_4) + (-0.5 * expr3 * rho_5) + expr39 +
    expr107 + expr108);
  double expr274 = ((expr32 * expr32) / expr273);
  double expr275 = (expr45 + expr111 + expr112 + expr249 + (0.0 * expr3 * energy_4) + (-0.5 * expr3 * energy_5) + expr50
    + expr113 + expr114);
  double expr276 = (expr54 + expr116 + expr117 + expr252 + (0.0 * expr3 * momy_4) + (-0.5 * expr3 * momy_5) + expr59 +
    expr118 + expr119);
  double expr277 = ((expr276 * expr276) / expr273);
  double expr278 = (expr64 + expr122 + expr123 + expr256 + (0.0 * expr3 * momz_4) + (-0.5 * expr3 * momz_5) + expr69 +
    expr124 + expr125);
  double expr279 = (expr73 + expr127 + expr128 + expr259 + (0.0 * expr3 * Bx_4) + (-0.5 * expr3 * Bx_5) + expr78 +
    expr129 + expr130);
  double expr280 = (expr279 * expr279);
  double expr281 = (expr83 + expr133 + expr134 + expr263 + (0.0 * expr3 * By_4) + (-0.5 * expr3 * By_5) + expr88 +
    expr135 + expr136);
  double expr282 = (expr281 * expr281);
  double expr283 = (expr93 + expr139 + expr140 + expr267 + (0.0 * expr3 * Bz_4) + (-0.5 * expr3 * Bz_5) + expr98 +
    expr141 + expr142);
  double expr284 = (0.5 * (expr280 + expr282 + (expr283 * expr283)));
  double expr285 = ((expr44 * (expr275 - ((0.5 * (expr274 + expr277 + ((expr278 * expr278) / expr273))) + expr284))) +
    expr284);
  double expr286 = ((expr274 + expr285) - expr280);
  double expr287 = (expr34 + expr147 + expr36 + expr245 + (expr3 * expr3 * rho_4) + expr246 + expr39 + expr148 +
    expr41);
  double expr288 = ((expr33 * expr33) / expr287);
  double expr289 = (expr45 + expr151 + expr47 + expr249 + (expr3 * expr3 * energy_4) + expr250 + expr50 + expr152 +
    expr52);
  double expr290 = (expr54 + expr154 + expr56 + expr252 + (expr3 * expr3 * momy_4) + expr253 + expr59 + expr155 +
    expr61);
  double expr291 = ((expr290 * expr290) / expr287);
  double expr292 = (expr64 + expr158 + expr66 + expr256 + (expr3 * expr3 * momz_4) + expr257 + expr69 + expr159 +
    expr71);
  double expr293 = (expr73 + expr161 + expr75 + expr259 + (expr3 * expr3 * Bx_4) + expr260 + expr78 + expr162 + expr80);
  double expr294 = (expr293 * expr293);
  double expr295 = (expr83 + expr165 + expr85 + expr263 + (expr3 * expr3 * By_4) + expr264 + expr88 + expr166 + expr90);
  double expr296 = (expr295 * expr295);
  double expr297 = (expr93 + expr169 + expr95 + expr267 + (expr3 * expr3 * Bz_4) + expr268 + expr98 + expr170 +
    expr100);
  double expr298 = (0.5 * (expr294 + expr296 + (expr297 * expr297)));
  double expr299 = ((expr44 * (expr289 - ((0.5 * (expr288 + expr291 + ((expr292 * expr292) / expr287))) + expr298))) +
    expr298);
  double expr300 = ((expr288 + expr299) - expr294);
  double expr301 = (((expr12 * expr62) / expr42) - (expr81 * expr91));
  double expr302 = (((expr18 * expr120) / expr109) - (expr131 * expr137));
  double expr303 = (((expr21 * expr156) / expr149) - (expr163 * expr167));
  double expr304 = (((expr26 * expr190) / expr179) - (expr201 * expr207));
  double expr305 = (((expr27 * expr220) / expr217) - (expr223 * expr225));
  double expr306 = (((expr28 * expr234) / expr231) - (expr237 * expr239));
  double expr307 = (((expr31 * expr254) / expr247) - (expr261 * expr265));
  double expr308 = (((expr32 * expr276) / expr273) - (expr279 * expr281));
  double expr309 = (((expr33 * expr290) / expr287) - (expr293 * expr295));
  double expr310 = (((expr12 * expr72) / expr42) - (expr81 * expr101));
  double expr311 = (((expr18 * expr126) / expr109) - (expr131 * expr143));
  double expr312 = (((expr21 * expr160) / expr149) - (expr163 * expr171));
  double expr313 = (((expr26 * expr196) / expr179) - (expr201 * expr213));
  double expr314 = (((expr27 * expr222) / expr217) - (expr223 * expr227));
  double expr315 = (((expr28 * expr236) / expr231) - (expr237 * expr241));
  double expr316 = (((expr31 * expr258) / expr247) - (expr261 * expr269));
  double expr317 = (((expr32 * expr278) / expr273) - (expr279 * expr283));
  double expr318 = (((expr33 * expr292) / expr287) - (expr293 * expr297));
  double expr319 = (expr1 * expr1 * 1.0 * 1.0 * 0.0);
  double expr320 = (expr13 * expr1 * 1.0 * 1.0 * 0.0);
  double expr321 = (expr1 * expr13 * 1.0 * 1.0 * 0.0);
  double expr322 = (expr319 + expr320 + expr319 + expr321 + (expr13 * expr13 * 1.0 * 1.0 * 0.0) + expr321 + expr319 +
    expr320 + expr319);
  double expr323 = (expr12 / expr42);
  double expr324 = (expr91 * expr323);
  double expr325 = (expr62 / expr42);
  double expr326 = (expr81 * expr325);
  double expr327 = (expr324 - expr326);
  double expr328 = (expr18 / expr109);
  double expr329 = (expr137 * expr328);
  double expr330 = (expr120 / expr109);
  double expr331 = (expr131 * expr330);
  double expr332 = (expr329 - expr331);
  double expr333 = (expr21 / expr149);
  double expr334 = (expr167 * expr333);
  double expr335 = (expr156 / expr149);
  double expr336 = (expr163 * expr335);
  double expr337 = (expr334 - expr336);
  double expr338 = (expr26 / expr179);
  double expr339 = (expr207 * expr338);
  double expr340 = (expr190 / expr179);
  double expr341 = (expr201 * expr340);
  double expr342 = (expr339 - expr341);
  double expr343 = (expr27 / expr217);
  double expr344 = (expr225 * expr343);
  double expr345 = (expr220 / expr217);
  double expr346 = (expr223 * expr345);
  double expr347 = (expr344 - expr346);
  double expr348 = (expr28 / expr231);
  double expr349 = (expr239 * expr348);
  double expr350 = (expr234 / expr231);
  double expr351 = (expr237 * expr350);
  double expr352 = (expr349 - expr351);
  double expr353 = (expr31 / expr247);
  double expr354 = (expr265 * expr353);
  double expr355 = (expr254 / expr247);
  double expr356 = (expr261 * expr355);
  double expr357 = (expr354 - expr356);
  double expr358 = (expr32 / expr273);
  double expr359 = (expr281 * expr358);
  double expr360 = (expr276 / expr273);
  double expr361 = (expr279 * expr360);
  double expr362 = (expr359 - expr361);
  double expr363 = (expr33 / expr287);
  double expr364 = (expr295 * expr363);
  double expr365 = (expr290 / expr287);
  double expr366 = (expr293 * expr365);
  double expr367 = (expr364 - expr366);
  double expr368 = (expr72 / expr42);
  double expr369 = ((expr101 * expr323) - (expr81 * expr368));
  double expr370 = (expr126 / expr109);
  double expr371 = ((expr143 * expr328) - (expr131 * expr370));
  double expr372 = (expr160 / expr149);
  double expr373 = ((expr171 * expr333) - (expr163 * expr372));
  double expr374 = (expr196 / expr179);
  double expr375 = ((expr213 * expr338) - (expr201 * expr374));
  double expr376 = (expr222 / expr217);
  double expr377 = ((expr227 * expr343) - (expr223 * expr376));
  double expr378 = (expr236 / expr231);
  double expr379 = ((expr241 * expr348) - (expr237 * expr378));
  double expr380 = (expr258 / expr247);
  double expr381 = ((expr269 * expr353) - (expr261 * expr380));
  double expr382 = (expr278 / expr273);
  double expr383 = ((expr283 * expr358) - (expr279 * expr382));
  double expr384 = (expr292 / expr287);
  double expr385 = ((expr297 * expr363) - (expr293 * expr384));
  double expr386 = (expr53 + expr103);
  double expr387 = ((expr81 * expr323) + (expr91 * expr325) + (expr101 * expr368));
  double expr388 = ((expr386 * expr323) - (expr81 * expr387));
  double expr389 = (expr115 + expr145);
  double expr390 = ((expr131 * expr328) + (expr137 * expr330) + (expr143 * expr370));
  double expr391 = ((expr389 * expr328) - (expr131 * expr390));
  double expr392 = (expr153 + expr173);
  double expr393 = ((expr163 * expr333) + (expr167 * expr335) + (expr171 * expr372));
  double expr394 = ((expr392 * expr333) - (expr163 * expr393));
  double expr395 = (expr185 + expr215);
  double expr396 = ((expr201 * expr338) + (expr207 * expr340) + (expr213 * expr374));
  double expr397 = ((expr395 * expr338) - (expr201 * expr396));
  double expr398 = (expr219 + expr229);
  double expr399 = ((expr223 * expr343) + (expr225 * expr345) + (expr227 * expr376));
  double expr400 = ((expr398 * expr343) - (expr223 * expr399));
  double expr401 = (expr233 + expr243);
  double expr402 = ((expr237 * expr348) + (expr239 * expr350) + (expr241 * expr378));
  double expr403 = ((expr401 * expr348) - (expr237 * expr402));
  double expr404 = (expr251 + expr271);
  double expr405 = ((expr261 * expr353) + (expr265 * expr355) + (expr269 * expr380));
  double expr406 = ((expr404 * expr353) - (expr261 * expr405));
  double expr407 = (expr275 + expr285);
  double expr408 = ((expr279 * expr358) + (expr281 * expr360) + (expr283 * expr382));
  double expr409 = ((expr407 * expr358) - (expr279 * expr408));
  double expr410 = (expr289 + expr299);
  double expr411 = ((expr293 * expr363) + (expr295 * expr365) + (expr297 * expr384));
  double expr412 = ((expr410 * expr363) - (expr293 * expr411));
  double expr413 = (-3.0 * expr3);
  double expr414 = (3.0 * expr3);
  double expr415 = (expr1 * expr1 * expr413 * 1.0 * 0.0);
  double expr416 = (expr13 * expr1 * 0.0 * 1.0 * 0.0);
  double expr417 = (expr1 * expr1 * expr414 * 1.0 * 0.0);
  double expr418 = (expr13 * expr13 * 0.0 * 1.0 * 0.0);
  double expr419 = (expr1 * expr1 * 1.0 * expr4 * 0.0);
  double expr420 = (expr1 * expr13 * 1.0 * 0.0 * 0.0);
  double expr421 = (expr13 * expr13 * 1.0 * 0.0 * 0.0);
  double expr422 = (expr1 * expr1 * 1.0 * expr3 * 0.0);
  double expr423 = (expr13 * expr13 * 0.0 * 0.0 * 0.0);
  double expr424 = (expr1 * expr1 * 1.0 * 0.4 * 0.0);
  double expr425 = (expr13 * expr1 * 1.0 * 0.4 * 0.0);
  double expr426 = (expr1 * expr13 * 1.0 * -0.5 * 0.0);
  double expr427 = (expr1 * expr1 * expr413 * 0.4 * 0.0);
  double expr428 = (expr13 * expr1 * 0.0 * 0.4 * 0.0);
  double expr429 = (expr1 * expr1 * expr414 * 0.4 * 0.0);
  double expr430 = (((expr62 * expr12) / expr42) - (expr91 * expr81));
  double expr431 = (((expr120 * expr18) / expr109) - (expr137 * expr131));
  double expr432 = (((expr156 * expr21) / expr149) - (expr167 * expr163));
  double expr433 = (((expr190 * expr26) / expr179) - (expr207 * expr201));
  double expr434 = (((expr220 * expr27) / expr217) - (expr225 * expr223));
  double expr435 = (((expr234 * expr28) / expr231) - (expr239 * expr237));
  double expr436 = (((expr254 * expr31) / expr247) - (expr265 * expr261));
  double expr437 = (((expr276 * expr32) / expr273) - (expr281 * expr279));
  double expr438 = (((expr290 * expr33) / expr287) - (expr295 * expr293));
  double expr439 = ((expr63 + expr103) - expr92);
  double expr440 = ((expr121 + expr145) - expr138);
  double expr441 = ((expr157 + expr173) - expr168);
  double expr442 = ((expr191 + expr215) - expr208);
  double expr443 = ((expr221 + expr229) - expr226);
  double expr444 = ((expr235 + expr243) - expr240);
  double expr445 = ((expr255 + expr271) - expr266);
  double expr446 = ((expr277 + expr285) - expr282);
  double expr447 = ((expr291 + expr299) - expr296);
  double expr448 = (((expr62 * expr72) / expr42) - (expr91 * expr101));
  double expr449 = (((expr120 * expr126) / expr109) - (expr137 * expr143));
  double expr450 = (((expr156 * expr160) / expr149) - (expr167 * expr171));
  double expr451 = (((expr190 * expr196) / expr179) - (expr207 * expr213));
  double expr452 = (((expr220 * expr222) / expr217) - (expr225 * expr227));
  double expr453 = (((expr234 * expr236) / expr231) - (expr239 * expr241));
  double expr454 = (((expr254 * expr258) / expr247) - (expr265 * expr269));
  double expr455 = (((expr276 * expr278) / expr273) - (expr281 * expr283));
  double expr456 = (((expr290 * expr292) / expr287) - (expr295 * expr297));
  double expr457 = (expr326 - expr324);
  double expr458 = (expr331 - expr329);
  double expr459 = (expr336 - expr334);
  double expr460 = (expr341 - expr339);
  double expr461 = (expr346 - expr344);
  double expr462 = (expr351 - expr349);
  double expr463 = (expr356 - expr354);
  double expr464 = (expr361 - expr359);
  double expr465 = (expr366 - expr364);
  double expr466 = ((expr101 * expr325) - (expr91 * expr368));
  double expr467 = ((expr143 * expr330) - (expr137 * expr370));
  double expr468 = ((expr171 * expr335) - (expr167 * expr372));
  double expr469 = ((expr213 * expr340) - (expr207 * expr374));
  double expr470 = ((expr227 * expr345) - (expr225 * expr376));
  double expr471 = ((expr241 * expr350) - (expr239 * expr378));
  double expr472 = ((expr269 * expr355) - (expr265 * expr380));
  double expr473 = ((expr283 * expr360) - (expr281 * expr382));
  double expr474 = ((expr297 * expr365) - (expr295 * expr384));
  double expr475 = ((expr386 * expr325) - (expr91 * expr387));
  double expr476 = ((expr389 * expr330) - (expr137 * expr390));
  double expr477 = ((expr392 * expr335) - (expr167 * expr393));
  double expr478 = ((expr395 * expr340) - (expr207 * expr396));
  double expr479 = ((expr398 * expr345) - (expr225 * expr399));
  double expr480 = ((expr401 * expr350) - (expr239 * expr402));
  double expr481 = ((expr404 * expr355) - (expr265 * expr405));
  double expr482 = ((expr407 * expr360) - (expr281 * expr408));
  double expr483 = ((expr410 * expr365) - (expr295 * expr411));
  double expr484 = (expr1 * expr1 * expr4 * 1.0 * 0.0);
  double expr485 = (expr1 * expr1 * expr3 * 1.0 * 0.0);
  double expr486 = (expr1 * expr1 * 0.4 * 1.0 * 0.0);
  double expr487 = (expr13 * expr1 * -0.5 * 1.0 * 0.0);
  double expr488 = (expr1 * expr13 * 0.4 * 1.0 * 0.0);
  double expr489 = (expr1 * expr1 * 1.0 * expr413 * 0.0);
  double expr490 = (expr1 * expr1 * 1.0 * expr414 * 0.0);
  double expr491 = (expr1 * expr1 * 0.4 * expr413 * 0.0);
  double expr492 = (expr1 * expr13 * 0.4 * 0.0 * 0.0);
  double expr493 = (expr1 * expr1 * 0.4 * expr414 * 0.0);

  volume_integral->dg_volume_integral_rho_0 = 0.0;
  volume_integral->dg_volume_integral_rho_1 = 0.0;
  volume_integral->dg_volume_integral_rho_2 = 0.0;
  volume_integral->dg_volume_integral_rho_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr62) + (expr13 * expr1 * 1.0 * 1.0 *
    expr120) + (expr1 * expr1 * 1.0 * 1.0 * expr156) + (expr1 * expr13 * 1.0 * 1.0 * expr190) + (expr13 * expr13 * 1.0 *
    1.0 * expr220) + (expr1 * expr13 * 1.0 * 1.0 * expr234) + (expr1 * expr1 * 1.0 * 1.0 * expr254) + (expr13 * expr1 *
    1.0 * 1.0 * expr276) + (expr1 * expr1 * 1.0 * 1.0 * expr290));
  volume_integral->dg_volume_integral_rho_4 = ((expr1 * expr1 * expr4 * 1.0 * expr62) + (expr13 * expr1 * 0.0 * 1.0 *
    expr120) + (expr1 * expr1 * expr3 * 1.0 * expr156) + (expr1 * expr13 * expr4 * 1.0 * expr190) + (expr13 * expr13 *
    0.0 * 1.0 * expr220) + (expr1 * expr13 * expr3 * 1.0 * expr234) + (expr1 * expr1 * expr4 * 1.0 * expr254) + (expr13
    * expr1 * 0.0 * 1.0 * expr276) + (expr1 * expr1 * expr3 * 1.0 * expr290));
  volume_integral->dg_volume_integral_rho_5 = ((expr1 * expr1 * 0.4 * 1.0 * expr62) + (expr13 * expr1 * -0.5 * 1.0 *
    expr120) + (expr1 * expr1 * 0.4 * 1.0 * expr156) + (expr1 * expr13 * 0.4 * 1.0 * expr190) + (expr13 * expr13 * -0.5
    * 1.0 * expr220) + (expr1 * expr13 * 0.4 * 1.0 * expr234) + (expr1 * expr1 * 0.4 * 1.0 * expr254) + (expr13 * expr1
    * -0.5 * 1.0 * expr276) + (expr1 * expr1 * 0.4 * 1.0 * expr290));
  volume_integral->dg_volume_integral_rho_6 = ((expr1 * expr1 * 1.0 * expr413 * expr62) + (expr13 * expr1 * 1.0 *
    expr413 * expr120) + (expr1 * expr1 * 1.0 * expr413 * expr156) + (expr1 * expr13 * 1.0 * 0.0 * expr190) + (expr13 *
    expr13 * 1.0 * 0.0 * expr220) + (expr1 * expr13 * 1.0 * 0.0 * expr234) + (expr1 * expr1 * 1.0 * expr414 * expr254) +
    (expr13 * expr1 * 1.0 * expr414 * expr276) + (expr1 * expr1 * 1.0 * expr414 * expr290));
  volume_integral->dg_volume_integral_rho_7 = ((expr1 * expr1 * expr4 * expr413 * expr62) + (expr13 * expr1 * 0.0 *
    expr413 * expr120) + (expr1 * expr1 * expr3 * expr413 * expr156) + (expr1 * expr13 * expr4 * 0.0 * expr190) +
    (expr13 * expr13 * 0.0 * 0.0 * expr220) + (expr1 * expr13 * expr3 * 0.0 * expr234) + (expr1 * expr1 * expr4 *
    expr414 * expr254) + (expr13 * expr1 * 0.0 * expr414 * expr276) + (expr1 * expr1 * expr3 * expr414 * expr290));
  volume_integral->dg_volume_integral_rho_8 = ((expr1 * expr1 * 0.4 * expr413 * expr62) + (expr13 * expr1 * -0.5 *
    expr413 * expr120) + (expr1 * expr1 * 0.4 * expr413 * expr156) + (expr1 * expr13 * 0.4 * 0.0 * expr190) + (expr13 *
    expr13 * -0.5 * 0.0 * expr220) + (expr1 * expr13 * 0.4 * 0.0 * expr234) + (expr1 * expr1 * 0.4 * expr414 * expr254)
    + (expr13 * expr1 * -0.5 * expr414 * expr276) + (expr1 * expr1 * 0.4 * expr414 * expr290));

  volume_integral->dg_volume_integral_momx_0 = 0.0;
  volume_integral->dg_volume_integral_momx_1 = 0.0;
  volume_integral->dg_volume_integral_momx_2 = 0.0;
  volume_integral->dg_volume_integral_momx_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr430) + (expr13 * expr1 * 1.0 * 1.0 *
    expr431) + (expr1 * expr1 * 1.0 * 1.0 * expr432) + (expr1 * expr13 * 1.0 * 1.0 * expr433) + (expr13 * expr13 * 1.0 *
    1.0 * expr434) + (expr1 * expr13 * 1.0 * 1.0 * expr435) + (expr1 * expr1 * 1.0 * 1.0 * expr436) + (expr13 * expr1 *
    1.0 * 1.0 * expr437) + (expr1 * expr1 * 1.0 * 1.0 * expr438));
  volume_integral->dg_volume_integral_momx_4 = ((expr1 * expr1 * expr4 * 1.0 * expr430) + (expr13 * expr1 * 0.0 * 1.0 *
    expr431) + (expr1 * expr1 * expr3 * 1.0 * expr432) + (expr1 * expr13 * expr4 * 1.0 * expr433) + (expr13 * expr13 *
    0.0 * 1.0 * expr434) + (expr1 * expr13 * expr3 * 1.0 * expr435) + (expr1 * expr1 * expr4 * 1.0 * expr436) + (expr13
    * expr1 * 0.0 * 1.0 * expr437) + (expr1 * expr1 * expr3 * 1.0 * expr438));
  volume_integral->dg_volume_integral_momx_5 = ((expr1 * expr1 * 0.4 * 1.0 * expr430) + (expr13 * expr1 * -0.5 * 1.0 *
    expr431) + (expr1 * expr1 * 0.4 * 1.0 * expr432) + (expr1 * expr13 * 0.4 * 1.0 * expr433) + (expr13 * expr13 * -0.5
    * 1.0 * expr434) + (expr1 * expr13 * 0.4 * 1.0 * expr435) + (expr1 * expr1 * 0.4 * 1.0 * expr436) + (expr13 * expr1
    * -0.5 * 1.0 * expr437) + (expr1 * expr1 * 0.4 * 1.0 * expr438));
  volume_integral->dg_volume_integral_momx_6 = ((expr1 * expr1 * 1.0 * expr413 * expr430) + (expr13 * expr1 * 1.0 *
    expr413 * expr431) + (expr1 * expr1 * 1.0 * expr413 * expr432) + (expr1 * expr13 * 1.0 * 0.0 * expr433) + (expr13 *
    expr13 * 1.0 * 0.0 * expr434) + (expr1 * expr13 * 1.0 * 0.0 * expr435) + (expr1 * expr1 * 1.0 * expr414 * expr436) +
    (expr13 * expr1 * 1.0 * expr414 * expr437) + (expr1 * expr1 * 1.0 * expr414 * expr438));
  volume_integral->dg_volume_integral_momx_7 = ((expr1 * expr1 * expr4 * expr413 * expr430) + (expr13 * expr1 * 0.0 *
    expr413 * expr431) + (expr1 * expr1 * expr3 * expr413 * expr432) + (expr1 * expr13 * expr4 * 0.0 * expr433) +
    (expr13 * expr13 * 0.0 * 0.0 * expr434) + (expr1 * expr13 * expr3 * 0.0 * expr435) + (expr1 * expr1 * expr4 *
    expr414 * expr436) + (expr13 * expr1 * 0.0 * expr414 * expr437) + (expr1 * expr1 * expr3 * expr414 * expr438));
  volume_integral->dg_volume_integral_momx_8 = ((expr1 * expr1 * 0.4 * expr413 * expr430) + (expr13 * expr1 * -0.5 *
    expr413 * expr431) + (expr1 * expr1 * 0.4 * expr413 * expr432) + (expr1 * expr13 * 0.4 * 0.0 * expr433) + (expr13 *
    expr13 * -0.5 * 0.0 * expr434) + (expr1 * expr13 * 0.4 * 0.0 * expr435) + (expr1 * expr1 * 0.4 * expr414 * expr436)
    + (expr13 * expr1 * -0.5 * expr414 * expr437) + (expr1 * expr1 * 0.4 * expr414 * expr438));

  volume_integral->dg_volume_integral_momy_0 = 0.0;
  volume_integral->dg_volume_integral_momy_1 = 0.0;
  volume_integral->dg_volume_integral_momy_2 = 0.0;
  volume_integral->dg_volume_integral_momy_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr439) + (expr13 * expr1 * 1.0 * 1.0 *
    expr440) + (expr1 * expr1 * 1.0 * 1.0 * expr441) + (expr1 * expr13 * 1.0 * 1.0 * expr442) + (expr13 * expr13 * 1.0 *
    1.0 * expr443) + (expr1 * expr13 * 1.0 * 1.0 * expr444) + (expr1 * expr1 * 1.0 * 1.0 * expr445) + (expr13 * expr1 *
    1.0 * 1.0 * expr446) + (expr1 * expr1 * 1.0 * 1.0 * expr447));
  volume_integral->dg_volume_integral_momy_4 = ((expr1 * expr1 * expr4 * 1.0 * expr439) + (expr13 * expr1 * 0.0 * 1.0 *
    expr440) + (expr1 * expr1 * expr3 * 1.0 * expr441) + (expr1 * expr13 * expr4 * 1.0 * expr442) + (expr13 * expr13 *
    0.0 * 1.0 * expr443) + (expr1 * expr13 * expr3 * 1.0 * expr444) + (expr1 * expr1 * expr4 * 1.0 * expr445) + (expr13
    * expr1 * 0.0 * 1.0 * expr446) + (expr1 * expr1 * expr3 * 1.0 * expr447));
  volume_integral->dg_volume_integral_momy_5 = ((expr1 * expr1 * 0.4 * 1.0 * expr439) + (expr13 * expr1 * -0.5 * 1.0 *
    expr440) + (expr1 * expr1 * 0.4 * 1.0 * expr441) + (expr1 * expr13 * 0.4 * 1.0 * expr442) + (expr13 * expr13 * -0.5
    * 1.0 * expr443) + (expr1 * expr13 * 0.4 * 1.0 * expr444) + (expr1 * expr1 * 0.4 * 1.0 * expr445) + (expr13 * expr1
    * -0.5 * 1.0 * expr446) + (expr1 * expr1 * 0.4 * 1.0 * expr447));
  volume_integral->dg_volume_integral_momy_6 = ((expr1 * expr1 * 1.0 * expr413 * expr439) + (expr13 * expr1 * 1.0 *
    expr413 * expr440) + (expr1 * expr1 * 1.0 * expr413 * expr441) + (expr1 * expr13 * 1.0 * 0.0 * expr442) + (expr13 *
    expr13 * 1.0 * 0.0 * expr443) + (expr1 * expr13 * 1.0 * 0.0 * expr444) + (expr1 * expr1 * 1.0 * expr414 * expr445) +
    (expr13 * expr1 * 1.0 * expr414 * expr446) + (expr1 * expr1 * 1.0 * expr414 * expr447));
  volume_integral->dg_volume_integral_momy_7 = ((expr1 * expr1 * expr4 * expr413 * expr439) + (expr13 * expr1 * 0.0 *
    expr413 * expr440) + (expr1 * expr1 * expr3 * expr413 * expr441) + (expr1 * expr13 * expr4 * 0.0 * expr442) +
    (expr13 * expr13 * 0.0 * 0.0 * expr443) + (expr1 * expr13 * expr3 * 0.0 * expr444) + (expr1 * expr1 * expr4 *
    expr414 * expr445) + (expr13 * expr1 * 0.0 * expr414 * expr446) + (expr1 * expr1 * expr3 * expr414 * expr447));
  volume_integral->dg_volume_integral_momy_8 = ((expr1 * expr1 * 0.4 * expr413 * expr439) + (expr13 * expr1 * -0.5 *
    expr413 * expr440) + (expr1 * expr1 * 0.4 * expr413 * expr441) + (expr1 * expr13 * 0.4 * 0.0 * expr442) + (expr13 *
    expr13 * -0.5 * 0.0 * expr443) + (expr1 * expr13 * 0.4 * 0.0 * expr444) + (expr1 * expr1 * 0.4 * expr414 * expr445)
    + (expr13 * expr1 * -0.5 * expr414 * expr446) + (expr1 * expr1 * 0.4 * expr414 * expr447));

  volume_integral->dg_volume_integral_momz_0 = 0.0;
  volume_integral->dg_volume_integral_momz_1 = 0.0;
  volume_integral->dg_volume_integral_momz_2 = 0.0;
  volume_integral->dg_volume_integral_momz_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr448) + (expr13 * expr1 * 1.0 * 1.0 *
    expr449) + (expr1 * expr1 * 1.0 * 1.0 * expr450) + (expr1 * expr13 * 1.0 * 1.0 * expr451) + (expr13 * expr13 * 1.0 *
    1.0 * expr452) + (expr1 * expr13 * 1.0 * 1.0 * expr453) + (expr1 * expr1 * 1.0 * 1.0 * expr454) + (expr13 * expr1 *
    1.0 * 1.0 * expr455) + (expr1 * expr1 * 1.0 * 1.0 * expr456));
  volume_integral->dg_volume_integral_momz_4 = ((expr1 * expr1 * expr4 * 1.0 * expr448) + (expr13 * expr1 * 0.0 * 1.0 *
    expr449) + (expr1 * expr1 * expr3 * 1.0 * expr450) + (expr1 * expr13 * expr4 * 1.0 * expr451) + (expr13 * expr13 *
    0.0 * 1.0 * expr452) + (expr1 * expr13 * expr3 * 1.0 * expr453) + (expr1 * expr1 * expr4 * 1.0 * expr454) + (expr13
    * expr1 * 0.0 * 1.0 * expr455) + (expr1 * expr1 * expr3 * 1.0 * expr456));
  volume_integral->dg_volume_integral_momz_5 = ((expr1 * expr1 * 0.4 * 1.0 * expr448) + (expr13 * expr1 * -0.5 * 1.0 *
    expr449) + (expr1 * expr1 * 0.4 * 1.0 * expr450) + (expr1 * expr13 * 0.4 * 1.0 * expr451) + (expr13 * expr13 * -0.5
    * 1.0 * expr452) + (expr1 * expr13 * 0.4 * 1.0 * expr453) + (expr1 * expr1 * 0.4 * 1.0 * expr454) + (expr13 * expr1
    * -0.5 * 1.0 * expr455) + (expr1 * expr1 * 0.4 * 1.0 * expr456));
  volume_integral->dg_volume_integral_momz_6 = ((expr1 * expr1 * 1.0 * expr413 * expr448) + (expr13 * expr1 * 1.0 *
    expr413 * expr449) + (expr1 * expr1 * 1.0 * expr413 * expr450) + (expr1 * expr13 * 1.0 * 0.0 * expr451) + (expr13 *
    expr13 * 1.0 * 0.0 * expr452) + (expr1 * expr13 * 1.0 * 0.0 * expr453) + (expr1 * expr1 * 1.0 * expr414 * expr454) +
    (expr13 * expr1 * 1.0 * expr414 * expr455) + (expr1 * expr1 * 1.0 * expr414 * expr456));
  volume_integral->dg_volume_integral_momz_7 = ((expr1 * expr1 * expr4 * expr413 * expr448) + (expr13 * expr1 * 0.0 *
    expr413 * expr449) + (expr1 * expr1 * expr3 * expr413 * expr450) + (expr1 * expr13 * expr4 * 0.0 * expr451) +
    (expr13 * expr13 * 0.0 * 0.0 * expr452) + (expr1 * expr13 * expr3 * 0.0 * expr453) + (expr1 * expr1 * expr4 *
    expr414 * expr454) + (expr13 * expr1 * 0.0 * expr414 * expr455) + (expr1 * expr1 * expr3 * expr414 * expr456));
  volume_integral->dg_volume_integral_momz_8 = ((expr1 * expr1 * 0.4 * expr413 * expr448) + (expr13 * expr1 * -0.5 *
    expr413 * expr449) + (expr1 * expr1 * 0.4 * expr413 * expr450) + (expr1 * expr13 * 0.4 * 0.0 * expr451) + (expr13 *
    expr13 * -0.5 * 0.0 * expr452) + (expr1 * expr13 * 0.4 * 0.0 * expr453) + (expr1 * expr1 * 0.4 * expr414 * expr454)
    + (expr13 * expr1 * -0.5 * expr414 * expr455) + (expr1 * expr1 * 0.4 * expr414 * expr456));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;
  volume_integral->dg_volume_integral_Bx_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr457) + (expr13 * expr1 * 1.0 * 1.0 *
    expr458) + (expr1 * expr1 * 1.0 * 1.0 * expr459) + (expr1 * expr13 * 1.0 * 1.0 * expr460) + (expr13 * expr13 * 1.0 *
    1.0 * expr461) + (expr1 * expr13 * 1.0 * 1.0 * expr462) + (expr1 * expr1 * 1.0 * 1.0 * expr463) + (expr13 * expr1 *
    1.0 * 1.0 * expr464) + (expr1 * expr1 * 1.0 * 1.0 * expr465));
  volume_integral->dg_volume_integral_Bx_4 = ((expr1 * expr1 * expr4 * 1.0 * expr457) + (expr13 * expr1 * 0.0 * 1.0 *
    expr458) + (expr1 * expr1 * expr3 * 1.0 * expr459) + (expr1 * expr13 * expr4 * 1.0 * expr460) + (expr13 * expr13 *
    0.0 * 1.0 * expr461) + (expr1 * expr13 * expr3 * 1.0 * expr462) + (expr1 * expr1 * expr4 * 1.0 * expr463) + (expr13
    * expr1 * 0.0 * 1.0 * expr464) + (expr1 * expr1 * expr3 * 1.0 * expr465));
  volume_integral->dg_volume_integral_Bx_5 = ((expr1 * expr1 * 0.4 * 1.0 * expr457) + (expr13 * expr1 * -0.5 * 1.0 *
    expr458) + (expr1 * expr1 * 0.4 * 1.0 * expr459) + (expr1 * expr13 * 0.4 * 1.0 * expr460) + (expr13 * expr13 * -0.5
    * 1.0 * expr461) + (expr1 * expr13 * 0.4 * 1.0 * expr462) + (expr1 * expr1 * 0.4 * 1.0 * expr463) + (expr13 * expr1
    * -0.5 * 1.0 * expr464) + (expr1 * expr1 * 0.4 * 1.0 * expr465));
  volume_integral->dg_volume_integral_Bx_6 = ((expr1 * expr1 * 1.0 * expr413 * expr457) + (expr13 * expr1 * 1.0 *
    expr413 * expr458) + (expr1 * expr1 * 1.0 * expr413 * expr459) + (expr1 * expr13 * 1.0 * 0.0 * expr460) + (expr13 *
    expr13 * 1.0 * 0.0 * expr461) + (expr1 * expr13 * 1.0 * 0.0 * expr462) + (expr1 * expr1 * 1.0 * expr414 * expr463) +
    (expr13 * expr1 * 1.0 * expr414 * expr464) + (expr1 * expr1 * 1.0 * expr414 * expr465));
  volume_integral->dg_volume_integral_Bx_7 = ((expr1 * expr1 * expr4 * expr413 * expr457) + (expr13 * expr1 * 0.0 *
    expr413 * expr458) + (expr1 * expr1 * expr3 * expr413 * expr459) + (expr1 * expr13 * expr4 * 0.0 * expr460) +
    (expr13 * expr13 * 0.0 * 0.0 * expr461) + (expr1 * expr13 * expr3 * 0.0 * expr462) + (expr1 * expr1 * expr4 *
    expr414 * expr463) + (expr13 * expr1 * 0.0 * expr414 * expr464) + (expr1 * expr1 * expr3 * expr414 * expr465));
  volume_integral->dg_volume_integral_Bx_8 = ((expr1 * expr1 * 0.4 * expr413 * expr457) + (expr13 * expr1 * -0.5 *
    expr413 * expr458) + (expr1 * expr1 * 0.4 * expr413 * expr459) + (expr1 * expr13 * 0.4 * 0.0 * expr460) + (expr13 *
    expr13 * -0.5 * 0.0 * expr461) + (expr1 * expr13 * 0.4 * 0.0 * expr462) + (expr1 * expr1 * 0.4 * expr414 * expr463)
    + (expr13 * expr1 * -0.5 * expr414 * expr464) + (expr1 * expr1 * 0.4 * expr414 * expr465));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = 0.0;
  volume_integral->dg_volume_integral_By_2 = 0.0;
  volume_integral->dg_volume_integral_By_3 = expr322;
  volume_integral->dg_volume_integral_By_4 = (expr484 + expr416 + expr485 + (expr1 * expr13 * expr4 * 1.0 * 0.0) +
    expr418 + (expr1 * expr13 * expr3 * 1.0 * 0.0) + expr484 + expr416 + expr485);
  volume_integral->dg_volume_integral_By_5 = (expr486 + expr487 + expr486 + expr488 + (expr13 * expr13 * -0.5 * 1.0 *
    0.0) + expr488 + expr486 + expr487 + expr486);
  volume_integral->dg_volume_integral_By_6 = (expr489 + (expr13 * expr1 * 1.0 * expr413 * 0.0) + expr489 + expr420 +
    expr421 + expr420 + expr490 + (expr13 * expr1 * 1.0 * expr414 * 0.0) + expr490);
  volume_integral->dg_volume_integral_By_7 = ((expr1 * expr1 * expr4 * expr413 * 0.0) + (expr13 * expr1 * 0.0 * expr413
    * 0.0) + (expr1 * expr1 * expr3 * expr413 * 0.0) + (expr1 * expr13 * expr4 * 0.0 * 0.0) + expr423 + (expr1 * expr13
    * expr3 * 0.0 * 0.0) + (expr1 * expr1 * expr4 * expr414 * 0.0) + (expr13 * expr1 * 0.0 * expr414 * 0.0) + (expr1 *
    expr1 * expr3 * expr414 * 0.0));
  volume_integral->dg_volume_integral_By_8 = (expr491 + (expr13 * expr1 * -0.5 * expr413 * 0.0) + expr491 + expr492 +
    (expr13 * expr13 * -0.5 * 0.0 * 0.0) + expr492 + expr493 + (expr13 * expr1 * -0.5 * expr414 * 0.0) + expr493);

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = 0.0;
  volume_integral->dg_volume_integral_Bz_2 = 0.0;
  volume_integral->dg_volume_integral_Bz_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr466) + (expr13 * expr1 * 1.0 * 1.0 *
    expr467) + (expr1 * expr1 * 1.0 * 1.0 * expr468) + (expr1 * expr13 * 1.0 * 1.0 * expr469) + (expr13 * expr13 * 1.0 *
    1.0 * expr470) + (expr1 * expr13 * 1.0 * 1.0 * expr471) + (expr1 * expr1 * 1.0 * 1.0 * expr472) + (expr13 * expr1 *
    1.0 * 1.0 * expr473) + (expr1 * expr1 * 1.0 * 1.0 * expr474));
  volume_integral->dg_volume_integral_Bz_4 = ((expr1 * expr1 * expr4 * 1.0 * expr466) + (expr13 * expr1 * 0.0 * 1.0 *
    expr467) + (expr1 * expr1 * expr3 * 1.0 * expr468) + (expr1 * expr13 * expr4 * 1.0 * expr469) + (expr13 * expr13 *
    0.0 * 1.0 * expr470) + (expr1 * expr13 * expr3 * 1.0 * expr471) + (expr1 * expr1 * expr4 * 1.0 * expr472) + (expr13
    * expr1 * 0.0 * 1.0 * expr473) + (expr1 * expr1 * expr3 * 1.0 * expr474));
  volume_integral->dg_volume_integral_Bz_5 = ((expr1 * expr1 * 0.4 * 1.0 * expr466) + (expr13 * expr1 * -0.5 * 1.0 *
    expr467) + (expr1 * expr1 * 0.4 * 1.0 * expr468) + (expr1 * expr13 * 0.4 * 1.0 * expr469) + (expr13 * expr13 * -0.5
    * 1.0 * expr470) + (expr1 * expr13 * 0.4 * 1.0 * expr471) + (expr1 * expr1 * 0.4 * 1.0 * expr472) + (expr13 * expr1
    * -0.5 * 1.0 * expr473) + (expr1 * expr1 * 0.4 * 1.0 * expr474));
  volume_integral->dg_volume_integral_Bz_6 = ((expr1 * expr1 * 1.0 * expr413 * expr466) + (expr13 * expr1 * 1.0 *
    expr413 * expr467) + (expr1 * expr1 * 1.0 * expr413 * expr468) + (expr1 * expr13 * 1.0 * 0.0 * expr469) + (expr13 *
    expr13 * 1.0 * 0.0 * expr470) + (expr1 * expr13 * 1.0 * 0.0 * expr471) + (expr1 * expr1 * 1.0 * expr414 * expr472) +
    (expr13 * expr1 * 1.0 * expr414 * expr473) + (expr1 * expr1 * 1.0 * expr414 * expr474));
  volume_integral->dg_volume_integral_Bz_7 = ((expr1 * expr1 * expr4 * expr413 * expr466) + (expr13 * expr1 * 0.0 *
    expr413 * expr467) + (expr1 * expr1 * expr3 * expr413 * expr468) + (expr1 * expr13 * expr4 * 0.0 * expr469) +
    (expr13 * expr13 * 0.0 * 0.0 * expr470) + (expr1 * expr13 * expr3 * 0.0 * expr471) + (expr1 * expr1 * expr4 *
    expr414 * expr472) + (expr13 * expr1 * 0.0 * expr414 * expr473) + (expr1 * expr1 * expr3 * expr414 * expr474));
  volume_integral->dg_volume_integral_Bz_8 = ((expr1 * expr1 * 0.4 * expr413 * expr466) + (expr13 * expr1 * -0.5 *
    expr413 * expr467) + (expr1 * expr1 * 0.4 * expr413 * expr468) + (expr1 * expr13 * 0.4 * 0.0 * expr469) + (expr13 *
    expr13 * -0.5 * 0.0 * expr470) + (expr1 * expr13 * 0.4 * 0.0 * expr471) + (expr1 * expr1 * 0.4 * expr414 * expr472)
    + (expr13 * expr1 * -0.5 * expr414 * expr473) + (expr1 * expr1 * 0.4 * expr414 * expr474));

  volume_integral->dg_volume_integral_energy_0 = 0.0;
  volume_integral->dg_volume_integral_energy_1 = 0.0;
  volume_integral->dg_volume_integral_energy_2 = 0.0;
  volume_integral->dg_volume_integral_energy_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr475) + (expr13 * expr1 * 1.0 * 1.0 *
    expr476) + (expr1 * expr1 * 1.0 * 1.0 * expr477) + (expr1 * expr13 * 1.0 * 1.0 * expr478) + (expr13 * expr13 * 1.0 *
    1.0 * expr479) + (expr1 * expr13 * 1.0 * 1.0 * expr480) + (expr1 * expr1 * 1.0 * 1.0 * expr481) + (expr13 * expr1 *
    1.0 * 1.0 * expr482) + (expr1 * expr1 * 1.0 * 1.0 * expr483));
  volume_integral->dg_volume_integral_energy_4 = ((expr1 * expr1 * expr4 * 1.0 * expr475) + (expr13 * expr1 * 0.0 * 1.0
    * expr476) + (expr1 * expr1 * expr3 * 1.0 * expr477) + (expr1 * expr13 * expr4 * 1.0 * expr478) + (expr13 * expr13 *
    0.0 * 1.0 * expr479) + (expr1 * expr13 * expr3 * 1.0 * expr480) + (expr1 * expr1 * expr4 * 1.0 * expr481) + (expr13
    * expr1 * 0.0 * 1.0 * expr482) + (expr1 * expr1 * expr3 * 1.0 * expr483));
  volume_integral->dg_volume_integral_energy_5 = ((expr1 * expr1 * 0.4 * 1.0 * expr475) + (expr13 * expr1 * -0.5 * 1.0 *
    expr476) + (expr1 * expr1 * 0.4 * 1.0 * expr477) + (expr1 * expr13 * 0.4 * 1.0 * expr478) + (expr13 * expr13 * -0.5
    * 1.0 * expr479) + (expr1 * expr13 * 0.4 * 1.0 * expr480) + (expr1 * expr1 * 0.4 * 1.0 * expr481) + (expr13 * expr1
    * -0.5 * 1.0 * expr482) + (expr1 * expr1 * 0.4 * 1.0 * expr483));
  volume_integral->dg_volume_integral_energy_6 = ((expr1 * expr1 * 1.0 * expr413 * expr475) + (expr13 * expr1 * 1.0 *
    expr413 * expr476) + (expr1 * expr1 * 1.0 * expr413 * expr477) + (expr1 * expr13 * 1.0 * 0.0 * expr478) + (expr13 *
    expr13 * 1.0 * 0.0 * expr479) + (expr1 * expr13 * 1.0 * 0.0 * expr480) + (expr1 * expr1 * 1.0 * expr414 * expr481) +
    (expr13 * expr1 * 1.0 * expr414 * expr482) + (expr1 * expr1 * 1.0 * expr414 * expr483));
  volume_integral->dg_volume_integral_energy_7 = ((expr1 * expr1 * expr4 * expr413 * expr475) + (expr13 * expr1 * 0.0 *
    expr413 * expr476) + (expr1 * expr1 * expr3 * expr413 * expr477) + (expr1 * expr13 * expr4 * 0.0 * expr478) +
    (expr13 * expr13 * 0.0 * 0.0 * expr479) + (expr1 * expr13 * expr3 * 0.0 * expr480) + (expr1 * expr1 * expr4 *
    expr414 * expr481) + (expr13 * expr1 * 0.0 * expr414 * expr482) + (expr1 * expr1 * expr3 * expr414 * expr483));
  volume_integral->dg_volume_integral_energy_8 = ((expr1 * expr1 * 0.4 * expr413 * expr475) + (expr13 * expr1 * -0.5 *
    expr413 * expr476) + (expr1 * expr1 * 0.4 * expr413 * expr477) + (expr1 * expr13 * 0.4 * 0.0 * expr478) + (expr13 *
    expr13 * -0.5 * 0.0 * expr479) + (expr1 * expr13 * 0.4 * 0.0 * expr480) + (expr1 * expr1 * 0.4 * expr414 * expr481)
    + (expr13 * expr1 * -0.5 * expr414 * expr482) + (expr1 * expr1 * 0.4 * expr414 * expr483));
}

static inline ideal_mhd_2d_p2_modal_dg_ideal_mhd_volume_integrals_2D
create_volume_integrals()
{
  ideal_mhd_2d_p2_modal_dg_ideal_mhd_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = ideal_mhd_2d_p2_modal_dg_ideal_mhd_x_volume_integral;
  volume_integrals.y_volume_integral = ideal_mhd_2d_p2_modal_dg_ideal_mhd_y_volume_integral;

  return volume_integrals;
}

static inline void
ideal_mhd_2d_p2_modal_dg_ideal_mhd_evaluate_reference(const double xi, const double eta, const ideal_mhd_2d_p2_modal_dg_ideal_mhd_state *dg_state,
    ideal_mhd_2d_state *U_eval)
{
  ideal_mhd_2d_p2_modal_dg_ideal_mhd_basis x_basis;
  ideal_mhd_2d_p2_modal_dg_ideal_mhd_x_basis(xi, &x_basis);
  ideal_mhd_2d_p2_modal_dg_ideal_mhd_basis y_basis;
  ideal_mhd_2d_p2_modal_dg_ideal_mhd_y_basis(eta, &y_basis);

  U_eval->rho = 
    (dg_state->dg_state_rho_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_rho_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_rho_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_rho_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_rho_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_rho_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_rho_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_rho_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_rho_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->momx = 
    (dg_state->dg_state_momx_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momx_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_momx_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_momx_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momx_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_momx_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_momx_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momx_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_momx_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->momy = 
    (dg_state->dg_state_momy_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momy_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_momy_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_momy_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momy_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_momy_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_momy_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momy_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_momy_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->momz = 
    (dg_state->dg_state_momz_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momz_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_momz_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_momz_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momz_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_momz_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_momz_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momz_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_momz_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->Bx = 
    (dg_state->dg_state_Bx_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Bx_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Bx_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->By = 
    (dg_state->dg_state_By_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_By_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_By_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_By_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_By_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_By_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->Bz = 
    (dg_state->dg_state_Bz_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Bz_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_Bz_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);

  U_eval->energy = 
    (dg_state->dg_state_energy_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_energy_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_energy_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_energy_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_energy_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_energy_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_energy_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_energy_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_energy_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);
}

static inline void
ideal_mhd_2d_p2_modal_dg_ideal_mhd_evaluate(const ideal_mhd_2d_coordinates *C_L, const ideal_mhd_2d_coordinates *C,
  const ideal_mhd_2d_coordinates *C_R, const ideal_mhd_2d_p2_modal_dg_ideal_mhd_state *dg_state,
  ideal_mhd_2d_state *U_eval)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;

  double xi = ((2.0 * x) - x_L - x_R) / (x_R - x_L);
  double eta = ((2.0 * y) - y_L - y_R) / (y_R - y_L);

  ideal_mhd_2d_p2_modal_dg_ideal_mhd_evaluate_reference(xi, eta, dg_state, U_eval);
}

typedef struct {
  double stage_rho;
  double stage_momx;
  double stage_momy;
  double stage_momz;
  double stage_Bx;
  double stage_By;
  double stage_Bz;
  double stage_energy;
} ideal_mhd_2d_ssp_rk3_stage;

typedef struct {
  ideal_mhd_2d_ssp_rk3_stage stage1;
  ideal_mhd_2d_ssp_rk3_stage stage2;
  ideal_mhd_2d_ssp_rk3_stage stage3;
} ideal_mhd_2d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const ideal_mhd_2d_coordinates *C0, const ideal_mhd_2d_coordinates *C1,
    const ideal_mhd_2d_coordinates *C2, const ideal_mhd_2d_state *U0, const ideal_mhd_2d_state *U1,
    const ideal_mhd_2d_state *U2, const ideal_mhd_2d_state *U0_RHS, const ideal_mhd_2d_state *U1_RHS,
    const ideal_mhd_2d_state *U2_RHS, const ideal_mhd_2d_parameters *P, const double dt,
    ideal_mhd_2d_ssp_rk3_stage_family *stage_family);
  void (*y_stage_family)(const ideal_mhd_2d_coordinates *C0, const ideal_mhd_2d_coordinates *C1,
    const ideal_mhd_2d_coordinates *C2, const ideal_mhd_2d_state *U0, const ideal_mhd_2d_state *U1,
    const ideal_mhd_2d_state *U2, const ideal_mhd_2d_state *U0_RHS, const ideal_mhd_2d_state *U1_RHS,
    const ideal_mhd_2d_state *U2_RHS, const ideal_mhd_2d_parameters *P, const double dt,
    ideal_mhd_2d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const ideal_mhd_2d_coordinates *C0, const ideal_mhd_2d_coordinates *C1,
    const ideal_mhd_2d_coordinates *C2, const ideal_mhd_2d_state *U0, const ideal_mhd_2d_state *U1,
    const ideal_mhd_2d_state *U2, const ideal_mhd_2d_state *U0_RHS, const ideal_mhd_2d_state *U1_RHS,
    const ideal_mhd_2d_state *U2_RHS, const ideal_mhd_2d_parameters *P, const double dt,
    ideal_mhd_2d_ssp_rk3_stage_family *stage_family);
} ideal_mhd_2d_ssp_rk3_stages_2D;

static inline void
ideal_mhd_2d_ssp_rk3_x_stage_family(const ideal_mhd_2d_coordinates *C0, const ideal_mhd_2d_coordinates *C1,
  const ideal_mhd_2d_coordinates *C2, const ideal_mhd_2d_state *U0, const ideal_mhd_2d_state *U1,
  const ideal_mhd_2d_state *U2, const ideal_mhd_2d_state *U0_RHS, const ideal_mhd_2d_state *U1_RHS,
  const ideal_mhd_2d_state *U2_RHS, const ideal_mhd_2d_parameters *P, const double dt,
  ideal_mhd_2d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double rho0 = U0->rho;
  double rho1 = U1->rho;
  double rho2 = U2->rho;
  double momx0 = U0->momx;
  double momx1 = U1->momx;
  double momx2 = U2->momx;
  double momy0 = U0->momy;
  double momy1 = U1->momy;
  double momy2 = U2->momy;
  double momz0 = U0->momz;
  double momz1 = U1->momz;
  double momz2 = U2->momz;
  double Bx0 = U0->Bx;
  double Bx1 = U1->Bx;
  double Bx2 = U2->Bx;
  double By0 = U0->By;
  double By1 = U1->By;
  double By2 = U2->By;
  double Bz0 = U0->Bz;
  double Bz1 = U1->Bz;
  double Bz2 = U2->Bz;
  double energy0 = U0->energy;
  double energy1 = U1->energy;
  double energy2 = U2->energy;
  double rho0_rhs = U0_RHS->rho;
  double rho1_rhs = U1_RHS->rho;
  double rho2_rhs = U2_RHS->rho;
  double momx0_rhs = U0_RHS->momx;
  double momx1_rhs = U1_RHS->momx;
  double momx2_rhs = U2_RHS->momx;
  double momy0_rhs = U0_RHS->momy;
  double momy1_rhs = U1_RHS->momy;
  double momy2_rhs = U2_RHS->momy;
  double momz0_rhs = U0_RHS->momz;
  double momz1_rhs = U1_RHS->momz;
  double momz2_rhs = U2_RHS->momz;
  double Bx0_rhs = U0_RHS->Bx;
  double Bx1_rhs = U1_RHS->Bx;
  double Bx2_rhs = U2_RHS->Bx;
  double By0_rhs = U0_RHS->By;
  double By1_rhs = U1_RHS->By;
  double By2_rhs = U2_RHS->By;
  double Bz0_rhs = U0_RHS->Bz;
  double Bz1_rhs = U1_RHS->Bz;
  double Bz2_rhs = U2_RHS->Bz;
  double energy0_rhs = U0_RHS->energy;
  double energy1_rhs = U1_RHS->energy;
  double energy2_rhs = U2_RHS->energy;
  double gas_gamma = P->gas_gamma;

  stage_family->stage1.stage_rho = (rho0 + (dt * rho0_rhs));
  stage_family->stage1.stage_momx = (momx0 + (dt * momx0_rhs));
  stage_family->stage1.stage_momy = (momy0 + (dt * momy0_rhs));
  stage_family->stage1.stage_momz = (momz0 + (dt * momz0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_energy = (energy0 + (dt * energy0_rhs));

  stage_family->stage2.stage_rho = ((0.75 * rho0) + (0.25 * (rho1 + (dt * rho1_rhs))));
  stage_family->stage2.stage_momx = ((0.75 * momx0) + (0.25 * (momx1 + (dt * momx1_rhs))));
  stage_family->stage2.stage_momy = ((0.75 * momy0) + (0.25 * (momy1 + (dt * momy1_rhs))));
  stage_family->stage2.stage_momz = ((0.75 * momz0) + (0.25 * (momz1 + (dt * momz1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));
  stage_family->stage2.stage_energy = ((0.75 * energy0) + (0.25 * (energy1 + (dt * energy1_rhs))));

  stage_family->stage3.stage_rho = (((1.0 / 3.0) * rho0) + ((2.0 / 3.0) * (rho2 + (dt * rho2_rhs))));
  stage_family->stage3.stage_momx = (((1.0 / 3.0) * momx0) + ((2.0 / 3.0) * (momx2 + (dt * momx2_rhs))));
  stage_family->stage3.stage_momy = (((1.0 / 3.0) * momy0) + ((2.0 / 3.0) * (momy2 + (dt * momy2_rhs))));
  stage_family->stage3.stage_momz = (((1.0 / 3.0) * momz0) + ((2.0 / 3.0) * (momz2 + (dt * momz2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
  stage_family->stage3.stage_energy = (((1.0 / 3.0) * energy0) + ((2.0 / 3.0) * (energy2 + (dt * energy2_rhs))));
}

static inline void
ideal_mhd_2d_ssp_rk3_y_stage_family(const ideal_mhd_2d_coordinates *C0, const ideal_mhd_2d_coordinates *C1,
  const ideal_mhd_2d_coordinates *C2, const ideal_mhd_2d_state *U0, const ideal_mhd_2d_state *U1,
  const ideal_mhd_2d_state *U2, const ideal_mhd_2d_state *U0_RHS, const ideal_mhd_2d_state *U1_RHS,
  const ideal_mhd_2d_state *U2_RHS, const ideal_mhd_2d_parameters *P, const double dt,
  ideal_mhd_2d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double rho0 = U0->rho;
  double rho1 = U1->rho;
  double rho2 = U2->rho;
  double momx0 = U0->momx;
  double momx1 = U1->momx;
  double momx2 = U2->momx;
  double momy0 = U0->momy;
  double momy1 = U1->momy;
  double momy2 = U2->momy;
  double momz0 = U0->momz;
  double momz1 = U1->momz;
  double momz2 = U2->momz;
  double Bx0 = U0->Bx;
  double Bx1 = U1->Bx;
  double Bx2 = U2->Bx;
  double By0 = U0->By;
  double By1 = U1->By;
  double By2 = U2->By;
  double Bz0 = U0->Bz;
  double Bz1 = U1->Bz;
  double Bz2 = U2->Bz;
  double energy0 = U0->energy;
  double energy1 = U1->energy;
  double energy2 = U2->energy;
  double rho0_rhs = U0_RHS->rho;
  double rho1_rhs = U1_RHS->rho;
  double rho2_rhs = U2_RHS->rho;
  double momx0_rhs = U0_RHS->momx;
  double momx1_rhs = U1_RHS->momx;
  double momx2_rhs = U2_RHS->momx;
  double momy0_rhs = U0_RHS->momy;
  double momy1_rhs = U1_RHS->momy;
  double momy2_rhs = U2_RHS->momy;
  double momz0_rhs = U0_RHS->momz;
  double momz1_rhs = U1_RHS->momz;
  double momz2_rhs = U2_RHS->momz;
  double Bx0_rhs = U0_RHS->Bx;
  double Bx1_rhs = U1_RHS->Bx;
  double Bx2_rhs = U2_RHS->Bx;
  double By0_rhs = U0_RHS->By;
  double By1_rhs = U1_RHS->By;
  double By2_rhs = U2_RHS->By;
  double Bz0_rhs = U0_RHS->Bz;
  double Bz1_rhs = U1_RHS->Bz;
  double Bz2_rhs = U2_RHS->Bz;
  double energy0_rhs = U0_RHS->energy;
  double energy1_rhs = U1_RHS->energy;
  double energy2_rhs = U2_RHS->energy;
  double gas_gamma = P->gas_gamma;

  stage_family->stage1.stage_rho = (rho0 + (dt * rho0_rhs));
  stage_family->stage1.stage_momx = (momx0 + (dt * momx0_rhs));
  stage_family->stage1.stage_momy = (momy0 + (dt * momy0_rhs));
  stage_family->stage1.stage_momz = (momz0 + (dt * momz0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_energy = (energy0 + (dt * energy0_rhs));

  stage_family->stage2.stage_rho = ((0.75 * rho0) + (0.25 * (rho1 + (dt * rho1_rhs))));
  stage_family->stage2.stage_momx = ((0.75 * momx0) + (0.25 * (momx1 + (dt * momx1_rhs))));
  stage_family->stage2.stage_momy = ((0.75 * momy0) + (0.25 * (momy1 + (dt * momy1_rhs))));
  stage_family->stage2.stage_momz = ((0.75 * momz0) + (0.25 * (momz1 + (dt * momz1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));
  stage_family->stage2.stage_energy = ((0.75 * energy0) + (0.25 * (energy1 + (dt * energy1_rhs))));

  stage_family->stage3.stage_rho = (((1.0 / 3.0) * rho0) + ((2.0 / 3.0) * (rho2 + (dt * rho2_rhs))));
  stage_family->stage3.stage_momx = (((1.0 / 3.0) * momx0) + ((2.0 / 3.0) * (momx2 + (dt * momx2_rhs))));
  stage_family->stage3.stage_momy = (((1.0 / 3.0) * momy0) + ((2.0 / 3.0) * (momy2 + (dt * momy2_rhs))));
  stage_family->stage3.stage_momz = (((1.0 / 3.0) * momz0) + ((2.0 / 3.0) * (momz2 + (dt * momz2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
  stage_family->stage3.stage_energy = (((1.0 / 3.0) * energy0) + ((2.0 / 3.0) * (energy2 + (dt * energy2_rhs))));
}

static inline void
ideal_mhd_2d_ssp_rk3_source_stage_family(const ideal_mhd_2d_coordinates *C0, const ideal_mhd_2d_coordinates *C1,
  const ideal_mhd_2d_coordinates *C2, const ideal_mhd_2d_state *U0, const ideal_mhd_2d_state *U1,
  const ideal_mhd_2d_state *U2, const ideal_mhd_2d_state *U0_RHS, const ideal_mhd_2d_state *U1_RHS,
  const ideal_mhd_2d_state *U2_RHS, const ideal_mhd_2d_parameters *P, const double dt,
  ideal_mhd_2d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double rho0 = U0->rho;
  double rho1 = U1->rho;
  double rho2 = U2->rho;
  double momx0 = U0->momx;
  double momx1 = U1->momx;
  double momx2 = U2->momx;
  double momy0 = U0->momy;
  double momy1 = U1->momy;
  double momy2 = U2->momy;
  double momz0 = U0->momz;
  double momz1 = U1->momz;
  double momz2 = U2->momz;
  double Bx0 = U0->Bx;
  double Bx1 = U1->Bx;
  double Bx2 = U2->Bx;
  double By0 = U0->By;
  double By1 = U1->By;
  double By2 = U2->By;
  double Bz0 = U0->Bz;
  double Bz1 = U1->Bz;
  double Bz2 = U2->Bz;
  double energy0 = U0->energy;
  double energy1 = U1->energy;
  double energy2 = U2->energy;
  double rho0_rhs = U0_RHS->rho;
  double rho1_rhs = U1_RHS->rho;
  double rho2_rhs = U2_RHS->rho;
  double momx0_rhs = U0_RHS->momx;
  double momx1_rhs = U1_RHS->momx;
  double momx2_rhs = U2_RHS->momx;
  double momy0_rhs = U0_RHS->momy;
  double momy1_rhs = U1_RHS->momy;
  double momy2_rhs = U2_RHS->momy;
  double momz0_rhs = U0_RHS->momz;
  double momz1_rhs = U1_RHS->momz;
  double momz2_rhs = U2_RHS->momz;
  double Bx0_rhs = U0_RHS->Bx;
  double Bx1_rhs = U1_RHS->Bx;
  double Bx2_rhs = U2_RHS->Bx;
  double By0_rhs = U0_RHS->By;
  double By1_rhs = U1_RHS->By;
  double By2_rhs = U2_RHS->By;
  double Bz0_rhs = U0_RHS->Bz;
  double Bz1_rhs = U1_RHS->Bz;
  double Bz2_rhs = U2_RHS->Bz;
  double energy0_rhs = U0_RHS->energy;
  double energy1_rhs = U1_RHS->energy;
  double energy2_rhs = U2_RHS->energy;
  double gas_gamma = P->gas_gamma;

  stage_family->stage1.stage_rho = (rho0 + (dt * rho0_rhs));
  stage_family->stage1.stage_momx = (momx0 + (dt * momx0_rhs));
  stage_family->stage1.stage_momy = (momy0 + (dt * momy0_rhs));
  stage_family->stage1.stage_momz = (momz0 + (dt * momz0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_energy = (energy0 + (dt * energy0_rhs));

  stage_family->stage2.stage_rho = ((0.75 * rho0) + (0.25 * (rho1 + (dt * rho1_rhs))));
  stage_family->stage2.stage_momx = ((0.75 * momx0) + (0.25 * (momx1 + (dt * momx1_rhs))));
  stage_family->stage2.stage_momy = ((0.75 * momy0) + (0.25 * (momy1 + (dt * momy1_rhs))));
  stage_family->stage2.stage_momz = ((0.75 * momz0) + (0.25 * (momz1 + (dt * momz1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));
  stage_family->stage2.stage_energy = ((0.75 * energy0) + (0.25 * (energy1 + (dt * energy1_rhs))));

  stage_family->stage3.stage_rho = (((1.0 / 3.0) * rho0) + ((2.0 / 3.0) * (rho2 + (dt * rho2_rhs))));
  stage_family->stage3.stage_momx = (((1.0 / 3.0) * momx0) + ((2.0 / 3.0) * (momx2 + (dt * momx2_rhs))));
  stage_family->stage3.stage_momy = (((1.0 / 3.0) * momy0) + ((2.0 / 3.0) * (momy2 + (dt * momy2_rhs))));
  stage_family->stage3.stage_momz = (((1.0 / 3.0) * momz0) + ((2.0 / 3.0) * (momz2 + (dt * momz2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
  stage_family->stage3.stage_energy = (((1.0 / 3.0) * energy0) + ((2.0 / 3.0) * (energy2 + (dt * energy2_rhs))));
}

static inline ideal_mhd_2d_ssp_rk3_stages_2D
create_stages()
{
  ideal_mhd_2d_ssp_rk3_stages_2D stages;

  stages.x_stage_family = ideal_mhd_2d_ssp_rk3_x_stage_family;
  stages.y_stage_family = ideal_mhd_2d_ssp_rk3_y_stage_family;
  stages.source_stage_family = ideal_mhd_2d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
ideal_mhd_2d_ssp_rk3_x_stages_consistent(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_state *U,
  const ideal_mhd_2d_state *U_RHS, const ideal_mhd_2d_parameters *P)
{
  ideal_mhd_2d_ssp_rk3_stage_family stage_family;
  ideal_mhd_2d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double rho_stage1 = stage_family.stage1.stage_rho;
  double rho_stage2 = stage_family.stage2.stage_rho;
  double rho_stage3 = stage_family.stage3.stage_rho;
  double momx_stage1 = stage_family.stage1.stage_momx;
  double momx_stage2 = stage_family.stage2.stage_momx;
  double momx_stage3 = stage_family.stage3.stage_momx;
  double momy_stage1 = stage_family.stage1.stage_momy;
  double momy_stage2 = stage_family.stage2.stage_momy;
  double momy_stage3 = stage_family.stage3.stage_momy;
  double momz_stage1 = stage_family.stage1.stage_momz;
  double momz_stage2 = stage_family.stage2.stage_momz;
  double momz_stage3 = stage_family.stage3.stage_momz;
  double Bx_stage1 = stage_family.stage1.stage_Bx;
  double Bx_stage2 = stage_family.stage2.stage_Bx;
  double Bx_stage3 = stage_family.stage3.stage_Bx;
  double By_stage1 = stage_family.stage1.stage_By;
  double By_stage2 = stage_family.stage2.stage_By;
  double By_stage3 = stage_family.stage3.stage_By;
  double Bz_stage1 = stage_family.stage1.stage_Bz;
  double Bz_stage2 = stage_family.stage2.stage_Bz;
  double Bz_stage3 = stage_family.stage3.stage_Bz;
  double energy_stage1 = stage_family.stage1.stage_energy;
  double energy_stage2 = stage_family.stage2.stage_energy;
  double energy_stage3 = stage_family.stage3.stage_energy;

  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;

  return ((fabs(rho_stage1 - rho) < 1.0e-8) && (fabs(rho_stage2 - rho) < 1.0e-8) && (fabs(rho_stage3 - rho) < 1.0e-8) &&
    (fabs(momx_stage1 - momx) < 1.0e-8) && (fabs(momx_stage2 - momx) < 1.0e-8) && (fabs(momx_stage3 - momx) < 1.0e-8) &&
    (fabs(momy_stage1 - momy) < 1.0e-8) && (fabs(momy_stage2 - momy) < 1.0e-8) && (fabs(momy_stage3 - momy) < 1.0e-8) &&
    (fabs(momz_stage1 - momz) < 1.0e-8) && (fabs(momz_stage2 - momz) < 1.0e-8) && (fabs(momz_stage3 - momz) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8) &&
    (fabs(energy_stage1 - energy) < 1.0e-8) && (fabs(energy_stage2 - energy) < 1.0e-8) && (fabs(energy_stage3 - energy) < 1.0e-8));
}

static inline bool
ideal_mhd_2d_ssp_rk3_y_stages_consistent(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_state *U,
  const ideal_mhd_2d_state *U_RHS, const ideal_mhd_2d_parameters *P)
{
  ideal_mhd_2d_ssp_rk3_stage_family stage_family;
  ideal_mhd_2d_ssp_rk3_y_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double rho_stage1 = stage_family.stage1.stage_rho;
  double rho_stage2 = stage_family.stage2.stage_rho;
  double rho_stage3 = stage_family.stage3.stage_rho;
  double momx_stage1 = stage_family.stage1.stage_momx;
  double momx_stage2 = stage_family.stage2.stage_momx;
  double momx_stage3 = stage_family.stage3.stage_momx;
  double momy_stage1 = stage_family.stage1.stage_momy;
  double momy_stage2 = stage_family.stage2.stage_momy;
  double momy_stage3 = stage_family.stage3.stage_momy;
  double momz_stage1 = stage_family.stage1.stage_momz;
  double momz_stage2 = stage_family.stage2.stage_momz;
  double momz_stage3 = stage_family.stage3.stage_momz;
  double Bx_stage1 = stage_family.stage1.stage_Bx;
  double Bx_stage2 = stage_family.stage2.stage_Bx;
  double Bx_stage3 = stage_family.stage3.stage_Bx;
  double By_stage1 = stage_family.stage1.stage_By;
  double By_stage2 = stage_family.stage2.stage_By;
  double By_stage3 = stage_family.stage3.stage_By;
  double Bz_stage1 = stage_family.stage1.stage_Bz;
  double Bz_stage2 = stage_family.stage2.stage_Bz;
  double Bz_stage3 = stage_family.stage3.stage_Bz;
  double energy_stage1 = stage_family.stage1.stage_energy;
  double energy_stage2 = stage_family.stage2.stage_energy;
  double energy_stage3 = stage_family.stage3.stage_energy;

  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;

  return ((fabs(rho_stage1 - rho) < 1.0e-8) && (fabs(rho_stage2 - rho) < 1.0e-8) && (fabs(rho_stage3 - rho) < 1.0e-8) &&
    (fabs(momx_stage1 - momx) < 1.0e-8) && (fabs(momx_stage2 - momx) < 1.0e-8) && (fabs(momx_stage3 - momx) < 1.0e-8) &&
    (fabs(momy_stage1 - momy) < 1.0e-8) && (fabs(momy_stage2 - momy) < 1.0e-8) && (fabs(momy_stage3 - momy) < 1.0e-8) &&
    (fabs(momz_stage1 - momz) < 1.0e-8) && (fabs(momz_stage2 - momz) < 1.0e-8) && (fabs(momz_stage3 - momz) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8) &&
    (fabs(energy_stage1 - energy) < 1.0e-8) && (fabs(energy_stage2 - energy) < 1.0e-8) && (fabs(energy_stage3 - energy) < 1.0e-8));
}

static inline bool
ideal_mhd_2d_ssp_rk3_source_stages_consistent(const ideal_mhd_2d_coordinates *C, const ideal_mhd_2d_state *U,
  const ideal_mhd_2d_state *U_RHS, const ideal_mhd_2d_parameters *P)
{
  ideal_mhd_2d_ssp_rk3_stage_family stage_family;
  ideal_mhd_2d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

  double rho_stage1 = stage_family.stage1.stage_rho;
  double rho_stage2 = stage_family.stage2.stage_rho;
  double rho_stage3 = stage_family.stage3.stage_rho;
  double momx_stage1 = stage_family.stage1.stage_momx;
  double momx_stage2 = stage_family.stage2.stage_momx;
  double momx_stage3 = stage_family.stage3.stage_momx;
  double momy_stage1 = stage_family.stage1.stage_momy;
  double momy_stage2 = stage_family.stage2.stage_momy;
  double momy_stage3 = stage_family.stage3.stage_momy;
  double momz_stage1 = stage_family.stage1.stage_momz;
  double momz_stage2 = stage_family.stage2.stage_momz;
  double momz_stage3 = stage_family.stage3.stage_momz;
  double Bx_stage1 = stage_family.stage1.stage_Bx;
  double Bx_stage2 = stage_family.stage2.stage_Bx;
  double Bx_stage3 = stage_family.stage3.stage_Bx;
  double By_stage1 = stage_family.stage1.stage_By;
  double By_stage2 = stage_family.stage2.stage_By;
  double By_stage3 = stage_family.stage3.stage_By;
  double Bz_stage1 = stage_family.stage1.stage_Bz;
  double Bz_stage2 = stage_family.stage2.stage_Bz;
  double Bz_stage3 = stage_family.stage3.stage_Bz;
  double energy_stage1 = stage_family.stage1.stage_energy;
  double energy_stage2 = stage_family.stage2.stage_energy;
  double energy_stage3 = stage_family.stage3.stage_energy;

  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;

  return ((fabs(rho_stage1 - rho) < 1.0e-8) && (fabs(rho_stage2 - rho) < 1.0e-8) && (fabs(rho_stage3 - rho) < 1.0e-8) &&
    (fabs(momx_stage1 - momx) < 1.0e-8) && (fabs(momx_stage2 - momx) < 1.0e-8) && (fabs(momx_stage3 - momx) < 1.0e-8) &&
    (fabs(momy_stage1 - momy) < 1.0e-8) && (fabs(momy_stage2 - momy) < 1.0e-8) && (fabs(momy_stage3 - momy) < 1.0e-8) &&
    (fabs(momz_stage1 - momz) < 1.0e-8) && (fabs(momz_stage2 - momz) < 1.0e-8) && (fabs(momz_stage3 - momz) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8) &&
    (fabs(energy_stage1 - energy) < 1.0e-8) && (fabs(energy_stage2 - energy) < 1.0e-8) && (fabs(energy_stage3 - energy) < 1.0e-8));
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                    