
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
} hyperbolic_ideal_mhd_2d_coordinates;

typedef struct {
  double rho;
  double momx;
  double momy;
  double momz;
  double Bx;
  double By;
  double Bz;
  double energy;
  double psi;
} hyperbolic_ideal_mhd_2d_state;

static inline bool
hyperbolic_ideal_mhd_2d_state_valid(const hyperbolic_ideal_mhd_2d_state *U)
{
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;
  
  return (rho > 0.0 && energy > 0.0);
}

typedef struct {
  double gas_gamma;
  double ch;
  double cp;
} hyperbolic_ideal_mhd_2d_parameters;

static inline bool
hyperbolic_ideal_mhd_2d_parameters_valid(const hyperbolic_ideal_mhd_2d_parameters *P)
{
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

  return (gas_gamma > 1.0 && ch >= 0.0 && ch <= 1.0 && cp > 0.0);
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
  double flux_psi;
} hyperbolic_ideal_mhd_2d_flux;

typedef struct {
  void (*x_flux)(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_flux *flux);
  void (*y_flux)(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_flux *flux);
} hyperbolic_ideal_mhd_2d_fluxes_2D;

static inline void
hyperbolic_ideal_mhd_2d_x_flux(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
  const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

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
  double expr14 = (ch * ch);

  flux->flux_rho = momx;
  flux->flux_momx = ((expr1 + expr6) - expr3);
  flux->flux_momy = (((momx * momy) / rho) - (Bx * By));
  flux->flux_momz = (((momx * momz) / rho) - (Bx * Bz));
  flux->flux_Bx = psi;
  flux->flux_By = (expr8 - expr10);
  flux->flux_Bz = ((Bz * expr7) - (Bx * expr11));
  flux->flux_energy = ((expr12 * expr7) - (Bx * expr13));
  flux->flux_psi = (expr14 * Bx);
}

static inline void
hyperbolic_ideal_mhd_2d_y_flux(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
  const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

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
  double expr14 = (ch * ch);

  flux->flux_rho = momy;
  flux->flux_momx = (((momy * momx) / rho) - (By * Bx));
  flux->flux_momy = ((expr2 + expr6) - expr4);
  flux->flux_momz = (((momy * momz) / rho) - (By * Bz));
  flux->flux_Bx = (expr10 - expr8);
  flux->flux_By = psi;
  flux->flux_Bz = ((Bz * expr9) - (By * expr11));
  flux->flux_energy = ((expr12 * expr9) - (By * expr13));
  flux->flux_psi = (expr14 * By);
}

static inline hyperbolic_ideal_mhd_2d_fluxes_2D
create_fluxes()
{
  hyperbolic_ideal_mhd_2d_fluxes_2D fluxes;

  fluxes.x_flux = hyperbolic_ideal_mhd_2d_x_flux;
  fluxes.y_flux = hyperbolic_ideal_mhd_2d_y_flux;
  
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
  double mu9;
} hyperbolic_ideal_mhd_2d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_wavespeed *wavespeed);
  void (*y_wavespeed)(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_wavespeed *wavespeed);
} hyperbolic_ideal_mhd_2d_wavespeed_estimate_2D;

static inline void
hyperbolic_ideal_mhd_2d_x_wavespeed(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
  const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

  double expr1 = -(ch);
  double expr2 = (momx / rho);
  double expr3 = (Bx * Bx);
  double expr4 = (By * By);
  double expr5 = (expr3 + expr4 + (Bz * Bz));
  double expr6 = (sqrt(expr5) / sqrt(rho));
  double expr7 = (expr6 * expr6);
  double expr8 = sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * expr5))))) / rho));
  double expr9 = (expr8 * expr8);
  double expr10 = (expr7 + expr9);
  double expr11 = (expr10 * expr10);
  double expr12 = sqrt((expr3 / rho));
  double expr13 = sqrt((expr11 - (4.0 * expr12 * expr12 * expr8 * expr8)));
  double expr14 = sqrt((0.5 * (expr7 + expr9 + expr13)));
  double expr15 = sqrt((0.5 * (expr10 - expr13)));
  double expr16 = (momy / rho);
  double expr17 = sqrt((expr4 / rho));
  double expr18 = sqrt((expr11 - (4.0 * expr17 * expr17 * expr8 * expr8)));
  double expr19 = sqrt((0.5 * (expr7 + expr9 + expr18)));
  double expr20 = sqrt((0.5 * (expr10 - expr18)));

  wavespeed->mu1 = expr1;
  wavespeed->mu2 = (expr2 - expr14);
  wavespeed->mu3 = (expr2 - expr15);
  wavespeed->mu4 = (expr2 - expr12);
  wavespeed->mu5 = expr2;
  wavespeed->mu6 = (expr2 + expr12);
  wavespeed->mu7 = (expr2 + expr15);
  wavespeed->mu8 = (expr2 + expr14);
  wavespeed->mu9 = ch;
}

static inline void
hyperbolic_ideal_mhd_2d_y_wavespeed(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
  const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

  double expr1 = -(ch);
  double expr2 = (momx / rho);
  double expr3 = (Bx * Bx);
  double expr4 = (By * By);
  double expr5 = (expr3 + expr4 + (Bz * Bz));
  double expr6 = (sqrt(expr5) / sqrt(rho));
  double expr7 = (expr6 * expr6);
  double expr8 = sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * expr5))))) / rho));
  double expr9 = (expr8 * expr8);
  double expr10 = (expr7 + expr9);
  double expr11 = (expr10 * expr10);
  double expr12 = sqrt((expr3 / rho));
  double expr13 = sqrt((expr11 - (4.0 * expr12 * expr12 * expr8 * expr8)));
  double expr14 = sqrt((0.5 * (expr7 + expr9 + expr13)));
  double expr15 = sqrt((0.5 * (expr10 - expr13)));
  double expr16 = (momy / rho);
  double expr17 = sqrt((expr4 / rho));
  double expr18 = sqrt((expr11 - (4.0 * expr17 * expr17 * expr8 * expr8)));
  double expr19 = sqrt((0.5 * (expr7 + expr9 + expr18)));
  double expr20 = sqrt((0.5 * (expr10 - expr18)));

  wavespeed->mu1 = expr1;
  wavespeed->mu2 = (expr16 - expr19);
  wavespeed->mu3 = (expr16 - expr20);
  wavespeed->mu4 = (expr16 - expr17);
  wavespeed->mu5 = expr16;
  wavespeed->mu6 = (expr16 + expr17);
  wavespeed->mu7 = (expr16 + expr20);
  wavespeed->mu8 = (expr16 + expr19);
  wavespeed->mu9 = ch;
}

static inline hyperbolic_ideal_mhd_2d_wavespeed_estimate_2D
create_wavespeeds()
{
  hyperbolic_ideal_mhd_2d_wavespeed_estimate_2D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = hyperbolic_ideal_mhd_2d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = hyperbolic_ideal_mhd_2d_y_wavespeed;
  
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
  double psi_x;
  double rho_y;
  double momx_y;
  double momy_y;
  double momz_y;
  double Bx_y;
  double By_y;
  double Bz_y;
  double energy_y;
  double psi_y;
} hyperbolic_ideal_mhd_2d_gradient;

typedef struct {
  double diffusive_flux_rho;
  double diffusive_flux_momx;
  double diffusive_flux_momy;
  double diffusive_flux_momz;
  double diffusive_flux_Bx;
  double diffusive_flux_By;
  double diffusive_flux_Bz;
  double diffusive_flux_energy;
  double diffusive_flux_psi;
} hyperbolic_ideal_mhd_2d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_gradient *DU, hyperbolic_ideal_mhd_2d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_gradient *DU, hyperbolic_ideal_mhd_2d_diffusive_flux *flux);
} hyperbolic_ideal_mhd_2d_diffusive_fluxes_2D;

static inline void
hyperbolic_ideal_mhd_2d_x_diffusive_flux(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
  const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_gradient *DU, hyperbolic_ideal_mhd_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;
  double rho_x = DU->rho_x;
  double momx_x = DU->momx_x;
  double momy_x = DU->momy_x;
  double momz_x = DU->momz_x;
  double Bx_x = DU->Bx_x;
  double By_x = DU->By_x;
  double Bz_x = DU->Bz_x;
  double energy_x = DU->energy_x;
  double psi_x = DU->psi_x;
  double rho_y = DU->rho_y;
  double momx_y = DU->momx_y;
  double momy_y = DU->momy_y;
  double momz_y = DU->momz_y;
  double Bx_y = DU->Bx_y;
  double By_y = DU->By_y;
  double Bz_y = DU->Bz_y;
  double energy_y = DU->energy_y;
  double psi_y = DU->psi_y;



  diffusive_flux->diffusive_flux_rho = 0.0;
  diffusive_flux->diffusive_flux_momx = 0.0;
  diffusive_flux->diffusive_flux_momy = 0.0;
  diffusive_flux->diffusive_flux_momz = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
  diffusive_flux->diffusive_flux_energy = 0.0;
  diffusive_flux->diffusive_flux_psi = 0.0;
}

static inline void
hyperbolic_ideal_mhd_2d_y_diffusive_flux(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
  const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_gradient *DU, hyperbolic_ideal_mhd_2d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;
  double rho_x = DU->rho_x;
  double momx_x = DU->momx_x;
  double momy_x = DU->momy_x;
  double momz_x = DU->momz_x;
  double Bx_x = DU->Bx_x;
  double By_x = DU->By_x;
  double Bz_x = DU->Bz_x;
  double energy_x = DU->energy_x;
  double psi_x = DU->psi_x;
  double rho_y = DU->rho_y;
  double momx_y = DU->momx_y;
  double momy_y = DU->momy_y;
  double momz_y = DU->momz_y;
  double Bx_y = DU->Bx_y;
  double By_y = DU->By_y;
  double Bz_y = DU->Bz_y;
  double energy_y = DU->energy_y;
  double psi_y = DU->psi_y;



  diffusive_flux->diffusive_flux_rho = 0.0;
  diffusive_flux->diffusive_flux_momx = 0.0;
  diffusive_flux->diffusive_flux_momy = 0.0;
  diffusive_flux->diffusive_flux_momz = 0.0;
  diffusive_flux->diffusive_flux_Bx = 0.0;
  diffusive_flux->diffusive_flux_By = 0.0;
  diffusive_flux->diffusive_flux_Bz = 0.0;
  diffusive_flux->diffusive_flux_energy = 0.0;
  diffusive_flux->diffusive_flux_psi = 0.0;
}

static inline hyperbolic_ideal_mhd_2d_diffusive_fluxes_2D
create_diffusive_fluxes()
{
  hyperbolic_ideal_mhd_2d_diffusive_fluxes_2D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = hyperbolic_ideal_mhd_2d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = hyperbolic_ideal_mhd_2d_y_diffusive_flux;
  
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
  double source_psi;
} hyperbolic_ideal_mhd_2d_source;

static inline void
hyperbolic_ideal_mhd_2d_source_term(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
  const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_source *source)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;


  source->source_rho = 0.0;
  source->source_momx = 0.0;
  source->source_momy = 0.0;
  source->source_momz = 0.0;
  source->source_Bx = 0.0;
  source->source_By = 0.0;
  source->source_Bz = 0.0;
  source->source_energy = 0.0;
  source->source_psi = -((((ch * ch) / (cp * cp)) * psi));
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
  double mu9;
} hyperbolic_ideal_mhd_2d_source_speed;

static inline void
hyperbolic_ideal_mhd_2d_source_speed_estimate(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
  const hyperbolic_ideal_mhd_2d_state *U, hyperbolic_ideal_mhd_2d_source_speed *source_speed)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;


  source_speed->mu1 = 0.0;
  source_speed->mu2 = 0.0;
  source_speed->mu3 = 0.0;
  source_speed->mu4 = 0.0;
  source_speed->mu5 = 0.0;
  source_speed->mu6 = 0.0;
  source_speed->mu7 = 0.0;
  source_speed->mu8 = 0.0;
  source_speed->mu9 = -(((ch * ch) / (cp * cp)));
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
  double wave_psi;
} hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave;

typedef struct {
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave wave1;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave wave2;
} hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family;

typedef struct {
  void (*x_wave_family)(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
    const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
    const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family *wave_family);
  void (*y_wave_family)(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
    const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
    const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family *wave_family);
} hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_waves_2D;

static inline void
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_wave_family(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family *wave_family)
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
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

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
  double expr54 = (psi_R - psi_L);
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
  double expr77 = (0.5 * expr54);
  double expr78 = (ch * ch);
  double expr79 = (((0.5 * (expr38 * expr54)) - ((expr78 * Bx_R) - (expr78 * Bx_L))) / expr40);
  double expr80 = sqrt((expr5 / rho_L));
  double expr81 = sqrt((0.5 * (expr8 + expr15 + sqrt((expr17 - (4.0 * expr80 * expr80 * expr14 * expr14))))));
  double expr82 = sqrt((expr22 / rho_R));
  double expr83 = sqrt((0.5 * (expr25 + expr31 + sqrt((expr33 - (4.0 * expr82 * expr82 * expr30 * expr30))))));
  double expr84 = fmin((expr62 - expr81), (expr59 - expr83));
  double expr85 = fmax((expr62 + expr81), (expr59 + expr83));
  double expr86 = (expr84 + expr85);
  double expr87 = (expr85 - expr84);
  double expr88 = (((0.5 * (expr86 * expr1)) - expr46) / expr87);
  double expr89 = (((0.5 * (expr86 * expr39)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L * momx_L) /
    rho_L) - (By_L * Bx_L)))) / expr87);
  double expr90 = (((0.5 * (expr86 * expr46)) - (((expr27 + expr43) - expr22) - ((expr11 + expr44) - expr5))) / expr87);
  double expr91 = (((0.5 * (expr86 * expr49)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L * momz_L) /
    rho_L) - (By_L * Bz_L)))) / expr87);
  double expr92 = (((0.5 * (expr86 * expr52)) - ((expr60 - expr58) - (expr63 - expr61))) / expr87);
  double expr93 = (((0.5 * (expr86 * expr56)) - expr54) / expr87);
  double expr94 = (((0.5 * (expr86 * expr65)) - (((Bz_R * expr59) - (By_R * expr67)) - ((Bz_L * expr62) - (By_L *
    expr68)))) / expr87);
  double expr95 = (((0.5 * (expr86 * expr70)) - (((expr72 * expr59) - (By_R * expr73)) - ((expr74 * expr62) - (By_L *
    expr75)))) / expr87);
  double expr96 = (((0.5 * (expr86 * expr54)) - ((expr78 * By_R) - (expr78 * By_L))) / expr87);

  wave_family->wave1.wave_rho = (expr2 + expr41);
  wave_family->wave1.wave_momx = (expr42 + expr45);
  wave_family->wave1.wave_momy = (expr47 + expr48);
  wave_family->wave1.wave_momz = (expr50 + expr51);
  wave_family->wave1.wave_Bx = (expr53 + expr55);
  wave_family->wave1.wave_By = (expr57 + expr64);
  wave_family->wave1.wave_Bz = (expr66 + expr69);
  wave_family->wave1.wave_energy = (expr71 + expr76);
  wave_family->wave1.wave_psi = (expr77 + expr79);

  wave_family->wave2.wave_rho = (expr2 - expr41);
  wave_family->wave2.wave_momx = (expr42 - expr45);
  wave_family->wave2.wave_momy = (expr47 - expr48);
  wave_family->wave2.wave_momz = (expr50 - expr51);
  wave_family->wave2.wave_Bx = (expr53 - expr55);
  wave_family->wave2.wave_By = (expr57 - expr64);
  wave_family->wave2.wave_Bz = (expr66 - expr69);
  wave_family->wave2.wave_energy = (expr71 - expr76);
  wave_family->wave2.wave_psi = (expr77 - expr79);
}

static inline void
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_wave_family(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family *wave_family)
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
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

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
  double expr54 = (psi_R - psi_L);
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
  double expr77 = (0.5 * expr54);
  double expr78 = (ch * ch);
  double expr79 = (((0.5 * (expr38 * expr54)) - ((expr78 * Bx_R) - (expr78 * Bx_L))) / expr40);
  double expr80 = sqrt((expr5 / rho_L));
  double expr81 = sqrt((0.5 * (expr8 + expr15 + sqrt((expr17 - (4.0 * expr80 * expr80 * expr14 * expr14))))));
  double expr82 = sqrt((expr22 / rho_R));
  double expr83 = sqrt((0.5 * (expr25 + expr31 + sqrt((expr33 - (4.0 * expr82 * expr82 * expr30 * expr30))))));
  double expr84 = fmin((expr62 - expr81), (expr59 - expr83));
  double expr85 = fmax((expr62 + expr81), (expr59 + expr83));
  double expr86 = (expr84 + expr85);
  double expr87 = (expr85 - expr84);
  double expr88 = (((0.5 * (expr86 * expr1)) - expr46) / expr87);
  double expr89 = (((0.5 * (expr86 * expr39)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L * momx_L) /
    rho_L) - (By_L * Bx_L)))) / expr87);
  double expr90 = (((0.5 * (expr86 * expr46)) - (((expr27 + expr43) - expr22) - ((expr11 + expr44) - expr5))) / expr87);
  double expr91 = (((0.5 * (expr86 * expr49)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L * momz_L) /
    rho_L) - (By_L * Bz_L)))) / expr87);
  double expr92 = (((0.5 * (expr86 * expr52)) - ((expr60 - expr58) - (expr63 - expr61))) / expr87);
  double expr93 = (((0.5 * (expr86 * expr56)) - expr54) / expr87);
  double expr94 = (((0.5 * (expr86 * expr65)) - (((Bz_R * expr59) - (By_R * expr67)) - ((Bz_L * expr62) - (By_L *
    expr68)))) / expr87);
  double expr95 = (((0.5 * (expr86 * expr70)) - (((expr72 * expr59) - (By_R * expr73)) - ((expr74 * expr62) - (By_L *
    expr75)))) / expr87);
  double expr96 = (((0.5 * (expr86 * expr54)) - ((expr78 * By_R) - (expr78 * By_L))) / expr87);

  wave_family->wave1.wave_rho = (expr2 + expr88);
  wave_family->wave1.wave_momx = (expr42 + expr89);
  wave_family->wave1.wave_momy = (expr47 + expr90);
  wave_family->wave1.wave_momz = (expr50 + expr91);
  wave_family->wave1.wave_Bx = (expr53 + expr92);
  wave_family->wave1.wave_By = (expr57 + expr93);
  wave_family->wave1.wave_Bz = (expr66 + expr94);
  wave_family->wave1.wave_energy = (expr71 + expr95);
  wave_family->wave1.wave_psi = (expr77 + expr96);

  wave_family->wave2.wave_rho = (expr2 - expr88);
  wave_family->wave2.wave_momx = (expr42 - expr89);
  wave_family->wave2.wave_momy = (expr47 - expr90);
  wave_family->wave2.wave_momz = (expr50 - expr91);
  wave_family->wave2.wave_Bx = (expr53 - expr92);
  wave_family->wave2.wave_By = (expr57 - expr93);
  wave_family->wave2.wave_Bz = (expr66 - expr94);
  wave_family->wave2.wave_energy = (expr71 - expr95);
  wave_family->wave2.wave_psi = (expr77 - expr96);
}

static inline hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_waves_2D
create_waves()
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_waves_2D waves;

  waves.x_wave_family = hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_wave_family;
  waves.y_wave_family = hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_wave_family;
  
  return waves;
}

static inline bool
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_waves_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_wave_family(C, C, U, U, P, &wave_family);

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
  double psi_wave1 = wave_family.wave1.wave_psi;
  double psi_wave2 = wave_family.wave2.wave_psi;

  return ((fabs(rho_wave1) < 1.0e-8) && (fabs(rho_wave2) < 1.0e-8) &&
    (fabs(momx_wave1) < 1.0e-8) && (fabs(momx_wave2) < 1.0e-8) &&
    (fabs(momy_wave1) < 1.0e-8) && (fabs(momy_wave2) < 1.0e-8) &&
    (fabs(momz_wave1) < 1.0e-8) && (fabs(momz_wave2) < 1.0e-8) &&
    (fabs(Bx_wave1) < 1.0e-8) && (fabs(Bx_wave2) < 1.0e-8) &&
    (fabs(By_wave1) < 1.0e-8) && (fabs(By_wave2) < 1.0e-8) &&
    (fabs(Bz_wave1) < 1.0e-8) && (fabs(Bz_wave2) < 1.0e-8) &&
    (fabs(energy_wave1) < 1.0e-8) && (fabs(energy_wave2) < 1.0e-8) &&
    (fabs(psi_wave1) < 1.0e-8) && (fabs(psi_wave2) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_waves_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_wave_family(C, C, U, U, P, &wave_family);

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
  double psi_wave1 = wave_family.wave1.wave_psi;
  double psi_wave2 = wave_family.wave2.wave_psi;

  return ((fabs(rho_wave1) < 1.0e-8) && (fabs(rho_wave2) < 1.0e-8) &&
    (fabs(momx_wave1) < 1.0e-8) && (fabs(momx_wave2) < 1.0e-8) &&
    (fabs(momy_wave1) < 1.0e-8) && (fabs(momy_wave2) < 1.0e-8) &&
    (fabs(momz_wave1) < 1.0e-8) && (fabs(momz_wave2) < 1.0e-8) &&
    (fabs(Bx_wave1) < 1.0e-8) && (fabs(Bx_wave2) < 1.0e-8) &&
    (fabs(By_wave1) < 1.0e-8) && (fabs(By_wave2) < 1.0e-8) &&
    (fabs(Bz_wave1) < 1.0e-8) && (fabs(Bz_wave2) < 1.0e-8) &&
    (fabs(energy_wave1) < 1.0e-8) && (fabs(energy_wave2) < 1.0e-8) &&
    (fabs(psi_wave1) < 1.0e-8) && (fabs(psi_wave2) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_waves_valid(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R, const hyperbolic_ideal_mhd_2d_parameters *P)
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
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;

  double rho_jump = rho_R - rho_L;
  double momx_jump = momx_R - momx_L;
  double momy_jump = momy_R - momy_L;
  double momz_jump = momz_R - momz_L;
  double Bx_jump = Bx_R - Bx_L;
  double By_jump = By_R - By_L;
  double Bz_jump = Bz_R - Bz_L;
  double energy_jump = energy_R - energy_L;
  double psi_jump = psi_R - psi_L;

  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double rho_wave_sum = wave_family.wave1.wave_rho + wave_family.wave2.wave_rho;
  double momx_wave_sum = wave_family.wave1.wave_momx + wave_family.wave2.wave_momx;
  double momy_wave_sum = wave_family.wave1.wave_momy + wave_family.wave2.wave_momy;
  double momz_wave_sum = wave_family.wave1.wave_momz + wave_family.wave2.wave_momz;
  double Bx_wave_sum = wave_family.wave1.wave_Bx + wave_family.wave2.wave_Bx;
  double By_wave_sum = wave_family.wave1.wave_By + wave_family.wave2.wave_By;
  double Bz_wave_sum = wave_family.wave1.wave_Bz + wave_family.wave2.wave_Bz;
  double energy_wave_sum = wave_family.wave1.wave_energy + wave_family.wave2.wave_energy;
  double psi_wave_sum = wave_family.wave1.wave_psi + wave_family.wave2.wave_psi;

  return (fabs(rho_jump - rho_wave_sum) < 1.0e-8) && (fabs(momx_jump - momx_wave_sum) < 1.0e-8) && (fabs(momy_jump -
    momy_wave_sum) < 1.0e-8) && (fabs(momz_jump - momz_wave_sum) < 1.0e-8) && (fabs(Bx_jump - Bx_wave_sum) < 1.0e-8) &&
    (fabs(By_jump - By_wave_sum) < 1.0e-8) && (fabs(Bz_jump - Bz_wave_sum) < 1.0e-8) && (fabs(energy_jump -
    energy_wave_sum) < 1.0e-8) && (fabs(psi_jump - psi_wave_sum) < 1.0e-8);
}

static inline bool
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_waves_valid(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R, const hyperbolic_ideal_mhd_2d_parameters *P)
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
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;

  double rho_jump = rho_R - rho_L;
  double momx_jump = momx_R - momx_L;
  double momy_jump = momy_R - momy_L;
  double momz_jump = momz_R - momz_L;
  double Bx_jump = Bx_R - Bx_L;
  double By_jump = By_R - By_L;
  double Bz_jump = Bz_R - Bz_L;
  double energy_jump = energy_R - energy_L;
  double psi_jump = psi_R - psi_L;

  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  double rho_wave_sum = wave_family.wave1.wave_rho + wave_family.wave2.wave_rho;
  double momx_wave_sum = wave_family.wave1.wave_momx + wave_family.wave2.wave_momx;
  double momy_wave_sum = wave_family.wave1.wave_momy + wave_family.wave2.wave_momy;
  double momz_wave_sum = wave_family.wave1.wave_momz + wave_family.wave2.wave_momz;
  double Bx_wave_sum = wave_family.wave1.wave_Bx + wave_family.wave2.wave_Bx;
  double By_wave_sum = wave_family.wave1.wave_By + wave_family.wave2.wave_By;
  double Bz_wave_sum = wave_family.wave1.wave_Bz + wave_family.wave2.wave_Bz;
  double energy_wave_sum = wave_family.wave1.wave_energy + wave_family.wave2.wave_energy;
  double psi_wave_sum = wave_family.wave1.wave_psi + wave_family.wave2.wave_psi;

  return (fabs(rho_jump - rho_wave_sum) < 1.0e-8) && (fabs(momx_jump - momx_wave_sum) < 1.0e-8) && (fabs(momy_jump -
    momy_wave_sum) < 1.0e-8) && (fabs(momz_jump - momz_wave_sum) < 1.0e-8) && (fabs(Bx_jump - Bx_wave_sum) < 1.0e-8) &&
    (fabs(By_jump - By_wave_sum) < 1.0e-8) && (fabs(Bz_jump - Bz_wave_sum) < 1.0e-8) && (fabs(energy_jump -
    energy_wave_sum) < 1.0e-8) && (fabs(psi_jump - psi_wave_sum) < 1.0e-8);
}

typedef struct {
  double speed1;
  double speed2;
} hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_speed_family;

typedef struct {
  void (*x_speed_family)(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
    const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
    const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_speed_family *speed_family);
  void (*y_speed_family)(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
    const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
    const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_speed_family *speed_family);
} hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_speeds_2D;

static inline void
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_speed_family(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_speed_family *speed_family)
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
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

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
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_speed_family(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_speed_family *speed_family)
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
  double psi_L = U_L->psi;
  double psi_R = U_R->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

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

static inline hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_speeds_2D
create_speeds()
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_speeds_2D speeds;

  speeds.x_speed_family = hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_speed_family;
  speeds.y_speed_family = hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_speed_family;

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
  double fluctuation_psi;
} hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation;

typedef struct {
  void (*x_fluctuation)(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
    const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
    const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation *fluctuation);
  void (*y_fluctuation)(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
    const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
    const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation *fluctuation);
} hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuations_2D;

static inline void
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_left_fluctuation(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation *left_fluctuation)
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_speed_family speed_family;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

  left_fluctuation->fluctuation_psi = 
    (wave_family.wave1.wave_psi * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_psi * fmin(speed_family.speed2, 0.0));
}

static inline void
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_left_fluctuation(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation *left_fluctuation)
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_speed_family speed_family;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

  left_fluctuation->fluctuation_psi = 
    (wave_family.wave1.wave_psi * fmin(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_psi * fmin(speed_family.speed2, 0.0));
}

static inline void
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_right_fluctuation(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation *right_fluctuation)
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_speed_family speed_family;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

  right_fluctuation->fluctuation_psi = 
    (wave_family.wave1.wave_psi * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_psi * fmax(speed_family.speed2, 0.0));
}

static inline void
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_right_fluctuation(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation *right_fluctuation)
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_speed_family speed_family;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

  right_fluctuation->fluctuation_psi = 
    (wave_family.wave1.wave_psi * fmax(speed_family.speed1, 0.0)) + 
    (wave_family.wave2.wave_psi * fmax(speed_family.speed2, 0.0));
}

static inline hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuations_2D
create_left_fluctuations()
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuations_2D left_fluctuations;

  left_fluctuations.x_fluctuation = hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_left_fluctuation;
  left_fluctuations.y_fluctuation = hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_left_fluctuation;

  return left_fluctuations;
}

static inline hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuations_2D
create_right_fluctuations()
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuations_2D right_fluctuations;

  right_fluctuations.x_fluctuation = hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_right_fluctuation;
  right_fluctuations.y_fluctuation = hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_right_fluctuation;

  return right_fluctuations;
}

static inline bool
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_left_fluctuations_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double rho_left_fluctuation = left_fluctuation.fluctuation_rho;
  double momx_left_fluctuation = left_fluctuation.fluctuation_momx;
  double momy_left_fluctuation = left_fluctuation.fluctuation_momy;
  double momz_left_fluctuation = left_fluctuation.fluctuation_momz;
  double Bx_left_fluctuation = left_fluctuation.fluctuation_Bx;
  double By_left_fluctuation = left_fluctuation.fluctuation_By;
  double Bz_left_fluctuation = left_fluctuation.fluctuation_Bz;
  double energy_left_fluctuation = left_fluctuation.fluctuation_energy;
  double psi_left_fluctuation = left_fluctuation.fluctuation_psi;

  return ((fabs(rho_left_fluctuation) < 1.0e-8) && (fabs(momx_left_fluctuation) < 1.0e-8) &&
    (fabs(momy_left_fluctuation) < 1.0e-8) && (fabs(momz_left_fluctuation) < 1.0e-8) && (fabs(Bx_left_fluctuation) <
    1.0e-8) && (fabs(By_left_fluctuation) < 1.0e-8) && (fabs(Bz_left_fluctuation) < 1.0e-8) &&
    (fabs(energy_left_fluctuation) < 1.0e-8) && (fabs(psi_left_fluctuation) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_left_fluctuations_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

  double rho_left_fluctuation = left_fluctuation.fluctuation_rho;
  double momx_left_fluctuation = left_fluctuation.fluctuation_momx;
  double momy_left_fluctuation = left_fluctuation.fluctuation_momy;
  double momz_left_fluctuation = left_fluctuation.fluctuation_momz;
  double Bx_left_fluctuation = left_fluctuation.fluctuation_Bx;
  double By_left_fluctuation = left_fluctuation.fluctuation_By;
  double Bz_left_fluctuation = left_fluctuation.fluctuation_Bz;
  double energy_left_fluctuation = left_fluctuation.fluctuation_energy;
  double psi_left_fluctuation = left_fluctuation.fluctuation_psi;

  return ((fabs(rho_left_fluctuation) < 1.0e-8) && (fabs(momx_left_fluctuation) < 1.0e-8) &&
    (fabs(momy_left_fluctuation) < 1.0e-8) && (fabs(momz_left_fluctuation) < 1.0e-8) && (fabs(Bx_left_fluctuation) <
    1.0e-8) && (fabs(By_left_fluctuation) < 1.0e-8) && (fabs(Bz_left_fluctuation) < 1.0e-8) &&
    (fabs(energy_left_fluctuation) < 1.0e-8) && (fabs(psi_left_fluctuation) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_right_fluctuations_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double rho_right_fluctuation = right_fluctuation.fluctuation_rho;
  double momx_right_fluctuation = right_fluctuation.fluctuation_momx;
  double momy_right_fluctuation = right_fluctuation.fluctuation_momy;
  double momz_right_fluctuation = right_fluctuation.fluctuation_momz;
  double Bx_right_fluctuation = right_fluctuation.fluctuation_Bx;
  double By_right_fluctuation = right_fluctuation.fluctuation_By;
  double Bz_right_fluctuation = right_fluctuation.fluctuation_Bz;
  double energy_right_fluctuation = right_fluctuation.fluctuation_energy;
  double psi_right_fluctuation = right_fluctuation.fluctuation_psi;

  return ((fabs(rho_right_fluctuation) < 1.0e-8) && (fabs(momx_right_fluctuation) < 1.0e-8) &&
    (fabs(momy_right_fluctuation) < 1.0e-8) && (fabs(momz_right_fluctuation) < 1.0e-8) && (fabs(Bx_right_fluctuation) <
    1.0e-8) && (fabs(By_right_fluctuation) < 1.0e-8) && (fabs(Bz_right_fluctuation) < 1.0e-8) &&
    (fabs(energy_right_fluctuation) < 1.0e-8) && (fabs(psi_right_fluctuation) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_right_fluctuations_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

  double rho_right_fluctuation = right_fluctuation.fluctuation_rho;
  double momx_right_fluctuation = right_fluctuation.fluctuation_momx;
  double momy_right_fluctuation = right_fluctuation.fluctuation_momy;
  double momz_right_fluctuation = right_fluctuation.fluctuation_momz;
  double Bx_right_fluctuation = right_fluctuation.fluctuation_Bx;
  double By_right_fluctuation = right_fluctuation.fluctuation_By;
  double Bz_right_fluctuation = right_fluctuation.fluctuation_Bz;
  double energy_right_fluctuation = right_fluctuation.fluctuation_energy;
  double psi_right_fluctuation = right_fluctuation.fluctuation_psi;

  return ((fabs(rho_right_fluctuation) < 1.0e-8) && (fabs(momx_right_fluctuation) < 1.0e-8) &&
    (fabs(momy_right_fluctuation) < 1.0e-8) && (fabs(momz_right_fluctuation) < 1.0e-8) && (fabs(Bx_right_fluctuation) <
    1.0e-8) && (fabs(By_right_fluctuation) < 1.0e-8) && (fabs(Bz_right_fluctuation) < 1.0e-8) &&
    (fabs(energy_right_fluctuation) < 1.0e-8) && (fabs(psi_right_fluctuation) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_fluctuations_valid(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R, const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_flux left_flux;
  hyperbolic_ideal_mhd_2d_x_flux(C_L, P, U_L, &left_flux);

  hyperbolic_ideal_mhd_2d_flux right_flux;
  hyperbolic_ideal_mhd_2d_x_flux(C_R, P, U_R, &right_flux);

  double rho_flux_jump = right_flux.flux_rho - left_flux.flux_rho;
  double momx_flux_jump = right_flux.flux_momx - left_flux.flux_momx;
  double momy_flux_jump = right_flux.flux_momy - left_flux.flux_momy;
  double momz_flux_jump = right_flux.flux_momz - left_flux.flux_momz;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double energy_flux_jump = right_flux.flux_energy - left_flux.flux_energy;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;

  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double rho_fluctuation_sum = left_fluctuation.fluctuation_rho + right_fluctuation.fluctuation_rho;
  double momx_fluctuation_sum = left_fluctuation.fluctuation_momx + right_fluctuation.fluctuation_momx;
  double momy_fluctuation_sum = left_fluctuation.fluctuation_momy + right_fluctuation.fluctuation_momy;
  double momz_fluctuation_sum = left_fluctuation.fluctuation_momz + right_fluctuation.fluctuation_momz;
  double Bx_fluctuation_sum = left_fluctuation.fluctuation_Bx + right_fluctuation.fluctuation_Bx;
  double By_fluctuation_sum = left_fluctuation.fluctuation_By + right_fluctuation.fluctuation_By;
  double Bz_fluctuation_sum = left_fluctuation.fluctuation_Bz + right_fluctuation.fluctuation_Bz;
  double energy_fluctuation_sum = left_fluctuation.fluctuation_energy + right_fluctuation.fluctuation_energy;
  double psi_fluctuation_sum = left_fluctuation.fluctuation_psi + right_fluctuation.fluctuation_psi;

  return (fabs(rho_flux_jump - rho_fluctuation_sum) < 1.0e-8) && (fabs(momx_flux_jump - momx_fluctuation_sum) < 1.0e-8)
    && (fabs(momy_flux_jump - momy_fluctuation_sum) < 1.0e-8) && (fabs(momz_flux_jump - momz_fluctuation_sum) < 1.0e-8)
    && (fabs(Bx_flux_jump - Bx_fluctuation_sum) < 1.0e-8) && (fabs(By_flux_jump - By_fluctuation_sum) < 1.0e-8) &&
    (fabs(Bz_flux_jump - Bz_fluctuation_sum) < 1.0e-8) && (fabs(energy_flux_jump - energy_fluctuation_sum) < 1.0e-8) &&
    (fabs(psi_flux_jump - psi_fluctuation_sum) < 1.0e-8);
}

static inline bool
hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_fluctuations_valid(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R, const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_flux left_flux;
  hyperbolic_ideal_mhd_2d_y_flux(C_L, P, U_L, &left_flux);

  hyperbolic_ideal_mhd_2d_flux right_flux;
  hyperbolic_ideal_mhd_2d_y_flux(C_R, P, U_R, &right_flux);

  double rho_flux_jump = right_flux.flux_rho - left_flux.flux_rho;
  double momx_flux_jump = right_flux.flux_momx - left_flux.flux_momx;
  double momy_flux_jump = right_flux.flux_momy - left_flux.flux_momy;
  double momz_flux_jump = right_flux.flux_momz - left_flux.flux_momz;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double energy_flux_jump = right_flux.flux_energy - left_flux.flux_energy;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;

  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_p2_modal_dg_2d_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

  double rho_fluctuation_sum = left_fluctuation.fluctuation_rho + right_fluctuation.fluctuation_rho;
  double momx_fluctuation_sum = left_fluctuation.fluctuation_momx + right_fluctuation.fluctuation_momx;
  double momy_fluctuation_sum = left_fluctuation.fluctuation_momy + right_fluctuation.fluctuation_momy;
  double momz_fluctuation_sum = left_fluctuation.fluctuation_momz + right_fluctuation.fluctuation_momz;
  double Bx_fluctuation_sum = left_fluctuation.fluctuation_Bx + right_fluctuation.fluctuation_Bx;
  double By_fluctuation_sum = left_fluctuation.fluctuation_By + right_fluctuation.fluctuation_By;
  double Bz_fluctuation_sum = left_fluctuation.fluctuation_Bz + right_fluctuation.fluctuation_Bz;
  double energy_fluctuation_sum = left_fluctuation.fluctuation_energy + right_fluctuation.fluctuation_energy;
  double psi_fluctuation_sum = left_fluctuation.fluctuation_psi + right_fluctuation.fluctuation_psi;

  return (fabs(rho_flux_jump - rho_fluctuation_sum) < 1.0e-8) && (fabs(momx_flux_jump - momx_fluctuation_sum) < 1.0e-8)
    && (fabs(momy_flux_jump - momy_fluctuation_sum) < 1.0e-8) && (fabs(momz_flux_jump - momz_fluctuation_sum) < 1.0e-8)
    && (fabs(Bx_flux_jump - Bx_fluctuation_sum) < 1.0e-8) && (fabs(By_flux_jump - By_fluctuation_sum) < 1.0e-8) &&
    (fabs(Bz_flux_jump - Bz_fluctuation_sum) < 1.0e-8) && (fabs(energy_flux_jump - energy_fluctuation_sum) < 1.0e-8) &&
    (fabs(psi_flux_jump - psi_fluctuation_sum) < 1.0e-8);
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
  double dg_state_psi_0;
  double dg_state_psi_1;
  double dg_state_psi_2;
  double dg_state_psi_3;
  double dg_state_psi_4;
  double dg_state_psi_5;
  double dg_state_psi_6;
  double dg_state_psi_7;
  double dg_state_psi_8;
} hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
  double dg_basis_2;
} hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_basis;

typedef struct {
  void (*x_basis)(const double xi, hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_basis *basis);
  void (*y_basis)(const double eta, hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_basis *basis);
} hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_basis_2D;

static inline void
hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_x_basis(const double xi, hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
  basis->dg_basis_2 = (0.5 * ((3.0 * xi * xi) - 1.0));
}

static inline void
hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_y_basis(const double eta, hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
  basis->dg_basis_2 = (0.5 * ((3.0 * eta * eta) - 1.0));
}

static inline hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_basis_2D
create_basis()
{
  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_basis_2D basis;

  basis.x_basis = hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_x_basis;
  basis.y_basis = hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_y_basis;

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
  double dg_reconstruction_psi;
} hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state, hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction *dg_reconstruction);
  void (*y_dg_reconstruction)(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state, hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction *dg_reconstruction);
} hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction_2D;

static inline void
hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_x_left_reconstruction(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_coordinates *C,
  const hyperbolic_ideal_mhd_2d_parameters *P, const hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state,
  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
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
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;

  left_reconstruction->dg_reconstruction_rho = ((1.0 * 1.0 * rho_0) + (-1.0 * 1.0 * rho_1) + ((0.5 * ((3.0 * -1.0 *
    -1.0) - 1.0)) * 1.0 * rho_2) + (1.0 * eta * rho_3) + (-1.0 * eta * rho_4) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) *
    eta * rho_5) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * rho_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) *
    rho_7) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * rho_8));
  left_reconstruction->dg_reconstruction_momx = ((1.0 * 1.0 * momx_0) + (-1.0 * 1.0 * momx_1) + ((0.5 * ((3.0 * -1.0 *
    -1.0) - 1.0)) * 1.0 * momx_2) + (1.0 * eta * momx_3) + (-1.0 * eta * momx_4) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0))
    * eta * momx_5) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * momx_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) *
    momx_7) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * momx_8));
  left_reconstruction->dg_reconstruction_momy = ((1.0 * 1.0 * momy_0) + (-1.0 * 1.0 * momy_1) + ((0.5 * ((3.0 * -1.0 *
    -1.0) - 1.0)) * 1.0 * momy_2) + (1.0 * eta * momy_3) + (-1.0 * eta * momy_4) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0))
    * eta * momy_5) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * momy_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) *
    momy_7) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * momy_8));
  left_reconstruction->dg_reconstruction_momz = ((1.0 * 1.0 * momz_0) + (-1.0 * 1.0 * momz_1) + ((0.5 * ((3.0 * -1.0 *
    -1.0) - 1.0)) * 1.0 * momz_2) + (1.0 * eta * momz_3) + (-1.0 * eta * momz_4) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0))
    * eta * momz_5) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * momz_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) *
    momz_7) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * momz_8));
  left_reconstruction->dg_reconstruction_Bx = ((1.0 * 1.0 * Bx_0) + (-1.0 * 1.0 * Bx_1) + ((0.5 * ((3.0 * -1.0 * -1.0) -
    1.0)) * 1.0 * Bx_2) + (1.0 * eta * Bx_3) + (-1.0 * eta * Bx_4) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * eta * Bx_5)
    + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bx_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bx_7) + ((0.5 *
    ((3.0 * -1.0 * -1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bx_8));
  left_reconstruction->dg_reconstruction_By = ((1.0 * 1.0 * By_0) + (-1.0 * 1.0 * By_1) + ((0.5 * ((3.0 * -1.0 * -1.0) -
    1.0)) * 1.0 * By_2) + (1.0 * eta * By_3) + (-1.0 * eta * By_4) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * eta * By_5)
    + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * By_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * By_7) + ((0.5 *
    ((3.0 * -1.0 * -1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * By_8));
  left_reconstruction->dg_reconstruction_Bz = ((1.0 * 1.0 * Bz_0) + (-1.0 * 1.0 * Bz_1) + ((0.5 * ((3.0 * -1.0 * -1.0) -
    1.0)) * 1.0 * Bz_2) + (1.0 * eta * Bz_3) + (-1.0 * eta * Bz_4) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * eta * Bz_5)
    + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bz_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bz_7) + ((0.5 *
    ((3.0 * -1.0 * -1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bz_8));
  left_reconstruction->dg_reconstruction_energy = ((1.0 * 1.0 * energy_0) + (-1.0 * 1.0 * energy_1) + ((0.5 * ((3.0 *
    -1.0 * -1.0) - 1.0)) * 1.0 * energy_2) + (1.0 * eta * energy_3) + (-1.0 * eta * energy_4) + ((0.5 * ((3.0 * -1.0 *
    -1.0) - 1.0)) * eta * energy_5) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * energy_6) + (-1.0 * (0.5 * ((3.0 * eta
    * eta) - 1.0)) * energy_7) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * energy_8));
  left_reconstruction->dg_reconstruction_psi = ((1.0 * 1.0 * psi_0) + (-1.0 * 1.0 * psi_1) + ((0.5 * ((3.0 * -1.0 *
    -1.0) - 1.0)) * 1.0 * psi_2) + (1.0 * eta * psi_3) + (-1.0 * eta * psi_4) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) *
    eta * psi_5) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * psi_6) + (-1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) *
    psi_7) + ((0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * psi_8));
}

static inline void
hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_y_left_reconstruction(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_coordinates *C,
  const hyperbolic_ideal_mhd_2d_parameters *P, const hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state,
  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction *left_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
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
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;

  left_reconstruction->dg_reconstruction_rho = ((1.0 * 1.0 * rho_0) + (xi * 1.0 * rho_1) + ((0.5 * ((3.0 * xi * xi) -
    1.0)) * 1.0 * rho_2) + (1.0 * -1.0 * rho_3) + (xi * -1.0 * rho_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * rho_5)
    + (1.0 * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * rho_6) + (xi * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * rho_7) + ((0.5 *
    ((3.0 * xi * xi) - 1.0)) * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * rho_8));
  left_reconstruction->dg_reconstruction_momx = ((1.0 * 1.0 * momx_0) + (xi * 1.0 * momx_1) + ((0.5 * ((3.0 * xi * xi) -
    1.0)) * 1.0 * momx_2) + (1.0 * -1.0 * momx_3) + (xi * -1.0 * momx_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 *
    momx_5) + (1.0 * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * momx_6) + (xi * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * momx_7)
    + ((0.5 * ((3.0 * xi * xi) - 1.0)) * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * momx_8));
  left_reconstruction->dg_reconstruction_momy = ((1.0 * 1.0 * momy_0) + (xi * 1.0 * momy_1) + ((0.5 * ((3.0 * xi * xi) -
    1.0)) * 1.0 * momy_2) + (1.0 * -1.0 * momy_3) + (xi * -1.0 * momy_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 *
    momy_5) + (1.0 * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * momy_6) + (xi * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * momy_7)
    + ((0.5 * ((3.0 * xi * xi) - 1.0)) * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * momy_8));
  left_reconstruction->dg_reconstruction_momz = ((1.0 * 1.0 * momz_0) + (xi * 1.0 * momz_1) + ((0.5 * ((3.0 * xi * xi) -
    1.0)) * 1.0 * momz_2) + (1.0 * -1.0 * momz_3) + (xi * -1.0 * momz_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 *
    momz_5) + (1.0 * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * momz_6) + (xi * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * momz_7)
    + ((0.5 * ((3.0 * xi * xi) - 1.0)) * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * momz_8));
  left_reconstruction->dg_reconstruction_Bx = ((1.0 * 1.0 * Bx_0) + (xi * 1.0 * Bx_1) + ((0.5 * ((3.0 * xi * xi) - 1.0))
    * 1.0 * Bx_2) + (1.0 * -1.0 * Bx_3) + (xi * -1.0 * Bx_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * Bx_5) + (1.0 *
    (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * Bx_6) + (xi * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * Bx_7) + ((0.5 * ((3.0 * xi
    * xi) - 1.0)) * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * Bx_8));
  left_reconstruction->dg_reconstruction_By = ((1.0 * 1.0 * By_0) + (xi * 1.0 * By_1) + ((0.5 * ((3.0 * xi * xi) - 1.0))
    * 1.0 * By_2) + (1.0 * -1.0 * By_3) + (xi * -1.0 * By_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * By_5) + (1.0 *
    (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * By_6) + (xi * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * By_7) + ((0.5 * ((3.0 * xi
    * xi) - 1.0)) * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * By_8));
  left_reconstruction->dg_reconstruction_Bz = ((1.0 * 1.0 * Bz_0) + (xi * 1.0 * Bz_1) + ((0.5 * ((3.0 * xi * xi) - 1.0))
    * 1.0 * Bz_2) + (1.0 * -1.0 * Bz_3) + (xi * -1.0 * Bz_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * Bz_5) + (1.0 *
    (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * Bz_6) + (xi * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * Bz_7) + ((0.5 * ((3.0 * xi
    * xi) - 1.0)) * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * Bz_8));
  left_reconstruction->dg_reconstruction_energy = ((1.0 * 1.0 * energy_0) + (xi * 1.0 * energy_1) + ((0.5 * ((3.0 * xi *
    xi) - 1.0)) * 1.0 * energy_2) + (1.0 * -1.0 * energy_3) + (xi * -1.0 * energy_4) + ((0.5 * ((3.0 * xi * xi) - 1.0))
    * -1.0 * energy_5) + (1.0 * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * energy_6) + (xi * (0.5 * ((3.0 * -1.0 * -1.0) -
    1.0)) * energy_7) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * energy_8));
  left_reconstruction->dg_reconstruction_psi = ((1.0 * 1.0 * psi_0) + (xi * 1.0 * psi_1) + ((0.5 * ((3.0 * xi * xi) -
    1.0)) * 1.0 * psi_2) + (1.0 * -1.0 * psi_3) + (xi * -1.0 * psi_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * -1.0 * psi_5)
    + (1.0 * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * psi_6) + (xi * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * psi_7) + ((0.5 *
    ((3.0 * xi * xi) - 1.0)) * (0.5 * ((3.0 * -1.0 * -1.0) - 1.0)) * psi_8));
}

static inline void
hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_x_right_reconstruction(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_coordinates *C,
  const hyperbolic_ideal_mhd_2d_parameters *P, const hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state,
  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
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
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;

  right_reconstruction->dg_reconstruction_rho = ((1.0 * 1.0 * rho_0) + (1.0 * 1.0 * rho_1) + ((0.5 * ((3.0 * 1.0 * 1.0)
    - 1.0)) * 1.0 * rho_2) + (1.0 * eta * rho_3) + (1.0 * eta * rho_4) + ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * eta *
    rho_5) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * rho_6) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * rho_7) +
    ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * rho_8));
  right_reconstruction->dg_reconstruction_momx = ((1.0 * 1.0 * momx_0) + (1.0 * 1.0 * momx_1) + ((0.5 * ((3.0 * 1.0 *
    1.0) - 1.0)) * 1.0 * momx_2) + (1.0 * eta * momx_3) + (1.0 * eta * momx_4) + ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) *
    eta * momx_5) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * momx_6) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) *
    momx_7) + ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * momx_8));
  right_reconstruction->dg_reconstruction_momy = ((1.0 * 1.0 * momy_0) + (1.0 * 1.0 * momy_1) + ((0.5 * ((3.0 * 1.0 *
    1.0) - 1.0)) * 1.0 * momy_2) + (1.0 * eta * momy_3) + (1.0 * eta * momy_4) + ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) *
    eta * momy_5) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * momy_6) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) *
    momy_7) + ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * momy_8));
  right_reconstruction->dg_reconstruction_momz = ((1.0 * 1.0 * momz_0) + (1.0 * 1.0 * momz_1) + ((0.5 * ((3.0 * 1.0 *
    1.0) - 1.0)) * 1.0 * momz_2) + (1.0 * eta * momz_3) + (1.0 * eta * momz_4) + ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) *
    eta * momz_5) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * momz_6) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) *
    momz_7) + ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * momz_8));
  right_reconstruction->dg_reconstruction_Bx = ((1.0 * 1.0 * Bx_0) + (1.0 * 1.0 * Bx_1) + ((0.5 * ((3.0 * 1.0 * 1.0) -
    1.0)) * 1.0 * Bx_2) + (1.0 * eta * Bx_3) + (1.0 * eta * Bx_4) + ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * eta * Bx_5) +
    (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bx_6) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bx_7) + ((0.5 * ((3.0
    * 1.0 * 1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bx_8));
  right_reconstruction->dg_reconstruction_By = ((1.0 * 1.0 * By_0) + (1.0 * 1.0 * By_1) + ((0.5 * ((3.0 * 1.0 * 1.0) -
    1.0)) * 1.0 * By_2) + (1.0 * eta * By_3) + (1.0 * eta * By_4) + ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * eta * By_5) +
    (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * By_6) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * By_7) + ((0.5 * ((3.0
    * 1.0 * 1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * By_8));
  right_reconstruction->dg_reconstruction_Bz = ((1.0 * 1.0 * Bz_0) + (1.0 * 1.0 * Bz_1) + ((0.5 * ((3.0 * 1.0 * 1.0) -
    1.0)) * 1.0 * Bz_2) + (1.0 * eta * Bz_3) + (1.0 * eta * Bz_4) + ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * eta * Bz_5) +
    (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bz_6) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bz_7) + ((0.5 * ((3.0
    * 1.0 * 1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * Bz_8));
  right_reconstruction->dg_reconstruction_energy = ((1.0 * 1.0 * energy_0) + (1.0 * 1.0 * energy_1) + ((0.5 * ((3.0 *
    1.0 * 1.0) - 1.0)) * 1.0 * energy_2) + (1.0 * eta * energy_3) + (1.0 * eta * energy_4) + ((0.5 * ((3.0 * 1.0 * 1.0)
    - 1.0)) * eta * energy_5) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * energy_6) + (1.0 * (0.5 * ((3.0 * eta * eta)
    - 1.0)) * energy_7) + ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * energy_8));
  right_reconstruction->dg_reconstruction_psi = ((1.0 * 1.0 * psi_0) + (1.0 * 1.0 * psi_1) + ((0.5 * ((3.0 * 1.0 * 1.0)
    - 1.0)) * 1.0 * psi_2) + (1.0 * eta * psi_3) + (1.0 * eta * psi_4) + ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * eta *
    psi_5) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * psi_6) + (1.0 * (0.5 * ((3.0 * eta * eta) - 1.0)) * psi_7) +
    ((0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * (0.5 * ((3.0 * eta * eta) - 1.0)) * psi_8));
}

static inline void
hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_y_right_reconstruction(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_coordinates *C,
  const hyperbolic_ideal_mhd_2d_parameters *P, const hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state,
  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction *right_reconstruction)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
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
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;

  right_reconstruction->dg_reconstruction_rho = ((1.0 * 1.0 * rho_0) + (xi * 1.0 * rho_1) + ((0.5 * ((3.0 * xi * xi) -
    1.0)) * 1.0 * rho_2) + (1.0 * 1.0 * rho_3) + (xi * 1.0 * rho_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * 1.0 * rho_5) +
    (1.0 * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * rho_6) + (xi * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * rho_7) + ((0.5 * ((3.0
    * xi * xi) - 1.0)) * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * rho_8));
  right_reconstruction->dg_reconstruction_momx = ((1.0 * 1.0 * momx_0) + (xi * 1.0 * momx_1) + ((0.5 * ((3.0 * xi * xi)
    - 1.0)) * 1.0 * momx_2) + (1.0 * 1.0 * momx_3) + (xi * 1.0 * momx_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * 1.0 *
    momx_5) + (1.0 * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * momx_6) + (xi * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * momx_7) +
    ((0.5 * ((3.0 * xi * xi) - 1.0)) * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * momx_8));
  right_reconstruction->dg_reconstruction_momy = ((1.0 * 1.0 * momy_0) + (xi * 1.0 * momy_1) + ((0.5 * ((3.0 * xi * xi)
    - 1.0)) * 1.0 * momy_2) + (1.0 * 1.0 * momy_3) + (xi * 1.0 * momy_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * 1.0 *
    momy_5) + (1.0 * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * momy_6) + (xi * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * momy_7) +
    ((0.5 * ((3.0 * xi * xi) - 1.0)) * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * momy_8));
  right_reconstruction->dg_reconstruction_momz = ((1.0 * 1.0 * momz_0) + (xi * 1.0 * momz_1) + ((0.5 * ((3.0 * xi * xi)
    - 1.0)) * 1.0 * momz_2) + (1.0 * 1.0 * momz_3) + (xi * 1.0 * momz_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * 1.0 *
    momz_5) + (1.0 * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * momz_6) + (xi * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * momz_7) +
    ((0.5 * ((3.0 * xi * xi) - 1.0)) * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * momz_8));
  right_reconstruction->dg_reconstruction_Bx = ((1.0 * 1.0 * Bx_0) + (xi * 1.0 * Bx_1) + ((0.5 * ((3.0 * xi * xi) -
    1.0)) * 1.0 * Bx_2) + (1.0 * 1.0 * Bx_3) + (xi * 1.0 * Bx_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * 1.0 * Bx_5) + (1.0
    * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * Bx_6) + (xi * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * Bx_7) + ((0.5 * ((3.0 * xi *
    xi) - 1.0)) * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * Bx_8));
  right_reconstruction->dg_reconstruction_By = ((1.0 * 1.0 * By_0) + (xi * 1.0 * By_1) + ((0.5 * ((3.0 * xi * xi) -
    1.0)) * 1.0 * By_2) + (1.0 * 1.0 * By_3) + (xi * 1.0 * By_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * 1.0 * By_5) + (1.0
    * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * By_6) + (xi * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * By_7) + ((0.5 * ((3.0 * xi *
    xi) - 1.0)) * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * By_8));
  right_reconstruction->dg_reconstruction_Bz = ((1.0 * 1.0 * Bz_0) + (xi * 1.0 * Bz_1) + ((0.5 * ((3.0 * xi * xi) -
    1.0)) * 1.0 * Bz_2) + (1.0 * 1.0 * Bz_3) + (xi * 1.0 * Bz_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * 1.0 * Bz_5) + (1.0
    * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * Bz_6) + (xi * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * Bz_7) + ((0.5 * ((3.0 * xi *
    xi) - 1.0)) * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * Bz_8));
  right_reconstruction->dg_reconstruction_energy = ((1.0 * 1.0 * energy_0) + (xi * 1.0 * energy_1) + ((0.5 * ((3.0 * xi
    * xi) - 1.0)) * 1.0 * energy_2) + (1.0 * 1.0 * energy_3) + (xi * 1.0 * energy_4) + ((0.5 * ((3.0 * xi * xi) - 1.0))
    * 1.0 * energy_5) + (1.0 * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * energy_6) + (xi * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) *
    energy_7) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * energy_8));
  right_reconstruction->dg_reconstruction_psi = ((1.0 * 1.0 * psi_0) + (xi * 1.0 * psi_1) + ((0.5 * ((3.0 * xi * xi) -
    1.0)) * 1.0 * psi_2) + (1.0 * 1.0 * psi_3) + (xi * 1.0 * psi_4) + ((0.5 * ((3.0 * xi * xi) - 1.0)) * 1.0 * psi_5) +
    (1.0 * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * psi_6) + (xi * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * psi_7) + ((0.5 * ((3.0
    * xi * xi) - 1.0)) * (0.5 * ((3.0 * 1.0 * 1.0) - 1.0)) * psi_8));
}

static inline hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction_2D
create_left_reconstruction()
{
  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_x_left_reconstruction;
  left_reconstruction.y_dg_reconstruction = hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_y_left_reconstruction;

  return left_reconstruction;
}

static inline hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction_2D
create_right_reconstruction()
{
  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_x_right_reconstruction;
  right_reconstruction.y_dg_reconstruction = hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_y_right_reconstruction;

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
  double dg_volume_integral_psi_0;
  double dg_volume_integral_psi_1;
  double dg_volume_integral_psi_2;
  double dg_volume_integral_psi_3;
  double dg_volume_integral_psi_4;
  double dg_volume_integral_psi_5;
  double dg_volume_integral_psi_6;
  double dg_volume_integral_psi_7;
  double dg_volume_integral_psi_8;
} hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_volume_integral;

typedef struct {
  void (*x_volume_integral)(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state, hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_volume_integral *volume_integral);
  void (*y_volume_integral)(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state, hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_volume_integral *volume_integral);
} hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_volume_integrals_2D;

static inline void
hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_x_volume_integral(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
  const hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state, hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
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
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;
  double expr1 = (5.0 / 9.0);
  double expr2 = (1.0 * 1.0 * momx_0);
  double expr3 = sqrt((3.0 / 5.0));
  double expr4 = -(expr3);
  double expr5 = (expr4 * 1.0 * momx_1);
  double expr6 = (0.5 * ((3.0 * expr4 * expr4) - 1.0));
  double expr7 = (expr6 * 1.0 * momx_2);
  double expr8 = (1.0 * expr4 * momx_3);
  double expr9 = (1.0 * expr6 * momx_6);
  double expr10 = (expr2 + expr5 + expr7 + expr8 + (expr4 * expr4 * momx_4) + (expr6 * expr4 * momx_5) + expr9 + (expr4
    * expr6 * momx_7) + (expr6 * expr6 * momx_8));
  double expr11 = (8.0 / 9.0);
  double expr12 = (1.0 * 0.0 * momx_3);
  double expr13 = (0.5 * ((3.0 * 0.0 * 0.0) - 1.0));
  double expr14 = (1.0 * expr13 * momx_6);
  double expr15 = (expr2 + expr5 + expr7 + expr12 + (expr4 * 0.0 * momx_4) + (expr6 * 0.0 * momx_5) + expr14 + (expr4 *
    expr13 * momx_7) + (expr6 * expr13 * momx_8));
  double expr16 = (1.0 * expr3 * momx_3);
  double expr17 = (0.5 * ((3.0 * expr3 * expr3) - 1.0));
  double expr18 = (1.0 * expr17 * momx_6);
  double expr19 = (expr2 + expr5 + expr7 + expr16 + (expr4 * expr3 * momx_4) + (expr6 * expr3 * momx_5) + expr18 +
    (expr4 * expr17 * momx_7) + (expr6 * expr17 * momx_8));
  double expr20 = (0.0 * 1.0 * momx_1);
  double expr21 = (expr13 * 1.0 * momx_2);
  double expr22 = (expr2 + expr20 + expr21 + expr8 + (0.0 * expr4 * momx_4) + (expr13 * expr4 * momx_5) + expr9 + (0.0 *
    expr6 * momx_7) + (expr13 * expr6 * momx_8));
  double expr23 = (expr2 + expr20 + expr21 + expr12 + (0.0 * 0.0 * momx_4) + (expr13 * 0.0 * momx_5) + expr14 + (0.0 *
    expr13 * momx_7) + (expr13 * expr13 * momx_8));
  double expr24 = (expr2 + expr20 + expr21 + expr16 + (0.0 * expr3 * momx_4) + (expr13 * expr3 * momx_5) + expr18 + (0.0
    * expr17 * momx_7) + (expr13 * expr17 * momx_8));
  double expr25 = (expr3 * 1.0 * momx_1);
  double expr26 = (expr17 * 1.0 * momx_2);
  double expr27 = (expr2 + expr25 + expr26 + expr8 + (expr3 * expr4 * momx_4) + (expr17 * expr4 * momx_5) + expr9 +
    (expr3 * expr6 * momx_7) + (expr17 * expr6 * momx_8));
  double expr28 = (expr2 + expr25 + expr26 + expr12 + (expr3 * 0.0 * momx_4) + (expr17 * 0.0 * momx_5) + expr14 + (expr3
    * expr13 * momx_7) + (expr17 * expr13 * momx_8));
  double expr29 = (expr2 + expr25 + expr26 + expr16 + (expr3 * expr3 * momx_4) + (expr17 * expr3 * momx_5) + expr18 +
    (expr3 * expr17 * momx_7) + (expr17 * expr17 * momx_8));
  double expr30 = (1.0 * 1.0 * rho_0);
  double expr31 = (expr4 * 1.0 * rho_1);
  double expr32 = (expr6 * 1.0 * rho_2);
  double expr33 = (1.0 * expr4 * rho_3);
  double expr34 = (1.0 * expr6 * rho_6);
  double expr35 = (expr30 + expr31 + expr32 + expr33 + (expr4 * expr4 * rho_4) + (expr6 * expr4 * rho_5) + expr34 +
    (expr4 * expr6 * rho_7) + (expr6 * expr6 * rho_8));
  double expr36 = ((expr10 * expr10) / expr35);
  double expr37 = (gas_gamma - 1.0);
  double expr38 = (1.0 * 1.0 * energy_0);
  double expr39 = (expr4 * 1.0 * energy_1);
  double expr40 = (expr6 * 1.0 * energy_2);
  double expr41 = (1.0 * expr4 * energy_3);
  double expr42 = (1.0 * expr6 * energy_6);
  double expr43 = (expr38 + expr39 + expr40 + expr41 + (expr4 * expr4 * energy_4) + (expr6 * expr4 * energy_5) + expr42
    + (expr4 * expr6 * energy_7) + (expr6 * expr6 * energy_8));
  double expr44 = (1.0 * 1.0 * momy_0);
  double expr45 = (expr4 * 1.0 * momy_1);
  double expr46 = (expr6 * 1.0 * momy_2);
  double expr47 = (1.0 * expr4 * momy_3);
  double expr48 = (1.0 * expr6 * momy_6);
  double expr49 = (expr44 + expr45 + expr46 + expr47 + (expr4 * expr4 * momy_4) + (expr6 * expr4 * momy_5) + expr48 +
    (expr4 * expr6 * momy_7) + (expr6 * expr6 * momy_8));
  double expr50 = ((expr49 * expr49) / expr35);
  double expr51 = (1.0 * 1.0 * momz_0);
  double expr52 = (expr4 * 1.0 * momz_1);
  double expr53 = (expr6 * 1.0 * momz_2);
  double expr54 = (1.0 * expr4 * momz_3);
  double expr55 = (1.0 * expr6 * momz_6);
  double expr56 = (expr51 + expr52 + expr53 + expr54 + (expr4 * expr4 * momz_4) + (expr6 * expr4 * momz_5) + expr55 +
    (expr4 * expr6 * momz_7) + (expr6 * expr6 * momz_8));
  double expr57 = (1.0 * 1.0 * Bx_0);
  double expr58 = (expr4 * 1.0 * Bx_1);
  double expr59 = (expr6 * 1.0 * Bx_2);
  double expr60 = (1.0 * expr4 * Bx_3);
  double expr61 = (1.0 * expr6 * Bx_6);
  double expr62 = (expr57 + expr58 + expr59 + expr60 + (expr4 * expr4 * Bx_4) + (expr6 * expr4 * Bx_5) + expr61 + (expr4
    * expr6 * Bx_7) + (expr6 * expr6 * Bx_8));
  double expr63 = (expr62 * expr62);
  double expr64 = (1.0 * 1.0 * By_0);
  double expr65 = (expr4 * 1.0 * By_1);
  double expr66 = (expr6 * 1.0 * By_2);
  double expr67 = (1.0 * expr4 * By_3);
  double expr68 = (1.0 * expr6 * By_6);
  double expr69 = (expr64 + expr65 + expr66 + expr67 + (expr4 * expr4 * By_4) + (expr6 * expr4 * By_5) + expr68 + (expr4
    * expr6 * By_7) + (expr6 * expr6 * By_8));
  double expr70 = (expr69 * expr69);
  double expr71 = (1.0 * 1.0 * Bz_0);
  double expr72 = (expr4 * 1.0 * Bz_1);
  double expr73 = (expr6 * 1.0 * Bz_2);
  double expr74 = (1.0 * expr4 * Bz_3);
  double expr75 = (1.0 * expr6 * Bz_6);
  double expr76 = (expr71 + expr72 + expr73 + expr74 + (expr4 * expr4 * Bz_4) + (expr6 * expr4 * Bz_5) + expr75 + (expr4
    * expr6 * Bz_7) + (expr6 * expr6 * Bz_8));
  double expr77 = (0.5 * (expr63 + expr70 + (expr76 * expr76)));
  double expr78 = ((expr37 * (expr43 - ((0.5 * (expr36 + expr50 + ((expr56 * expr56) / expr35))) + expr77))) + expr77);
  double expr79 = ((expr36 + expr78) - expr63);
  double expr80 = (1.0 * 0.0 * rho_3);
  double expr81 = (1.0 * expr13 * rho_6);
  double expr82 = (expr30 + expr31 + expr32 + expr80 + (expr4 * 0.0 * rho_4) + (expr6 * 0.0 * rho_5) + expr81 + (expr4 *
    expr13 * rho_7) + (expr6 * expr13 * rho_8));
  double expr83 = ((expr15 * expr15) / expr82);
  double expr84 = (1.0 * 0.0 * energy_3);
  double expr85 = (1.0 * expr13 * energy_6);
  double expr86 = (expr38 + expr39 + expr40 + expr84 + (expr4 * 0.0 * energy_4) + (expr6 * 0.0 * energy_5) + expr85 +
    (expr4 * expr13 * energy_7) + (expr6 * expr13 * energy_8));
  double expr87 = (1.0 * 0.0 * momy_3);
  double expr88 = (1.0 * expr13 * momy_6);
  double expr89 = (expr44 + expr45 + expr46 + expr87 + (expr4 * 0.0 * momy_4) + (expr6 * 0.0 * momy_5) + expr88 + (expr4
    * expr13 * momy_7) + (expr6 * expr13 * momy_8));
  double expr90 = ((expr89 * expr89) / expr82);
  double expr91 = (1.0 * 0.0 * momz_3);
  double expr92 = (1.0 * expr13 * momz_6);
  double expr93 = (expr51 + expr52 + expr53 + expr91 + (expr4 * 0.0 * momz_4) + (expr6 * 0.0 * momz_5) + expr92 + (expr4
    * expr13 * momz_7) + (expr6 * expr13 * momz_8));
  double expr94 = (1.0 * 0.0 * Bx_3);
  double expr95 = (1.0 * expr13 * Bx_6);
  double expr96 = (expr57 + expr58 + expr59 + expr94 + (expr4 * 0.0 * Bx_4) + (expr6 * 0.0 * Bx_5) + expr95 + (expr4 *
    expr13 * Bx_7) + (expr6 * expr13 * Bx_8));
  double expr97 = (expr96 * expr96);
  double expr98 = (1.0 * 0.0 * By_3);
  double expr99 = (1.0 * expr13 * By_6);
  double expr100 = (expr64 + expr65 + expr66 + expr98 + (expr4 * 0.0 * By_4) + (expr6 * 0.0 * By_5) + expr99 + (expr4 *
    expr13 * By_7) + (expr6 * expr13 * By_8));
  double expr101 = (expr100 * expr100);
  double expr102 = (1.0 * 0.0 * Bz_3);
  double expr103 = (1.0 * expr13 * Bz_6);
  double expr104 = (expr71 + expr72 + expr73 + expr102 + (expr4 * 0.0 * Bz_4) + (expr6 * 0.0 * Bz_5) + expr103 + (expr4
    * expr13 * Bz_7) + (expr6 * expr13 * Bz_8));
  double expr105 = (0.5 * (expr97 + expr101 + (expr104 * expr104)));
  double expr106 = ((expr37 * (expr86 - ((0.5 * (expr83 + expr90 + ((expr93 * expr93) / expr82))) + expr105))) +
    expr105);
  double expr107 = ((expr83 + expr106) - expr97);
  double expr108 = (1.0 * expr3 * rho_3);
  double expr109 = (1.0 * expr17 * rho_6);
  double expr110 = (expr30 + expr31 + expr32 + expr108 + (expr4 * expr3 * rho_4) + (expr6 * expr3 * rho_5) + expr109 +
    (expr4 * expr17 * rho_7) + (expr6 * expr17 * rho_8));
  double expr111 = ((expr19 * expr19) / expr110);
  double expr112 = (1.0 * expr3 * energy_3);
  double expr113 = (1.0 * expr17 * energy_6);
  double expr114 = (expr38 + expr39 + expr40 + expr112 + (expr4 * expr3 * energy_4) + (expr6 * expr3 * energy_5) +
    expr113 + (expr4 * expr17 * energy_7) + (expr6 * expr17 * energy_8));
  double expr115 = (1.0 * expr3 * momy_3);
  double expr116 = (1.0 * expr17 * momy_6);
  double expr117 = (expr44 + expr45 + expr46 + expr115 + (expr4 * expr3 * momy_4) + (expr6 * expr3 * momy_5) + expr116 +
    (expr4 * expr17 * momy_7) + (expr6 * expr17 * momy_8));
  double expr118 = ((expr117 * expr117) / expr110);
  double expr119 = (1.0 * expr3 * momz_3);
  double expr120 = (1.0 * expr17 * momz_6);
  double expr121 = (expr51 + expr52 + expr53 + expr119 + (expr4 * expr3 * momz_4) + (expr6 * expr3 * momz_5) + expr120 +
    (expr4 * expr17 * momz_7) + (expr6 * expr17 * momz_8));
  double expr122 = (1.0 * expr3 * Bx_3);
  double expr123 = (1.0 * expr17 * Bx_6);
  double expr124 = (expr57 + expr58 + expr59 + expr122 + (expr4 * expr3 * Bx_4) + (expr6 * expr3 * Bx_5) + expr123 +
    (expr4 * expr17 * Bx_7) + (expr6 * expr17 * Bx_8));
  double expr125 = (expr124 * expr124);
  double expr126 = (1.0 * expr3 * By_3);
  double expr127 = (1.0 * expr17 * By_6);
  double expr128 = (expr64 + expr65 + expr66 + expr126 + (expr4 * expr3 * By_4) + (expr6 * expr3 * By_5) + expr127 +
    (expr4 * expr17 * By_7) + (expr6 * expr17 * By_8));
  double expr129 = (expr128 * expr128);
  double expr130 = (1.0 * expr3 * Bz_3);
  double expr131 = (1.0 * expr17 * Bz_6);
  double expr132 = (expr71 + expr72 + expr73 + expr130 + (expr4 * expr3 * Bz_4) + (expr6 * expr3 * Bz_5) + expr131 +
    (expr4 * expr17 * Bz_7) + (expr6 * expr17 * Bz_8));
  double expr133 = (0.5 * (expr125 + expr129 + (expr132 * expr132)));
  double expr134 = ((expr37 * (expr114 - ((0.5 * (expr111 + expr118 + ((expr121 * expr121) / expr110))) + expr133))) +
    expr133);
  double expr135 = ((expr111 + expr134) - expr125);
  double expr136 = (0.0 * 1.0 * rho_1);
  double expr137 = (expr13 * 1.0 * rho_2);
  double expr138 = (expr30 + expr136 + expr137 + expr33 + (0.0 * expr4 * rho_4) + (expr13 * expr4 * rho_5) + expr34 +
    (0.0 * expr6 * rho_7) + (expr13 * expr6 * rho_8));
  double expr139 = ((expr22 * expr22) / expr138);
  double expr140 = (0.0 * 1.0 * energy_1);
  double expr141 = (expr13 * 1.0 * energy_2);
  double expr142 = (expr38 + expr140 + expr141 + expr41 + (0.0 * expr4 * energy_4) + (expr13 * expr4 * energy_5) +
    expr42 + (0.0 * expr6 * energy_7) + (expr13 * expr6 * energy_8));
  double expr143 = (0.0 * 1.0 * momy_1);
  double expr144 = (expr13 * 1.0 * momy_2);
  double expr145 = (expr44 + expr143 + expr144 + expr47 + (0.0 * expr4 * momy_4) + (expr13 * expr4 * momy_5) + expr48 +
    (0.0 * expr6 * momy_7) + (expr13 * expr6 * momy_8));
  double expr146 = ((expr145 * expr145) / expr138);
  double expr147 = (0.0 * 1.0 * momz_1);
  double expr148 = (expr13 * 1.0 * momz_2);
  double expr149 = (expr51 + expr147 + expr148 + expr54 + (0.0 * expr4 * momz_4) + (expr13 * expr4 * momz_5) + expr55 +
    (0.0 * expr6 * momz_7) + (expr13 * expr6 * momz_8));
  double expr150 = (0.0 * 1.0 * Bx_1);
  double expr151 = (expr13 * 1.0 * Bx_2);
  double expr152 = (expr57 + expr150 + expr151 + expr60 + (0.0 * expr4 * Bx_4) + (expr13 * expr4 * Bx_5) + expr61 + (0.0
    * expr6 * Bx_7) + (expr13 * expr6 * Bx_8));
  double expr153 = (expr152 * expr152);
  double expr154 = (0.0 * 1.0 * By_1);
  double expr155 = (expr13 * 1.0 * By_2);
  double expr156 = (expr64 + expr154 + expr155 + expr67 + (0.0 * expr4 * By_4) + (expr13 * expr4 * By_5) + expr68 + (0.0
    * expr6 * By_7) + (expr13 * expr6 * By_8));
  double expr157 = (expr156 * expr156);
  double expr158 = (0.0 * 1.0 * Bz_1);
  double expr159 = (expr13 * 1.0 * Bz_2);
  double expr160 = (expr71 + expr158 + expr159 + expr74 + (0.0 * expr4 * Bz_4) + (expr13 * expr4 * Bz_5) + expr75 + (0.0
    * expr6 * Bz_7) + (expr13 * expr6 * Bz_8));
  double expr161 = (0.5 * (expr153 + expr157 + (expr160 * expr160)));
  double expr162 = ((expr37 * (expr142 - ((0.5 * (expr139 + expr146 + ((expr149 * expr149) / expr138))) + expr161))) +
    expr161);
  double expr163 = ((expr139 + expr162) - expr153);
  double expr164 = (expr30 + expr136 + expr137 + expr80 + (0.0 * 0.0 * rho_4) + (expr13 * 0.0 * rho_5) + expr81 + (0.0 *
    expr13 * rho_7) + (expr13 * expr13 * rho_8));
  double expr165 = ((expr23 * expr23) / expr164);
  double expr166 = (expr38 + expr140 + expr141 + expr84 + (0.0 * 0.0 * energy_4) + (expr13 * 0.0 * energy_5) + expr85 +
    (0.0 * expr13 * energy_7) + (expr13 * expr13 * energy_8));
  double expr167 = (expr44 + expr143 + expr144 + expr87 + (0.0 * 0.0 * momy_4) + (expr13 * 0.0 * momy_5) + expr88 + (0.0
    * expr13 * momy_7) + (expr13 * expr13 * momy_8));
  double expr168 = ((expr167 * expr167) / expr164);
  double expr169 = (expr51 + expr147 + expr148 + expr91 + (0.0 * 0.0 * momz_4) + (expr13 * 0.0 * momz_5) + expr92 + (0.0
    * expr13 * momz_7) + (expr13 * expr13 * momz_8));
  double expr170 = (expr57 + expr150 + expr151 + expr94 + (0.0 * 0.0 * Bx_4) + (expr13 * 0.0 * Bx_5) + expr95 + (0.0 *
    expr13 * Bx_7) + (expr13 * expr13 * Bx_8));
  double expr171 = (expr170 * expr170);
  double expr172 = (expr64 + expr154 + expr155 + expr98 + (0.0 * 0.0 * By_4) + (expr13 * 0.0 * By_5) + expr99 + (0.0 *
    expr13 * By_7) + (expr13 * expr13 * By_8));
  double expr173 = (expr172 * expr172);
  double expr174 = (expr71 + expr158 + expr159 + expr102 + (0.0 * 0.0 * Bz_4) + (expr13 * 0.0 * Bz_5) + expr103 + (0.0 *
    expr13 * Bz_7) + (expr13 * expr13 * Bz_8));
  double expr175 = (0.5 * (expr171 + expr173 + (expr174 * expr174)));
  double expr176 = ((expr37 * (expr166 - ((0.5 * (expr165 + expr168 + ((expr169 * expr169) / expr164))) + expr175))) +
    expr175);
  double expr177 = ((expr165 + expr176) - expr171);
  double expr178 = (expr30 + expr136 + expr137 + expr108 + (0.0 * expr3 * rho_4) + (expr13 * expr3 * rho_5) + expr109 +
    (0.0 * expr17 * rho_7) + (expr13 * expr17 * rho_8));
  double expr179 = ((expr24 * expr24) / expr178);
  double expr180 = (expr38 + expr140 + expr141 + expr112 + (0.0 * expr3 * energy_4) + (expr13 * expr3 * energy_5) +
    expr113 + (0.0 * expr17 * energy_7) + (expr13 * expr17 * energy_8));
  double expr181 = (expr44 + expr143 + expr144 + expr115 + (0.0 * expr3 * momy_4) + (expr13 * expr3 * momy_5) + expr116
    + (0.0 * expr17 * momy_7) + (expr13 * expr17 * momy_8));
  double expr182 = ((expr181 * expr181) / expr178);
  double expr183 = (expr51 + expr147 + expr148 + expr119 + (0.0 * expr3 * momz_4) + (expr13 * expr3 * momz_5) + expr120
    + (0.0 * expr17 * momz_7) + (expr13 * expr17 * momz_8));
  double expr184 = (expr57 + expr150 + expr151 + expr122 + (0.0 * expr3 * Bx_4) + (expr13 * expr3 * Bx_5) + expr123 +
    (0.0 * expr17 * Bx_7) + (expr13 * expr17 * Bx_8));
  double expr185 = (expr184 * expr184);
  double expr186 = (expr64 + expr154 + expr155 + expr126 + (0.0 * expr3 * By_4) + (expr13 * expr3 * By_5) + expr127 +
    (0.0 * expr17 * By_7) + (expr13 * expr17 * By_8));
  double expr187 = (expr186 * expr186);
  double expr188 = (expr71 + expr158 + expr159 + expr130 + (0.0 * expr3 * Bz_4) + (expr13 * expr3 * Bz_5) + expr131 +
    (0.0 * expr17 * Bz_7) + (expr13 * expr17 * Bz_8));
  double expr189 = (0.5 * (expr185 + expr187 + (expr188 * expr188)));
  double expr190 = ((expr37 * (expr180 - ((0.5 * (expr179 + expr182 + ((expr183 * expr183) / expr178))) + expr189))) +
    expr189);
  double expr191 = ((expr179 + expr190) - expr185);
  double expr192 = (expr3 * 1.0 * rho_1);
  double expr193 = (expr17 * 1.0 * rho_2);
  double expr194 = (expr30 + expr192 + expr193 + expr33 + (expr3 * expr4 * rho_4) + (expr17 * expr4 * rho_5) + expr34 +
    (expr3 * expr6 * rho_7) + (expr17 * expr6 * rho_8));
  double expr195 = ((expr27 * expr27) / expr194);
  double expr196 = (expr3 * 1.0 * energy_1);
  double expr197 = (expr17 * 1.0 * energy_2);
  double expr198 = (expr38 + expr196 + expr197 + expr41 + (expr3 * expr4 * energy_4) + (expr17 * expr4 * energy_5) +
    expr42 + (expr3 * expr6 * energy_7) + (expr17 * expr6 * energy_8));
  double expr199 = (expr3 * 1.0 * momy_1);
  double expr200 = (expr17 * 1.0 * momy_2);
  double expr201 = (expr44 + expr199 + expr200 + expr47 + (expr3 * expr4 * momy_4) + (expr17 * expr4 * momy_5) + expr48
    + (expr3 * expr6 * momy_7) + (expr17 * expr6 * momy_8));
  double expr202 = ((expr201 * expr201) / expr194);
  double expr203 = (expr3 * 1.0 * momz_1);
  double expr204 = (expr17 * 1.0 * momz_2);
  double expr205 = (expr51 + expr203 + expr204 + expr54 + (expr3 * expr4 * momz_4) + (expr17 * expr4 * momz_5) + expr55
    + (expr3 * expr6 * momz_7) + (expr17 * expr6 * momz_8));
  double expr206 = (expr3 * 1.0 * Bx_1);
  double expr207 = (expr17 * 1.0 * Bx_2);
  double expr208 = (expr57 + expr206 + expr207 + expr60 + (expr3 * expr4 * Bx_4) + (expr17 * expr4 * Bx_5) + expr61 +
    (expr3 * expr6 * Bx_7) + (expr17 * expr6 * Bx_8));
  double expr209 = (expr208 * expr208);
  double expr210 = (expr3 * 1.0 * By_1);
  double expr211 = (expr17 * 1.0 * By_2);
  double expr212 = (expr64 + expr210 + expr211 + expr67 + (expr3 * expr4 * By_4) + (expr17 * expr4 * By_5) + expr68 +
    (expr3 * expr6 * By_7) + (expr17 * expr6 * By_8));
  double expr213 = (expr212 * expr212);
  double expr214 = (expr3 * 1.0 * Bz_1);
  double expr215 = (expr17 * 1.0 * Bz_2);
  double expr216 = (expr71 + expr214 + expr215 + expr74 + (expr3 * expr4 * Bz_4) + (expr17 * expr4 * Bz_5) + expr75 +
    (expr3 * expr6 * Bz_7) + (expr17 * expr6 * Bz_8));
  double expr217 = (0.5 * (expr209 + expr213 + (expr216 * expr216)));
  double expr218 = ((expr37 * (expr198 - ((0.5 * (expr195 + expr202 + ((expr205 * expr205) / expr194))) + expr217))) +
    expr217);
  double expr219 = ((expr195 + expr218) - expr209);
  double expr220 = (expr30 + expr192 + expr193 + expr80 + (expr3 * 0.0 * rho_4) + (expr17 * 0.0 * rho_5) + expr81 +
    (expr3 * expr13 * rho_7) + (expr17 * expr13 * rho_8));
  double expr221 = ((expr28 * expr28) / expr220);
  double expr222 = (expr38 + expr196 + expr197 + expr84 + (expr3 * 0.0 * energy_4) + (expr17 * 0.0 * energy_5) + expr85
    + (expr3 * expr13 * energy_7) + (expr17 * expr13 * energy_8));
  double expr223 = (expr44 + expr199 + expr200 + expr87 + (expr3 * 0.0 * momy_4) + (expr17 * 0.0 * momy_5) + expr88 +
    (expr3 * expr13 * momy_7) + (expr17 * expr13 * momy_8));
  double expr224 = ((expr223 * expr223) / expr220);
  double expr225 = (expr51 + expr203 + expr204 + expr91 + (expr3 * 0.0 * momz_4) + (expr17 * 0.0 * momz_5) + expr92 +
    (expr3 * expr13 * momz_7) + (expr17 * expr13 * momz_8));
  double expr226 = (expr57 + expr206 + expr207 + expr94 + (expr3 * 0.0 * Bx_4) + (expr17 * 0.0 * Bx_5) + expr95 + (expr3
    * expr13 * Bx_7) + (expr17 * expr13 * Bx_8));
  double expr227 = (expr226 * expr226);
  double expr228 = (expr64 + expr210 + expr211 + expr98 + (expr3 * 0.0 * By_4) + (expr17 * 0.0 * By_5) + expr99 + (expr3
    * expr13 * By_7) + (expr17 * expr13 * By_8));
  double expr229 = (expr228 * expr228);
  double expr230 = (expr71 + expr214 + expr215 + expr102 + (expr3 * 0.0 * Bz_4) + (expr17 * 0.0 * Bz_5) + expr103 +
    (expr3 * expr13 * Bz_7) + (expr17 * expr13 * Bz_8));
  double expr231 = (0.5 * (expr227 + expr229 + (expr230 * expr230)));
  double expr232 = ((expr37 * (expr222 - ((0.5 * (expr221 + expr224 + ((expr225 * expr225) / expr220))) + expr231))) +
    expr231);
  double expr233 = ((expr221 + expr232) - expr227);
  double expr234 = (expr30 + expr192 + expr193 + expr108 + (expr3 * expr3 * rho_4) + (expr17 * expr3 * rho_5) + expr109
    + (expr3 * expr17 * rho_7) + (expr17 * expr17 * rho_8));
  double expr235 = ((expr29 * expr29) / expr234);
  double expr236 = (expr38 + expr196 + expr197 + expr112 + (expr3 * expr3 * energy_4) + (expr17 * expr3 * energy_5) +
    expr113 + (expr3 * expr17 * energy_7) + (expr17 * expr17 * energy_8));
  double expr237 = (expr44 + expr199 + expr200 + expr115 + (expr3 * expr3 * momy_4) + (expr17 * expr3 * momy_5) +
    expr116 + (expr3 * expr17 * momy_7) + (expr17 * expr17 * momy_8));
  double expr238 = ((expr237 * expr237) / expr234);
  double expr239 = (expr51 + expr203 + expr204 + expr119 + (expr3 * expr3 * momz_4) + (expr17 * expr3 * momz_5) +
    expr120 + (expr3 * expr17 * momz_7) + (expr17 * expr17 * momz_8));
  double expr240 = (expr57 + expr206 + expr207 + expr122 + (expr3 * expr3 * Bx_4) + (expr17 * expr3 * Bx_5) + expr123 +
    (expr3 * expr17 * Bx_7) + (expr17 * expr17 * Bx_8));
  double expr241 = (expr240 * expr240);
  double expr242 = (expr64 + expr210 + expr211 + expr126 + (expr3 * expr3 * By_4) + (expr17 * expr3 * By_5) + expr127 +
    (expr3 * expr17 * By_7) + (expr17 * expr17 * By_8));
  double expr243 = (expr242 * expr242);
  double expr244 = (expr71 + expr214 + expr215 + expr130 + (expr3 * expr3 * Bz_4) + (expr17 * expr3 * Bz_5) + expr131 +
    (expr3 * expr17 * Bz_7) + (expr17 * expr17 * Bz_8));
  double expr245 = (0.5 * (expr241 + expr243 + (expr244 * expr244)));
  double expr246 = ((expr37 * (expr236 - ((0.5 * (expr235 + expr238 + ((expr239 * expr239) / expr234))) + expr245))) +
    expr245);
  double expr247 = ((expr235 + expr246) - expr241);
  double expr248 = (((expr10 * expr49) / expr35) - (expr62 * expr69));
  double expr249 = (((expr15 * expr89) / expr82) - (expr96 * expr100));
  double expr250 = (((expr19 * expr117) / expr110) - (expr124 * expr128));
  double expr251 = (((expr22 * expr145) / expr138) - (expr152 * expr156));
  double expr252 = (((expr23 * expr167) / expr164) - (expr170 * expr172));
  double expr253 = (((expr24 * expr181) / expr178) - (expr184 * expr186));
  double expr254 = (((expr27 * expr201) / expr194) - (expr208 * expr212));
  double expr255 = (((expr28 * expr223) / expr220) - (expr226 * expr228));
  double expr256 = (((expr29 * expr237) / expr234) - (expr240 * expr242));
  double expr257 = (((expr10 * expr56) / expr35) - (expr62 * expr76));
  double expr258 = (((expr15 * expr93) / expr82) - (expr96 * expr104));
  double expr259 = (((expr19 * expr121) / expr110) - (expr124 * expr132));
  double expr260 = (((expr22 * expr149) / expr138) - (expr152 * expr160));
  double expr261 = (((expr23 * expr169) / expr164) - (expr170 * expr174));
  double expr262 = (((expr24 * expr183) / expr178) - (expr184 * expr188));
  double expr263 = (((expr27 * expr205) / expr194) - (expr208 * expr216));
  double expr264 = (((expr28 * expr225) / expr220) - (expr226 * expr230));
  double expr265 = (((expr29 * expr239) / expr234) - (expr240 * expr244));
  double expr266 = (1.0 * 1.0 * psi_0);
  double expr267 = (expr4 * 1.0 * psi_1);
  double expr268 = (expr6 * 1.0 * psi_2);
  double expr269 = (1.0 * expr4 * psi_3);
  double expr270 = (1.0 * expr6 * psi_6);
  double expr271 = (expr266 + expr267 + expr268 + expr269 + (expr4 * expr4 * psi_4) + (expr6 * expr4 * psi_5) + expr270
    + (expr4 * expr6 * psi_7) + (expr6 * expr6 * psi_8));
  double expr272 = (1.0 * 0.0 * psi_3);
  double expr273 = (1.0 * expr13 * psi_6);
  double expr274 = (expr266 + expr267 + expr268 + expr272 + (expr4 * 0.0 * psi_4) + (expr6 * 0.0 * psi_5) + expr273 +
    (expr4 * expr13 * psi_7) + (expr6 * expr13 * psi_8));
  double expr275 = (1.0 * expr3 * psi_3);
  double expr276 = (1.0 * expr17 * psi_6);
  double expr277 = (expr266 + expr267 + expr268 + expr275 + (expr4 * expr3 * psi_4) + (expr6 * expr3 * psi_5) + expr276
    + (expr4 * expr17 * psi_7) + (expr6 * expr17 * psi_8));
  double expr278 = (0.0 * 1.0 * psi_1);
  double expr279 = (expr13 * 1.0 * psi_2);
  double expr280 = (expr266 + expr278 + expr279 + expr269 + (0.0 * expr4 * psi_4) + (expr13 * expr4 * psi_5) + expr270 +
    (0.0 * expr6 * psi_7) + (expr13 * expr6 * psi_8));
  double expr281 = (expr266 + expr278 + expr279 + expr272 + (0.0 * 0.0 * psi_4) + (expr13 * 0.0 * psi_5) + expr273 +
    (0.0 * expr13 * psi_7) + (expr13 * expr13 * psi_8));
  double expr282 = (expr266 + expr278 + expr279 + expr275 + (0.0 * expr3 * psi_4) + (expr13 * expr3 * psi_5) + expr276 +
    (0.0 * expr17 * psi_7) + (expr13 * expr17 * psi_8));
  double expr283 = (expr3 * 1.0 * psi_1);
  double expr284 = (expr17 * 1.0 * psi_2);
  double expr285 = (expr266 + expr283 + expr284 + expr269 + (expr3 * expr4 * psi_4) + (expr17 * expr4 * psi_5) + expr270
    + (expr3 * expr6 * psi_7) + (expr17 * expr6 * psi_8));
  double expr286 = (expr266 + expr283 + expr284 + expr272 + (expr3 * 0.0 * psi_4) + (expr17 * 0.0 * psi_5) + expr273 +
    (expr3 * expr13 * psi_7) + (expr17 * expr13 * psi_8));
  double expr287 = (expr266 + expr283 + expr284 + expr275 + (expr3 * expr3 * psi_4) + (expr17 * expr3 * psi_5) + expr276
    + (expr3 * expr17 * psi_7) + (expr17 * expr17 * psi_8));
  double expr288 = ((expr1 * expr1 * 1.0 * 1.0 * expr271) + (expr1 * expr11 * 1.0 * 1.0 * expr274) + (expr1 * expr1 *
    1.0 * 1.0 * expr277) + (expr11 * expr1 * 1.0 * 1.0 * expr280) + (expr11 * expr11 * 1.0 * 1.0 * expr281) + (expr11 *
    expr1 * 1.0 * 1.0 * expr282) + (expr1 * expr1 * 1.0 * 1.0 * expr285) + (expr1 * expr11 * 1.0 * 1.0 * expr286) +
    (expr1 * expr1 * 1.0 * 1.0 * expr287));
  double expr289 = (expr10 / expr35);
  double expr290 = (expr69 * expr289);
  double expr291 = (expr49 / expr35);
  double expr292 = (expr62 * expr291);
  double expr293 = (expr290 - expr292);
  double expr294 = (expr15 / expr82);
  double expr295 = (expr100 * expr294);
  double expr296 = (expr89 / expr82);
  double expr297 = (expr96 * expr296);
  double expr298 = (expr295 - expr297);
  double expr299 = (expr19 / expr110);
  double expr300 = (expr128 * expr299);
  double expr301 = (expr117 / expr110);
  double expr302 = (expr124 * expr301);
  double expr303 = (expr300 - expr302);
  double expr304 = (expr22 / expr138);
  double expr305 = (expr156 * expr304);
  double expr306 = (expr145 / expr138);
  double expr307 = (expr152 * expr306);
  double expr308 = (expr305 - expr307);
  double expr309 = (expr23 / expr164);
  double expr310 = (expr172 * expr309);
  double expr311 = (expr167 / expr164);
  double expr312 = (expr170 * expr311);
  double expr313 = (expr310 - expr312);
  double expr314 = (expr24 / expr178);
  double expr315 = (expr186 * expr314);
  double expr316 = (expr181 / expr178);
  double expr317 = (expr184 * expr316);
  double expr318 = (expr315 - expr317);
  double expr319 = (expr27 / expr194);
  double expr320 = (expr212 * expr319);
  double expr321 = (expr201 / expr194);
  double expr322 = (expr208 * expr321);
  double expr323 = (expr320 - expr322);
  double expr324 = (expr28 / expr220);
  double expr325 = (expr228 * expr324);
  double expr326 = (expr223 / expr220);
  double expr327 = (expr226 * expr326);
  double expr328 = (expr325 - expr327);
  double expr329 = (expr29 / expr234);
  double expr330 = (expr242 * expr329);
  double expr331 = (expr237 / expr234);
  double expr332 = (expr240 * expr331);
  double expr333 = (expr330 - expr332);
  double expr334 = (expr56 / expr35);
  double expr335 = ((expr76 * expr289) - (expr62 * expr334));
  double expr336 = (expr93 / expr82);
  double expr337 = ((expr104 * expr294) - (expr96 * expr336));
  double expr338 = (expr121 / expr110);
  double expr339 = ((expr132 * expr299) - (expr124 * expr338));
  double expr340 = (expr149 / expr138);
  double expr341 = ((expr160 * expr304) - (expr152 * expr340));
  double expr342 = (expr169 / expr164);
  double expr343 = ((expr174 * expr309) - (expr170 * expr342));
  double expr344 = (expr183 / expr178);
  double expr345 = ((expr188 * expr314) - (expr184 * expr344));
  double expr346 = (expr205 / expr194);
  double expr347 = ((expr216 * expr319) - (expr208 * expr346));
  double expr348 = (expr225 / expr220);
  double expr349 = ((expr230 * expr324) - (expr226 * expr348));
  double expr350 = (expr239 / expr234);
  double expr351 = ((expr244 * expr329) - (expr240 * expr350));
  double expr352 = (expr43 + expr78);
  double expr353 = ((expr62 * expr289) + (expr69 * expr291) + (expr76 * expr334));
  double expr354 = ((expr352 * expr289) - (expr62 * expr353));
  double expr355 = (expr86 + expr106);
  double expr356 = ((expr96 * expr294) + (expr100 * expr296) + (expr104 * expr336));
  double expr357 = ((expr355 * expr294) - (expr96 * expr356));
  double expr358 = (expr114 + expr134);
  double expr359 = ((expr124 * expr299) + (expr128 * expr301) + (expr132 * expr338));
  double expr360 = ((expr358 * expr299) - (expr124 * expr359));
  double expr361 = (expr142 + expr162);
  double expr362 = ((expr152 * expr304) + (expr156 * expr306) + (expr160 * expr340));
  double expr363 = ((expr361 * expr304) - (expr152 * expr362));
  double expr364 = (expr166 + expr176);
  double expr365 = ((expr170 * expr309) + (expr172 * expr311) + (expr174 * expr342));
  double expr366 = ((expr364 * expr309) - (expr170 * expr365));
  double expr367 = (expr180 + expr190);
  double expr368 = ((expr184 * expr314) + (expr186 * expr316) + (expr188 * expr344));
  double expr369 = ((expr367 * expr314) - (expr184 * expr368));
  double expr370 = (expr198 + expr218);
  double expr371 = ((expr208 * expr319) + (expr212 * expr321) + (expr216 * expr346));
  double expr372 = ((expr370 * expr319) - (expr208 * expr371));
  double expr373 = (expr222 + expr232);
  double expr374 = ((expr226 * expr324) + (expr228 * expr326) + (expr230 * expr348));
  double expr375 = ((expr373 * expr324) - (expr226 * expr374));
  double expr376 = (expr236 + expr246);
  double expr377 = ((expr240 * expr329) + (expr242 * expr331) + (expr244 * expr350));
  double expr378 = ((expr376 * expr329) - (expr240 * expr377));
  double expr379 = (ch * ch);
  double expr380 = (expr379 * expr62);
  double expr381 = (expr379 * expr96);
  double expr382 = (expr379 * expr124);
  double expr383 = (expr379 * expr152);
  double expr384 = (expr379 * expr170);
  double expr385 = (expr379 * expr184);
  double expr386 = (expr379 * expr208);
  double expr387 = (expr379 * expr226);
  double expr388 = (expr379 * expr240);
  double expr389 = (3.0 * expr4);
  double expr390 = (3.0 * expr3);
  double expr391 = (expr1 * expr1 * expr389 * 1.0 * expr271);
  double expr392 = (expr1 * expr1 * expr390 * 1.0 * expr287);
  double expr393 = (expr1 * expr1 * 1.0 * expr4 * expr271);
  double expr394 = (expr1 * expr1 * 1.0 * expr3 * expr287);
  double expr395 = (expr1 * expr1 * expr389 * expr4 * expr271);
  double expr396 = (expr1 * expr1 * expr390 * expr3 * expr287);
  double expr397 = (expr1 * expr1 * 1.0 * expr6 * expr271);
  double expr398 = (expr11 * expr11 * 1.0 * expr13 * expr281);
  double expr399 = (expr1 * expr1 * 1.0 * expr17 * expr287);
  double expr400 = (expr1 * expr1 * expr389 * expr6 * expr271);
  double expr401 = (expr1 * expr1 * expr390 * expr17 * expr287);
  double expr402 = (((expr49 * expr10) / expr35) - (expr69 * expr62));
  double expr403 = (((expr89 * expr15) / expr82) - (expr100 * expr96));
  double expr404 = (((expr117 * expr19) / expr110) - (expr128 * expr124));
  double expr405 = (((expr145 * expr22) / expr138) - (expr156 * expr152));
  double expr406 = (((expr167 * expr23) / expr164) - (expr172 * expr170));
  double expr407 = (((expr181 * expr24) / expr178) - (expr186 * expr184));
  double expr408 = (((expr201 * expr27) / expr194) - (expr212 * expr208));
  double expr409 = (((expr223 * expr28) / expr220) - (expr228 * expr226));
  double expr410 = (((expr237 * expr29) / expr234) - (expr242 * expr240));
  double expr411 = ((expr50 + expr78) - expr70);
  double expr412 = ((expr90 + expr106) - expr101);
  double expr413 = ((expr118 + expr134) - expr129);
  double expr414 = ((expr146 + expr162) - expr157);
  double expr415 = ((expr168 + expr176) - expr173);
  double expr416 = ((expr182 + expr190) - expr187);
  double expr417 = ((expr202 + expr218) - expr213);
  double expr418 = ((expr224 + expr232) - expr229);
  double expr419 = ((expr238 + expr246) - expr243);
  double expr420 = (((expr49 * expr56) / expr35) - (expr69 * expr76));
  double expr421 = (((expr89 * expr93) / expr82) - (expr100 * expr104));
  double expr422 = (((expr117 * expr121) / expr110) - (expr128 * expr132));
  double expr423 = (((expr145 * expr149) / expr138) - (expr156 * expr160));
  double expr424 = (((expr167 * expr169) / expr164) - (expr172 * expr174));
  double expr425 = (((expr181 * expr183) / expr178) - (expr186 * expr188));
  double expr426 = (((expr201 * expr205) / expr194) - (expr212 * expr216));
  double expr427 = (((expr223 * expr225) / expr220) - (expr228 * expr230));
  double expr428 = (((expr237 * expr239) / expr234) - (expr242 * expr244));
  double expr429 = (expr292 - expr290);
  double expr430 = (expr297 - expr295);
  double expr431 = (expr302 - expr300);
  double expr432 = (expr307 - expr305);
  double expr433 = (expr312 - expr310);
  double expr434 = (expr317 - expr315);
  double expr435 = (expr322 - expr320);
  double expr436 = (expr327 - expr325);
  double expr437 = (expr332 - expr330);
  double expr438 = ((expr76 * expr291) - (expr69 * expr334));
  double expr439 = ((expr104 * expr296) - (expr100 * expr336));
  double expr440 = ((expr132 * expr301) - (expr128 * expr338));
  double expr441 = ((expr160 * expr306) - (expr156 * expr340));
  double expr442 = ((expr174 * expr311) - (expr172 * expr342));
  double expr443 = ((expr188 * expr316) - (expr186 * expr344));
  double expr444 = ((expr216 * expr321) - (expr212 * expr346));
  double expr445 = ((expr230 * expr326) - (expr228 * expr348));
  double expr446 = ((expr244 * expr331) - (expr242 * expr350));
  double expr447 = ((expr352 * expr291) - (expr69 * expr353));
  double expr448 = ((expr355 * expr296) - (expr100 * expr356));
  double expr449 = ((expr358 * expr301) - (expr128 * expr359));
  double expr450 = ((expr361 * expr306) - (expr156 * expr362));
  double expr451 = ((expr364 * expr311) - (expr172 * expr365));
  double expr452 = ((expr367 * expr316) - (expr186 * expr368));
  double expr453 = ((expr370 * expr321) - (expr212 * expr371));
  double expr454 = ((expr373 * expr326) - (expr228 * expr374));
  double expr455 = ((expr376 * expr331) - (expr242 * expr377));
  double expr456 = (expr379 * expr69);
  double expr457 = (expr379 * expr100);
  double expr458 = (expr379 * expr128);
  double expr459 = (expr379 * expr156);
  double expr460 = (expr379 * expr172);
  double expr461 = (expr379 * expr186);
  double expr462 = (expr379 * expr212);
  double expr463 = (expr379 * expr228);
  double expr464 = (expr379 * expr242);

  volume_integral->dg_volume_integral_rho_0 = 0.0;
  volume_integral->dg_volume_integral_rho_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr10) + (expr1 * expr11 * 1.0 * 1.0 *
    expr15) + (expr1 * expr1 * 1.0 * 1.0 * expr19) + (expr11 * expr1 * 1.0 * 1.0 * expr22) + (expr11 * expr11 * 1.0 *
    1.0 * expr23) + (expr11 * expr1 * 1.0 * 1.0 * expr24) + (expr1 * expr1 * 1.0 * 1.0 * expr27) + (expr1 * expr11 * 1.0
    * 1.0 * expr28) + (expr1 * expr1 * 1.0 * 1.0 * expr29));
  volume_integral->dg_volume_integral_rho_2 = ((expr1 * expr1 * expr389 * 1.0 * expr10) + (expr1 * expr11 * expr389 *
    1.0 * expr15) + (expr1 * expr1 * expr389 * 1.0 * expr19) + (expr1 * expr1 * expr390 * 1.0 * expr27) + (expr1 *
    expr11 * expr390 * 1.0 * expr28) + (expr1 * expr1 * expr390 * 1.0 * expr29));
  volume_integral->dg_volume_integral_rho_3 = 0.0;
  volume_integral->dg_volume_integral_rho_4 = ((expr1 * expr1 * 1.0 * expr4 * expr10) + (expr1 * expr1 * 1.0 * expr3 *
    expr19) + (expr11 * expr1 * 1.0 * expr4 * expr22) + (expr11 * expr1 * 1.0 * expr3 * expr24) + (expr1 * expr1 * 1.0 *
    expr4 * expr27) + (expr1 * expr1 * 1.0 * expr3 * expr29));
  volume_integral->dg_volume_integral_rho_5 = ((expr1 * expr1 * expr389 * expr4 * expr10) + (expr1 * expr1 * expr389 *
    expr3 * expr19) + (expr1 * expr1 * expr390 * expr4 * expr27) + (expr1 * expr1 * expr390 * expr3 * expr29));
  volume_integral->dg_volume_integral_rho_6 = 0.0;
  volume_integral->dg_volume_integral_rho_7 = ((expr1 * expr1 * 1.0 * expr6 * expr10) + (expr1 * expr11 * 1.0 * expr13 *
    expr15) + (expr1 * expr1 * 1.0 * expr17 * expr19) + (expr11 * expr1 * 1.0 * expr6 * expr22) + (expr11 * expr11 * 1.0
    * expr13 * expr23) + (expr11 * expr1 * 1.0 * expr17 * expr24) + (expr1 * expr1 * 1.0 * expr6 * expr27) + (expr1 *
    expr11 * 1.0 * expr13 * expr28) + (expr1 * expr1 * 1.0 * expr17 * expr29));
  volume_integral->dg_volume_integral_rho_8 = ((expr1 * expr1 * expr389 * expr6 * expr10) + (expr1 * expr11 * expr389 *
    expr13 * expr15) + (expr1 * expr1 * expr389 * expr17 * expr19) + (expr1 * expr1 * expr390 * expr6 * expr27) + (expr1
    * expr11 * expr390 * expr13 * expr28) + (expr1 * expr1 * expr390 * expr17 * expr29));

  volume_integral->dg_volume_integral_momx_0 = 0.0;
  volume_integral->dg_volume_integral_momx_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr79) + (expr1 * expr11 * 1.0 * 1.0 *
    expr107) + (expr1 * expr1 * 1.0 * 1.0 * expr135) + (expr11 * expr1 * 1.0 * 1.0 * expr163) + (expr11 * expr11 * 1.0 *
    1.0 * expr177) + (expr11 * expr1 * 1.0 * 1.0 * expr191) + (expr1 * expr1 * 1.0 * 1.0 * expr219) + (expr1 * expr11 *
    1.0 * 1.0 * expr233) + (expr1 * expr1 * 1.0 * 1.0 * expr247));
  volume_integral->dg_volume_integral_momx_2 = ((expr1 * expr1 * expr389 * 1.0 * expr79) + (expr1 * expr11 * expr389 *
    1.0 * expr107) + (expr1 * expr1 * expr389 * 1.0 * expr135) + (expr1 * expr1 * expr390 * 1.0 * expr219) + (expr1 *
    expr11 * expr390 * 1.0 * expr233) + (expr1 * expr1 * expr390 * 1.0 * expr247));
  volume_integral->dg_volume_integral_momx_3 = 0.0;
  volume_integral->dg_volume_integral_momx_4 = ((expr1 * expr1 * 1.0 * expr4 * expr79) + (expr1 * expr1 * 1.0 * expr3 *
    expr135) + (expr11 * expr1 * 1.0 * expr4 * expr163) + (expr11 * expr1 * 1.0 * expr3 * expr191) + (expr1 * expr1 *
    1.0 * expr4 * expr219) + (expr1 * expr1 * 1.0 * expr3 * expr247));
  volume_integral->dg_volume_integral_momx_5 = ((expr1 * expr1 * expr389 * expr4 * expr79) + (expr1 * expr1 * expr389 *
    expr3 * expr135) + (expr1 * expr1 * expr390 * expr4 * expr219) + (expr1 * expr1 * expr390 * expr3 * expr247));
  volume_integral->dg_volume_integral_momx_6 = 0.0;
  volume_integral->dg_volume_integral_momx_7 = ((expr1 * expr1 * 1.0 * expr6 * expr79) + (expr1 * expr11 * 1.0 * expr13
    * expr107) + (expr1 * expr1 * 1.0 * expr17 * expr135) + (expr11 * expr1 * 1.0 * expr6 * expr163) + (expr11 * expr11
    * 1.0 * expr13 * expr177) + (expr11 * expr1 * 1.0 * expr17 * expr191) + (expr1 * expr1 * 1.0 * expr6 * expr219) +
    (expr1 * expr11 * 1.0 * expr13 * expr233) + (expr1 * expr1 * 1.0 * expr17 * expr247));
  volume_integral->dg_volume_integral_momx_8 = ((expr1 * expr1 * expr389 * expr6 * expr79) + (expr1 * expr11 * expr389 *
    expr13 * expr107) + (expr1 * expr1 * expr389 * expr17 * expr135) + (expr1 * expr1 * expr390 * expr6 * expr219) +
    (expr1 * expr11 * expr390 * expr13 * expr233) + (expr1 * expr1 * expr390 * expr17 * expr247));

  volume_integral->dg_volume_integral_momy_0 = 0.0;
  volume_integral->dg_volume_integral_momy_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr248) + (expr1 * expr11 * 1.0 * 1.0 *
    expr249) + (expr1 * expr1 * 1.0 * 1.0 * expr250) + (expr11 * expr1 * 1.0 * 1.0 * expr251) + (expr11 * expr11 * 1.0 *
    1.0 * expr252) + (expr11 * expr1 * 1.0 * 1.0 * expr253) + (expr1 * expr1 * 1.0 * 1.0 * expr254) + (expr1 * expr11 *
    1.0 * 1.0 * expr255) + (expr1 * expr1 * 1.0 * 1.0 * expr256));
  volume_integral->dg_volume_integral_momy_2 = ((expr1 * expr1 * expr389 * 1.0 * expr248) + (expr1 * expr11 * expr389 *
    1.0 * expr249) + (expr1 * expr1 * expr389 * 1.0 * expr250) + (expr1 * expr1 * expr390 * 1.0 * expr254) + (expr1 *
    expr11 * expr390 * 1.0 * expr255) + (expr1 * expr1 * expr390 * 1.0 * expr256));
  volume_integral->dg_volume_integral_momy_3 = 0.0;
  volume_integral->dg_volume_integral_momy_4 = ((expr1 * expr1 * 1.0 * expr4 * expr248) + (expr1 * expr1 * 1.0 * expr3 *
    expr250) + (expr11 * expr1 * 1.0 * expr4 * expr251) + (expr11 * expr1 * 1.0 * expr3 * expr253) + (expr1 * expr1 *
    1.0 * expr4 * expr254) + (expr1 * expr1 * 1.0 * expr3 * expr256));
  volume_integral->dg_volume_integral_momy_5 = ((expr1 * expr1 * expr389 * expr4 * expr248) + (expr1 * expr1 * expr389 *
    expr3 * expr250) + (expr1 * expr1 * expr390 * expr4 * expr254) + (expr1 * expr1 * expr390 * expr3 * expr256));
  volume_integral->dg_volume_integral_momy_6 = 0.0;
  volume_integral->dg_volume_integral_momy_7 = ((expr1 * expr1 * 1.0 * expr6 * expr248) + (expr1 * expr11 * 1.0 * expr13
    * expr249) + (expr1 * expr1 * 1.0 * expr17 * expr250) + (expr11 * expr1 * 1.0 * expr6 * expr251) + (expr11 * expr11
    * 1.0 * expr13 * expr252) + (expr11 * expr1 * 1.0 * expr17 * expr253) + (expr1 * expr1 * 1.0 * expr6 * expr254) +
    (expr1 * expr11 * 1.0 * expr13 * expr255) + (expr1 * expr1 * 1.0 * expr17 * expr256));
  volume_integral->dg_volume_integral_momy_8 = ((expr1 * expr1 * expr389 * expr6 * expr248) + (expr1 * expr11 * expr389
    * expr13 * expr249) + (expr1 * expr1 * expr389 * expr17 * expr250) + (expr1 * expr1 * expr390 * expr6 * expr254) +
    (expr1 * expr11 * expr390 * expr13 * expr255) + (expr1 * expr1 * expr390 * expr17 * expr256));

  volume_integral->dg_volume_integral_momz_0 = 0.0;
  volume_integral->dg_volume_integral_momz_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr257) + (expr1 * expr11 * 1.0 * 1.0 *
    expr258) + (expr1 * expr1 * 1.0 * 1.0 * expr259) + (expr11 * expr1 * 1.0 * 1.0 * expr260) + (expr11 * expr11 * 1.0 *
    1.0 * expr261) + (expr11 * expr1 * 1.0 * 1.0 * expr262) + (expr1 * expr1 * 1.0 * 1.0 * expr263) + (expr1 * expr11 *
    1.0 * 1.0 * expr264) + (expr1 * expr1 * 1.0 * 1.0 * expr265));
  volume_integral->dg_volume_integral_momz_2 = ((expr1 * expr1 * expr389 * 1.0 * expr257) + (expr1 * expr11 * expr389 *
    1.0 * expr258) + (expr1 * expr1 * expr389 * 1.0 * expr259) + (expr1 * expr1 * expr390 * 1.0 * expr263) + (expr1 *
    expr11 * expr390 * 1.0 * expr264) + (expr1 * expr1 * expr390 * 1.0 * expr265));
  volume_integral->dg_volume_integral_momz_3 = 0.0;
  volume_integral->dg_volume_integral_momz_4 = ((expr1 * expr1 * 1.0 * expr4 * expr257) + (expr1 * expr1 * 1.0 * expr3 *
    expr259) + (expr11 * expr1 * 1.0 * expr4 * expr260) + (expr11 * expr1 * 1.0 * expr3 * expr262) + (expr1 * expr1 *
    1.0 * expr4 * expr263) + (expr1 * expr1 * 1.0 * expr3 * expr265));
  volume_integral->dg_volume_integral_momz_5 = ((expr1 * expr1 * expr389 * expr4 * expr257) + (expr1 * expr1 * expr389 *
    expr3 * expr259) + (expr1 * expr1 * expr390 * expr4 * expr263) + (expr1 * expr1 * expr390 * expr3 * expr265));
  volume_integral->dg_volume_integral_momz_6 = 0.0;
  volume_integral->dg_volume_integral_momz_7 = ((expr1 * expr1 * 1.0 * expr6 * expr257) + (expr1 * expr11 * 1.0 * expr13
    * expr258) + (expr1 * expr1 * 1.0 * expr17 * expr259) + (expr11 * expr1 * 1.0 * expr6 * expr260) + (expr11 * expr11
    * 1.0 * expr13 * expr261) + (expr11 * expr1 * 1.0 * expr17 * expr262) + (expr1 * expr1 * 1.0 * expr6 * expr263) +
    (expr1 * expr11 * 1.0 * expr13 * expr264) + (expr1 * expr1 * 1.0 * expr17 * expr265));
  volume_integral->dg_volume_integral_momz_8 = ((expr1 * expr1 * expr389 * expr6 * expr257) + (expr1 * expr11 * expr389
    * expr13 * expr258) + (expr1 * expr1 * expr389 * expr17 * expr259) + (expr1 * expr1 * expr390 * expr6 * expr263) +
    (expr1 * expr11 * expr390 * expr13 * expr264) + (expr1 * expr1 * expr390 * expr17 * expr265));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = expr288;
  volume_integral->dg_volume_integral_Bx_2 = (expr391 + (expr1 * expr11 * expr389 * 1.0 * expr274) + (expr1 * expr1 *
    expr389 * 1.0 * expr277) + (expr1 * expr1 * expr390 * 1.0 * expr285) + (expr1 * expr11 * expr390 * 1.0 * expr286) +
    expr392);
  volume_integral->dg_volume_integral_Bx_3 = 0.0;
  volume_integral->dg_volume_integral_Bx_4 = (expr393 + (expr1 * expr1 * 1.0 * expr3 * expr277) + (expr11 * expr1 * 1.0
    * expr4 * expr280) + (expr11 * expr1 * 1.0 * expr3 * expr282) + (expr1 * expr1 * 1.0 * expr4 * expr285) + expr394);
  volume_integral->dg_volume_integral_Bx_5 = (expr395 + (expr1 * expr1 * expr389 * expr3 * expr277) + (expr1 * expr1 *
    expr390 * expr4 * expr285) + expr396);
  volume_integral->dg_volume_integral_Bx_6 = 0.0;
  volume_integral->dg_volume_integral_Bx_7 = (expr397 + (expr1 * expr11 * 1.0 * expr13 * expr274) + (expr1 * expr1 * 1.0
    * expr17 * expr277) + (expr11 * expr1 * 1.0 * expr6 * expr280) + expr398 + (expr11 * expr1 * 1.0 * expr17 * expr282)
    + (expr1 * expr1 * 1.0 * expr6 * expr285) + (expr1 * expr11 * 1.0 * expr13 * expr286) + expr399);
  volume_integral->dg_volume_integral_Bx_8 = (expr400 + (expr1 * expr11 * expr389 * expr13 * expr274) + (expr1 * expr1 *
    expr389 * expr17 * expr277) + (expr1 * expr1 * expr390 * expr6 * expr285) + (expr1 * expr11 * expr390 * expr13 *
    expr286) + expr401);

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr293) + (expr1 * expr11 * 1.0 * 1.0 *
    expr298) + (expr1 * expr1 * 1.0 * 1.0 * expr303) + (expr11 * expr1 * 1.0 * 1.0 * expr308) + (expr11 * expr11 * 1.0 *
    1.0 * expr313) + (expr11 * expr1 * 1.0 * 1.0 * expr318) + (expr1 * expr1 * 1.0 * 1.0 * expr323) + (expr1 * expr11 *
    1.0 * 1.0 * expr328) + (expr1 * expr1 * 1.0 * 1.0 * expr333));
  volume_integral->dg_volume_integral_By_2 = ((expr1 * expr1 * expr389 * 1.0 * expr293) + (expr1 * expr11 * expr389 *
    1.0 * expr298) + (expr1 * expr1 * expr389 * 1.0 * expr303) + (expr1 * expr1 * expr390 * 1.0 * expr323) + (expr1 *
    expr11 * expr390 * 1.0 * expr328) + (expr1 * expr1 * expr390 * 1.0 * expr333));
  volume_integral->dg_volume_integral_By_3 = 0.0;
  volume_integral->dg_volume_integral_By_4 = ((expr1 * expr1 * 1.0 * expr4 * expr293) + (expr1 * expr1 * 1.0 * expr3 *
    expr303) + (expr11 * expr1 * 1.0 * expr4 * expr308) + (expr11 * expr1 * 1.0 * expr3 * expr318) + (expr1 * expr1 *
    1.0 * expr4 * expr323) + (expr1 * expr1 * 1.0 * expr3 * expr333));
  volume_integral->dg_volume_integral_By_5 = ((expr1 * expr1 * expr389 * expr4 * expr293) + (expr1 * expr1 * expr389 *
    expr3 * expr303) + (expr1 * expr1 * expr390 * expr4 * expr323) + (expr1 * expr1 * expr390 * expr3 * expr333));
  volume_integral->dg_volume_integral_By_6 = 0.0;
  volume_integral->dg_volume_integral_By_7 = ((expr1 * expr1 * 1.0 * expr6 * expr293) + (expr1 * expr11 * 1.0 * expr13 *
    expr298) + (expr1 * expr1 * 1.0 * expr17 * expr303) + (expr11 * expr1 * 1.0 * expr6 * expr308) + (expr11 * expr11 *
    1.0 * expr13 * expr313) + (expr11 * expr1 * 1.0 * expr17 * expr318) + (expr1 * expr1 * 1.0 * expr6 * expr323) +
    (expr1 * expr11 * 1.0 * expr13 * expr328) + (expr1 * expr1 * 1.0 * expr17 * expr333));
  volume_integral->dg_volume_integral_By_8 = ((expr1 * expr1 * expr389 * expr6 * expr293) + (expr1 * expr11 * expr389 *
    expr13 * expr298) + (expr1 * expr1 * expr389 * expr17 * expr303) + (expr1 * expr1 * expr390 * expr6 * expr323) +
    (expr1 * expr11 * expr390 * expr13 * expr328) + (expr1 * expr1 * expr390 * expr17 * expr333));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr335) + (expr1 * expr11 * 1.0 * 1.0 *
    expr337) + (expr1 * expr1 * 1.0 * 1.0 * expr339) + (expr11 * expr1 * 1.0 * 1.0 * expr341) + (expr11 * expr11 * 1.0 *
    1.0 * expr343) + (expr11 * expr1 * 1.0 * 1.0 * expr345) + (expr1 * expr1 * 1.0 * 1.0 * expr347) + (expr1 * expr11 *
    1.0 * 1.0 * expr349) + (expr1 * expr1 * 1.0 * 1.0 * expr351));
  volume_integral->dg_volume_integral_Bz_2 = ((expr1 * expr1 * expr389 * 1.0 * expr335) + (expr1 * expr11 * expr389 *
    1.0 * expr337) + (expr1 * expr1 * expr389 * 1.0 * expr339) + (expr1 * expr1 * expr390 * 1.0 * expr347) + (expr1 *
    expr11 * expr390 * 1.0 * expr349) + (expr1 * expr1 * expr390 * 1.0 * expr351));
  volume_integral->dg_volume_integral_Bz_3 = 0.0;
  volume_integral->dg_volume_integral_Bz_4 = ((expr1 * expr1 * 1.0 * expr4 * expr335) + (expr1 * expr1 * 1.0 * expr3 *
    expr339) + (expr11 * expr1 * 1.0 * expr4 * expr341) + (expr11 * expr1 * 1.0 * expr3 * expr345) + (expr1 * expr1 *
    1.0 * expr4 * expr347) + (expr1 * expr1 * 1.0 * expr3 * expr351));
  volume_integral->dg_volume_integral_Bz_5 = ((expr1 * expr1 * expr389 * expr4 * expr335) + (expr1 * expr1 * expr389 *
    expr3 * expr339) + (expr1 * expr1 * expr390 * expr4 * expr347) + (expr1 * expr1 * expr390 * expr3 * expr351));
  volume_integral->dg_volume_integral_Bz_6 = 0.0;
  volume_integral->dg_volume_integral_Bz_7 = ((expr1 * expr1 * 1.0 * expr6 * expr335) + (expr1 * expr11 * 1.0 * expr13 *
    expr337) + (expr1 * expr1 * 1.0 * expr17 * expr339) + (expr11 * expr1 * 1.0 * expr6 * expr341) + (expr11 * expr11 *
    1.0 * expr13 * expr343) + (expr11 * expr1 * 1.0 * expr17 * expr345) + (expr1 * expr1 * 1.0 * expr6 * expr347) +
    (expr1 * expr11 * 1.0 * expr13 * expr349) + (expr1 * expr1 * 1.0 * expr17 * expr351));
  volume_integral->dg_volume_integral_Bz_8 = ((expr1 * expr1 * expr389 * expr6 * expr335) + (expr1 * expr11 * expr389 *
    expr13 * expr337) + (expr1 * expr1 * expr389 * expr17 * expr339) + (expr1 * expr1 * expr390 * expr6 * expr347) +
    (expr1 * expr11 * expr390 * expr13 * expr349) + (expr1 * expr1 * expr390 * expr17 * expr351));

  volume_integral->dg_volume_integral_energy_0 = 0.0;
  volume_integral->dg_volume_integral_energy_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr354) + (expr1 * expr11 * 1.0 * 1.0 *
    expr357) + (expr1 * expr1 * 1.0 * 1.0 * expr360) + (expr11 * expr1 * 1.0 * 1.0 * expr363) + (expr11 * expr11 * 1.0 *
    1.0 * expr366) + (expr11 * expr1 * 1.0 * 1.0 * expr369) + (expr1 * expr1 * 1.0 * 1.0 * expr372) + (expr1 * expr11 *
    1.0 * 1.0 * expr375) + (expr1 * expr1 * 1.0 * 1.0 * expr378));
  volume_integral->dg_volume_integral_energy_2 = ((expr1 * expr1 * expr389 * 1.0 * expr354) + (expr1 * expr11 * expr389
    * 1.0 * expr357) + (expr1 * expr1 * expr389 * 1.0 * expr360) + (expr1 * expr1 * expr390 * 1.0 * expr372) + (expr1 *
    expr11 * expr390 * 1.0 * expr375) + (expr1 * expr1 * expr390 * 1.0 * expr378));
  volume_integral->dg_volume_integral_energy_3 = 0.0;
  volume_integral->dg_volume_integral_energy_4 = ((expr1 * expr1 * 1.0 * expr4 * expr354) + (expr1 * expr1 * 1.0 * expr3
    * expr360) + (expr11 * expr1 * 1.0 * expr4 * expr363) + (expr11 * expr1 * 1.0 * expr3 * expr369) + (expr1 * expr1 *
    1.0 * expr4 * expr372) + (expr1 * expr1 * 1.0 * expr3 * expr378));
  volume_integral->dg_volume_integral_energy_5 = ((expr1 * expr1 * expr389 * expr4 * expr354) + (expr1 * expr1 * expr389
    * expr3 * expr360) + (expr1 * expr1 * expr390 * expr4 * expr372) + (expr1 * expr1 * expr390 * expr3 * expr378));
  volume_integral->dg_volume_integral_energy_6 = 0.0;
  volume_integral->dg_volume_integral_energy_7 = ((expr1 * expr1 * 1.0 * expr6 * expr354) + (expr1 * expr11 * 1.0 *
    expr13 * expr357) + (expr1 * expr1 * 1.0 * expr17 * expr360) + (expr11 * expr1 * 1.0 * expr6 * expr363) + (expr11 *
    expr11 * 1.0 * expr13 * expr366) + (expr11 * expr1 * 1.0 * expr17 * expr369) + (expr1 * expr1 * 1.0 * expr6 *
    expr372) + (expr1 * expr11 * 1.0 * expr13 * expr375) + (expr1 * expr1 * 1.0 * expr17 * expr378));
  volume_integral->dg_volume_integral_energy_8 = ((expr1 * expr1 * expr389 * expr6 * expr354) + (expr1 * expr11 *
    expr389 * expr13 * expr357) + (expr1 * expr1 * expr389 * expr17 * expr360) + (expr1 * expr1 * expr390 * expr6 *
    expr372) + (expr1 * expr11 * expr390 * expr13 * expr375) + (expr1 * expr1 * expr390 * expr17 * expr378));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = ((expr1 * expr1 * 1.0 * 1.0 * expr380) + (expr1 * expr11 * 1.0 * 1.0 *
    expr381) + (expr1 * expr1 * 1.0 * 1.0 * expr382) + (expr11 * expr1 * 1.0 * 1.0 * expr383) + (expr11 * expr11 * 1.0 *
    1.0 * expr384) + (expr11 * expr1 * 1.0 * 1.0 * expr385) + (expr1 * expr1 * 1.0 * 1.0 * expr386) + (expr1 * expr11 *
    1.0 * 1.0 * expr387) + (expr1 * expr1 * 1.0 * 1.0 * expr388));
  volume_integral->dg_volume_integral_psi_2 = ((expr1 * expr1 * expr389 * 1.0 * expr380) + (expr1 * expr11 * expr389 *
    1.0 * expr381) + (expr1 * expr1 * expr389 * 1.0 * expr382) + (expr1 * expr1 * expr390 * 1.0 * expr386) + (expr1 *
    expr11 * expr390 * 1.0 * expr387) + (expr1 * expr1 * expr390 * 1.0 * expr388));
  volume_integral->dg_volume_integral_psi_3 = 0.0;
  volume_integral->dg_volume_integral_psi_4 = ((expr1 * expr1 * 1.0 * expr4 * expr380) + (expr1 * expr1 * 1.0 * expr3 *
    expr382) + (expr11 * expr1 * 1.0 * expr4 * expr383) + (expr11 * expr1 * 1.0 * expr3 * expr385) + (expr1 * expr1 *
    1.0 * expr4 * expr386) + (expr1 * expr1 * 1.0 * expr3 * expr388));
  volume_integral->dg_volume_integral_psi_5 = ((expr1 * expr1 * expr389 * expr4 * expr380) + (expr1 * expr1 * expr389 *
    expr3 * expr382) + (expr1 * expr1 * expr390 * expr4 * expr386) + (expr1 * expr1 * expr390 * expr3 * expr388));
  volume_integral->dg_volume_integral_psi_6 = 0.0;
  volume_integral->dg_volume_integral_psi_7 = ((expr1 * expr1 * 1.0 * expr6 * expr380) + (expr1 * expr11 * 1.0 * expr13
    * expr381) + (expr1 * expr1 * 1.0 * expr17 * expr382) + (expr11 * expr1 * 1.0 * expr6 * expr383) + (expr11 * expr11
    * 1.0 * expr13 * expr384) + (expr11 * expr1 * 1.0 * expr17 * expr385) + (expr1 * expr1 * 1.0 * expr6 * expr386) +
    (expr1 * expr11 * 1.0 * expr13 * expr387) + (expr1 * expr1 * 1.0 * expr17 * expr388));
  volume_integral->dg_volume_integral_psi_8 = ((expr1 * expr1 * expr389 * expr6 * expr380) + (expr1 * expr11 * expr389 *
    expr13 * expr381) + (expr1 * expr1 * expr389 * expr17 * expr382) + (expr1 * expr1 * expr390 * expr6 * expr386) +
    (expr1 * expr11 * expr390 * expr13 * expr387) + (expr1 * expr1 * expr390 * expr17 * expr388));
}

static inline void
hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_y_volume_integral(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
  const hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state, hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_volume_integral *volume_integral)
{
  double x = C->x;
  double y = C->y;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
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
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double psi_4 = dg_state->dg_state_psi_4;
  double psi_5 = dg_state->dg_state_psi_5;
  double psi_6 = dg_state->dg_state_psi_6;
  double psi_7 = dg_state->dg_state_psi_7;
  double psi_8 = dg_state->dg_state_psi_8;
  double expr1 = (5.0 / 9.0);
  double expr2 = (1.0 * 1.0 * momx_0);
  double expr3 = sqrt((3.0 / 5.0));
  double expr4 = -(expr3);
  double expr5 = (expr4 * 1.0 * momx_1);
  double expr6 = (0.5 * ((3.0 * expr4 * expr4) - 1.0));
  double expr7 = (expr6 * 1.0 * momx_2);
  double expr8 = (1.0 * expr4 * momx_3);
  double expr9 = (1.0 * expr6 * momx_6);
  double expr10 = (expr2 + expr5 + expr7 + expr8 + (expr4 * expr4 * momx_4) + (expr6 * expr4 * momx_5) + expr9 + (expr4
    * expr6 * momx_7) + (expr6 * expr6 * momx_8));
  double expr11 = (8.0 / 9.0);
  double expr12 = (1.0 * 0.0 * momx_3);
  double expr13 = (0.5 * ((3.0 * 0.0 * 0.0) - 1.0));
  double expr14 = (1.0 * expr13 * momx_6);
  double expr15 = (expr2 + expr5 + expr7 + expr12 + (expr4 * 0.0 * momx_4) + (expr6 * 0.0 * momx_5) + expr14 + (expr4 *
    expr13 * momx_7) + (expr6 * expr13 * momx_8));
  double expr16 = (1.0 * expr3 * momx_3);
  double expr17 = (0.5 * ((3.0 * expr3 * expr3) - 1.0));
  double expr18 = (1.0 * expr17 * momx_6);
  double expr19 = (expr2 + expr5 + expr7 + expr16 + (expr4 * expr3 * momx_4) + (expr6 * expr3 * momx_5) + expr18 +
    (expr4 * expr17 * momx_7) + (expr6 * expr17 * momx_8));
  double expr20 = (0.0 * 1.0 * momx_1);
  double expr21 = (expr13 * 1.0 * momx_2);
  double expr22 = (expr2 + expr20 + expr21 + expr8 + (0.0 * expr4 * momx_4) + (expr13 * expr4 * momx_5) + expr9 + (0.0 *
    expr6 * momx_7) + (expr13 * expr6 * momx_8));
  double expr23 = (expr2 + expr20 + expr21 + expr12 + (0.0 * 0.0 * momx_4) + (expr13 * 0.0 * momx_5) + expr14 + (0.0 *
    expr13 * momx_7) + (expr13 * expr13 * momx_8));
  double expr24 = (expr2 + expr20 + expr21 + expr16 + (0.0 * expr3 * momx_4) + (expr13 * expr3 * momx_5) + expr18 + (0.0
    * expr17 * momx_7) + (expr13 * expr17 * momx_8));
  double expr25 = (expr3 * 1.0 * momx_1);
  double expr26 = (expr17 * 1.0 * momx_2);
  double expr27 = (expr2 + expr25 + expr26 + expr8 + (expr3 * expr4 * momx_4) + (expr17 * expr4 * momx_5) + expr9 +
    (expr3 * expr6 * momx_7) + (expr17 * expr6 * momx_8));
  double expr28 = (expr2 + expr25 + expr26 + expr12 + (expr3 * 0.0 * momx_4) + (expr17 * 0.0 * momx_5) + expr14 + (expr3
    * expr13 * momx_7) + (expr17 * expr13 * momx_8));
  double expr29 = (expr2 + expr25 + expr26 + expr16 + (expr3 * expr3 * momx_4) + (expr17 * expr3 * momx_5) + expr18 +
    (expr3 * expr17 * momx_7) + (expr17 * expr17 * momx_8));
  double expr30 = (1.0 * 1.0 * rho_0);
  double expr31 = (expr4 * 1.0 * rho_1);
  double expr32 = (expr6 * 1.0 * rho_2);
  double expr33 = (1.0 * expr4 * rho_3);
  double expr34 = (1.0 * expr6 * rho_6);
  double expr35 = (expr30 + expr31 + expr32 + expr33 + (expr4 * expr4 * rho_4) + (expr6 * expr4 * rho_5) + expr34 +
    (expr4 * expr6 * rho_7) + (expr6 * expr6 * rho_8));
  double expr36 = ((expr10 * expr10) / expr35);
  double expr37 = (gas_gamma - 1.0);
  double expr38 = (1.0 * 1.0 * energy_0);
  double expr39 = (expr4 * 1.0 * energy_1);
  double expr40 = (expr6 * 1.0 * energy_2);
  double expr41 = (1.0 * expr4 * energy_3);
  double expr42 = (1.0 * expr6 * energy_6);
  double expr43 = (expr38 + expr39 + expr40 + expr41 + (expr4 * expr4 * energy_4) + (expr6 * expr4 * energy_5) + expr42
    + (expr4 * expr6 * energy_7) + (expr6 * expr6 * energy_8));
  double expr44 = (1.0 * 1.0 * momy_0);
  double expr45 = (expr4 * 1.0 * momy_1);
  double expr46 = (expr6 * 1.0 * momy_2);
  double expr47 = (1.0 * expr4 * momy_3);
  double expr48 = (1.0 * expr6 * momy_6);
  double expr49 = (expr44 + expr45 + expr46 + expr47 + (expr4 * expr4 * momy_4) + (expr6 * expr4 * momy_5) + expr48 +
    (expr4 * expr6 * momy_7) + (expr6 * expr6 * momy_8));
  double expr50 = ((expr49 * expr49) / expr35);
  double expr51 = (1.0 * 1.0 * momz_0);
  double expr52 = (expr4 * 1.0 * momz_1);
  double expr53 = (expr6 * 1.0 * momz_2);
  double expr54 = (1.0 * expr4 * momz_3);
  double expr55 = (1.0 * expr6 * momz_6);
  double expr56 = (expr51 + expr52 + expr53 + expr54 + (expr4 * expr4 * momz_4) + (expr6 * expr4 * momz_5) + expr55 +
    (expr4 * expr6 * momz_7) + (expr6 * expr6 * momz_8));
  double expr57 = (1.0 * 1.0 * Bx_0);
  double expr58 = (expr4 * 1.0 * Bx_1);
  double expr59 = (expr6 * 1.0 * Bx_2);
  double expr60 = (1.0 * expr4 * Bx_3);
  double expr61 = (1.0 * expr6 * Bx_6);
  double expr62 = (expr57 + expr58 + expr59 + expr60 + (expr4 * expr4 * Bx_4) + (expr6 * expr4 * Bx_5) + expr61 + (expr4
    * expr6 * Bx_7) + (expr6 * expr6 * Bx_8));
  double expr63 = (expr62 * expr62);
  double expr64 = (1.0 * 1.0 * By_0);
  double expr65 = (expr4 * 1.0 * By_1);
  double expr66 = (expr6 * 1.0 * By_2);
  double expr67 = (1.0 * expr4 * By_3);
  double expr68 = (1.0 * expr6 * By_6);
  double expr69 = (expr64 + expr65 + expr66 + expr67 + (expr4 * expr4 * By_4) + (expr6 * expr4 * By_5) + expr68 + (expr4
    * expr6 * By_7) + (expr6 * expr6 * By_8));
  double expr70 = (expr69 * expr69);
  double expr71 = (1.0 * 1.0 * Bz_0);
  double expr72 = (expr4 * 1.0 * Bz_1);
  double expr73 = (expr6 * 1.0 * Bz_2);
  double expr74 = (1.0 * expr4 * Bz_3);
  double expr75 = (1.0 * expr6 * Bz_6);
  double expr76 = (expr71 + expr72 + expr73 + expr74 + (expr4 * expr4 * Bz_4) + (expr6 * expr4 * Bz_5) + expr75 + (expr4
    * expr6 * Bz_7) + (expr6 * expr6 * Bz_8));
  double expr77 = (0.5 * (expr63 + expr70 + (expr76 * expr76)));
  double expr78 = ((expr37 * (expr43 - ((0.5 * (expr36 + expr50 + ((expr56 * expr56) / expr35))) + expr77))) + expr77);
  double expr79 = ((expr36 + expr78) - expr63);
  double expr80 = (1.0 * 0.0 * rho_3);
  double expr81 = (1.0 * expr13 * rho_6);
  double expr82 = (expr30 + expr31 + expr32 + expr80 + (expr4 * 0.0 * rho_4) + (expr6 * 0.0 * rho_5) + expr81 + (expr4 *
    expr13 * rho_7) + (expr6 * expr13 * rho_8));
  double expr83 = ((expr15 * expr15) / expr82);
  double expr84 = (1.0 * 0.0 * energy_3);
  double expr85 = (1.0 * expr13 * energy_6);
  double expr86 = (expr38 + expr39 + expr40 + expr84 + (expr4 * 0.0 * energy_4) + (expr6 * 0.0 * energy_5) + expr85 +
    (expr4 * expr13 * energy_7) + (expr6 * expr13 * energy_8));
  double expr87 = (1.0 * 0.0 * momy_3);
  double expr88 = (1.0 * expr13 * momy_6);
  double expr89 = (expr44 + expr45 + expr46 + expr87 + (expr4 * 0.0 * momy_4) + (expr6 * 0.0 * momy_5) + expr88 + (expr4
    * expr13 * momy_7) + (expr6 * expr13 * momy_8));
  double expr90 = ((expr89 * expr89) / expr82);
  double expr91 = (1.0 * 0.0 * momz_3);
  double expr92 = (1.0 * expr13 * momz_6);
  double expr93 = (expr51 + expr52 + expr53 + expr91 + (expr4 * 0.0 * momz_4) + (expr6 * 0.0 * momz_5) + expr92 + (expr4
    * expr13 * momz_7) + (expr6 * expr13 * momz_8));
  double expr94 = (1.0 * 0.0 * Bx_3);
  double expr95 = (1.0 * expr13 * Bx_6);
  double expr96 = (expr57 + expr58 + expr59 + expr94 + (expr4 * 0.0 * Bx_4) + (expr6 * 0.0 * Bx_5) + expr95 + (expr4 *
    expr13 * Bx_7) + (expr6 * expr13 * Bx_8));
  double expr97 = (expr96 * expr96);
  double expr98 = (1.0 * 0.0 * By_3);
  double expr99 = (1.0 * expr13 * By_6);
  double expr100 = (expr64 + expr65 + expr66 + expr98 + (expr4 * 0.0 * By_4) + (expr6 * 0.0 * By_5) + expr99 + (expr4 *
    expr13 * By_7) + (expr6 * expr13 * By_8));
  double expr101 = (expr100 * expr100);
  double expr102 = (1.0 * 0.0 * Bz_3);
  double expr103 = (1.0 * expr13 * Bz_6);
  double expr104 = (expr71 + expr72 + expr73 + expr102 + (expr4 * 0.0 * Bz_4) + (expr6 * 0.0 * Bz_5) + expr103 + (expr4
    * expr13 * Bz_7) + (expr6 * expr13 * Bz_8));
  double expr105 = (0.5 * (expr97 + expr101 + (expr104 * expr104)));
  double expr106 = ((expr37 * (expr86 - ((0.5 * (expr83 + expr90 + ((expr93 * expr93) / expr82))) + expr105))) +
    expr105);
  double expr107 = ((expr83 + expr106) - expr97);
  double expr108 = (1.0 * expr3 * rho_3);
  double expr109 = (1.0 * expr17 * rho_6);
  double expr110 = (expr30 + expr31 + expr32 + expr108 + (expr4 * expr3 * rho_4) + (expr6 * expr3 * rho_5) + expr109 +
    (expr4 * expr17 * rho_7) + (expr6 * expr17 * rho_8));
  double expr111 = ((expr19 * expr19) / expr110);
  double expr112 = (1.0 * expr3 * energy_3);
  double expr113 = (1.0 * expr17 * energy_6);
  double expr114 = (expr38 + expr39 + expr40 + expr112 + (expr4 * expr3 * energy_4) + (expr6 * expr3 * energy_5) +
    expr113 + (expr4 * expr17 * energy_7) + (expr6 * expr17 * energy_8));
  double expr115 = (1.0 * expr3 * momy_3);
  double expr116 = (1.0 * expr17 * momy_6);
  double expr117 = (expr44 + expr45 + expr46 + expr115 + (expr4 * expr3 * momy_4) + (expr6 * expr3 * momy_5) + expr116 +
    (expr4 * expr17 * momy_7) + (expr6 * expr17 * momy_8));
  double expr118 = ((expr117 * expr117) / expr110);
  double expr119 = (1.0 * expr3 * momz_3);
  double expr120 = (1.0 * expr17 * momz_6);
  double expr121 = (expr51 + expr52 + expr53 + expr119 + (expr4 * expr3 * momz_4) + (expr6 * expr3 * momz_5) + expr120 +
    (expr4 * expr17 * momz_7) + (expr6 * expr17 * momz_8));
  double expr122 = (1.0 * expr3 * Bx_3);
  double expr123 = (1.0 * expr17 * Bx_6);
  double expr124 = (expr57 + expr58 + expr59 + expr122 + (expr4 * expr3 * Bx_4) + (expr6 * expr3 * Bx_5) + expr123 +
    (expr4 * expr17 * Bx_7) + (expr6 * expr17 * Bx_8));
  double expr125 = (expr124 * expr124);
  double expr126 = (1.0 * expr3 * By_3);
  double expr127 = (1.0 * expr17 * By_6);
  double expr128 = (expr64 + expr65 + expr66 + expr126 + (expr4 * expr3 * By_4) + (expr6 * expr3 * By_5) + expr127 +
    (expr4 * expr17 * By_7) + (expr6 * expr17 * By_8));
  double expr129 = (expr128 * expr128);
  double expr130 = (1.0 * expr3 * Bz_3);
  double expr131 = (1.0 * expr17 * Bz_6);
  double expr132 = (expr71 + expr72 + expr73 + expr130 + (expr4 * expr3 * Bz_4) + (expr6 * expr3 * Bz_5) + expr131 +
    (expr4 * expr17 * Bz_7) + (expr6 * expr17 * Bz_8));
  double expr133 = (0.5 * (expr125 + expr129 + (expr132 * expr132)));
  double expr134 = ((expr37 * (expr114 - ((0.5 * (expr111 + expr118 + ((expr121 * expr121) / expr110))) + expr133))) +
    expr133);
  double expr135 = ((expr111 + expr134) - expr125);
  double expr136 = (0.0 * 1.0 * rho_1);
  double expr137 = (expr13 * 1.0 * rho_2);
  double expr138 = (expr30 + expr136 + expr137 + expr33 + (0.0 * expr4 * rho_4) + (expr13 * expr4 * rho_5) + expr34 +
    (0.0 * expr6 * rho_7) + (expr13 * expr6 * rho_8));
  double expr139 = ((expr22 * expr22) / expr138);
  double expr140 = (0.0 * 1.0 * energy_1);
  double expr141 = (expr13 * 1.0 * energy_2);
  double expr142 = (expr38 + expr140 + expr141 + expr41 + (0.0 * expr4 * energy_4) + (expr13 * expr4 * energy_5) +
    expr42 + (0.0 * expr6 * energy_7) + (expr13 * expr6 * energy_8));
  double expr143 = (0.0 * 1.0 * momy_1);
  double expr144 = (expr13 * 1.0 * momy_2);
  double expr145 = (expr44 + expr143 + expr144 + expr47 + (0.0 * expr4 * momy_4) + (expr13 * expr4 * momy_5) + expr48 +
    (0.0 * expr6 * momy_7) + (expr13 * expr6 * momy_8));
  double expr146 = ((expr145 * expr145) / expr138);
  double expr147 = (0.0 * 1.0 * momz_1);
  double expr148 = (expr13 * 1.0 * momz_2);
  double expr149 = (expr51 + expr147 + expr148 + expr54 + (0.0 * expr4 * momz_4) + (expr13 * expr4 * momz_5) + expr55 +
    (0.0 * expr6 * momz_7) + (expr13 * expr6 * momz_8));
  double expr150 = (0.0 * 1.0 * Bx_1);
  double expr151 = (expr13 * 1.0 * Bx_2);
  double expr152 = (expr57 + expr150 + expr151 + expr60 + (0.0 * expr4 * Bx_4) + (expr13 * expr4 * Bx_5) + expr61 + (0.0
    * expr6 * Bx_7) + (expr13 * expr6 * Bx_8));
  double expr153 = (expr152 * expr152);
  double expr154 = (0.0 * 1.0 * By_1);
  double expr155 = (expr13 * 1.0 * By_2);
  double expr156 = (expr64 + expr154 + expr155 + expr67 + (0.0 * expr4 * By_4) + (expr13 * expr4 * By_5) + expr68 + (0.0
    * expr6 * By_7) + (expr13 * expr6 * By_8));
  double expr157 = (expr156 * expr156);
  double expr158 = (0.0 * 1.0 * Bz_1);
  double expr159 = (expr13 * 1.0 * Bz_2);
  double expr160 = (expr71 + expr158 + expr159 + expr74 + (0.0 * expr4 * Bz_4) + (expr13 * expr4 * Bz_5) + expr75 + (0.0
    * expr6 * Bz_7) + (expr13 * expr6 * Bz_8));
  double expr161 = (0.5 * (expr153 + expr157 + (expr160 * expr160)));
  double expr162 = ((expr37 * (expr142 - ((0.5 * (expr139 + expr146 + ((expr149 * expr149) / expr138))) + expr161))) +
    expr161);
  double expr163 = ((expr139 + expr162) - expr153);
  double expr164 = (expr30 + expr136 + expr137 + expr80 + (0.0 * 0.0 * rho_4) + (expr13 * 0.0 * rho_5) + expr81 + (0.0 *
    expr13 * rho_7) + (expr13 * expr13 * rho_8));
  double expr165 = ((expr23 * expr23) / expr164);
  double expr166 = (expr38 + expr140 + expr141 + expr84 + (0.0 * 0.0 * energy_4) + (expr13 * 0.0 * energy_5) + expr85 +
    (0.0 * expr13 * energy_7) + (expr13 * expr13 * energy_8));
  double expr167 = (expr44 + expr143 + expr144 + expr87 + (0.0 * 0.0 * momy_4) + (expr13 * 0.0 * momy_5) + expr88 + (0.0
    * expr13 * momy_7) + (expr13 * expr13 * momy_8));
  double expr168 = ((expr167 * expr167) / expr164);
  double expr169 = (expr51 + expr147 + expr148 + expr91 + (0.0 * 0.0 * momz_4) + (expr13 * 0.0 * momz_5) + expr92 + (0.0
    * expr13 * momz_7) + (expr13 * expr13 * momz_8));
  double expr170 = (expr57 + expr150 + expr151 + expr94 + (0.0 * 0.0 * Bx_4) + (expr13 * 0.0 * Bx_5) + expr95 + (0.0 *
    expr13 * Bx_7) + (expr13 * expr13 * Bx_8));
  double expr171 = (expr170 * expr170);
  double expr172 = (expr64 + expr154 + expr155 + expr98 + (0.0 * 0.0 * By_4) + (expr13 * 0.0 * By_5) + expr99 + (0.0 *
    expr13 * By_7) + (expr13 * expr13 * By_8));
  double expr173 = (expr172 * expr172);
  double expr174 = (expr71 + expr158 + expr159 + expr102 + (0.0 * 0.0 * Bz_4) + (expr13 * 0.0 * Bz_5) + expr103 + (0.0 *
    expr13 * Bz_7) + (expr13 * expr13 * Bz_8));
  double expr175 = (0.5 * (expr171 + expr173 + (expr174 * expr174)));
  double expr176 = ((expr37 * (expr166 - ((0.5 * (expr165 + expr168 + ((expr169 * expr169) / expr164))) + expr175))) +
    expr175);
  double expr177 = ((expr165 + expr176) - expr171);
  double expr178 = (expr30 + expr136 + expr137 + expr108 + (0.0 * expr3 * rho_4) + (expr13 * expr3 * rho_5) + expr109 +
    (0.0 * expr17 * rho_7) + (expr13 * expr17 * rho_8));
  double expr179 = ((expr24 * expr24) / expr178);
  double expr180 = (expr38 + expr140 + expr141 + expr112 + (0.0 * expr3 * energy_4) + (expr13 * expr3 * energy_5) +
    expr113 + (0.0 * expr17 * energy_7) + (expr13 * expr17 * energy_8));
  double expr181 = (expr44 + expr143 + expr144 + expr115 + (0.0 * expr3 * momy_4) + (expr13 * expr3 * momy_5) + expr116
    + (0.0 * expr17 * momy_7) + (expr13 * expr17 * momy_8));
  double expr182 = ((expr181 * expr181) / expr178);
  double expr183 = (expr51 + expr147 + expr148 + expr119 + (0.0 * expr3 * momz_4) + (expr13 * expr3 * momz_5) + expr120
    + (0.0 * expr17 * momz_7) + (expr13 * expr17 * momz_8));
  double expr184 = (expr57 + expr150 + expr151 + expr122 + (0.0 * expr3 * Bx_4) + (expr13 * expr3 * Bx_5) + expr123 +
    (0.0 * expr17 * Bx_7) + (expr13 * expr17 * Bx_8));
  double expr185 = (expr184 * expr184);
  double expr186 = (expr64 + expr154 + expr155 + expr126 + (0.0 * expr3 * By_4) + (expr13 * expr3 * By_5) + expr127 +
    (0.0 * expr17 * By_7) + (expr13 * expr17 * By_8));
  double expr187 = (expr186 * expr186);
  double expr188 = (expr71 + expr158 + expr159 + expr130 + (0.0 * expr3 * Bz_4) + (expr13 * expr3 * Bz_5) + expr131 +
    (0.0 * expr17 * Bz_7) + (expr13 * expr17 * Bz_8));
  double expr189 = (0.5 * (expr185 + expr187 + (expr188 * expr188)));
  double expr190 = ((expr37 * (expr180 - ((0.5 * (expr179 + expr182 + ((expr183 * expr183) / expr178))) + expr189))) +
    expr189);
  double expr191 = ((expr179 + expr190) - expr185);
  double expr192 = (expr3 * 1.0 * rho_1);
  double expr193 = (expr17 * 1.0 * rho_2);
  double expr194 = (expr30 + expr192 + expr193 + expr33 + (expr3 * expr4 * rho_4) + (expr17 * expr4 * rho_5) + expr34 +
    (expr3 * expr6 * rho_7) + (expr17 * expr6 * rho_8));
  double expr195 = ((expr27 * expr27) / expr194);
  double expr196 = (expr3 * 1.0 * energy_1);
  double expr197 = (expr17 * 1.0 * energy_2);
  double expr198 = (expr38 + expr196 + expr197 + expr41 + (expr3 * expr4 * energy_4) + (expr17 * expr4 * energy_5) +
    expr42 + (expr3 * expr6 * energy_7) + (expr17 * expr6 * energy_8));
  double expr199 = (expr3 * 1.0 * momy_1);
  double expr200 = (expr17 * 1.0 * momy_2);
  double expr201 = (expr44 + expr199 + expr200 + expr47 + (expr3 * expr4 * momy_4) + (expr17 * expr4 * momy_5) + expr48
    + (expr3 * expr6 * momy_7) + (expr17 * expr6 * momy_8));
  double expr202 = ((expr201 * expr201) / expr194);
  double expr203 = (expr3 * 1.0 * momz_1);
  double expr204 = (expr17 * 1.0 * momz_2);
  double expr205 = (expr51 + expr203 + expr204 + expr54 + (expr3 * expr4 * momz_4) + (expr17 * expr4 * momz_5) + expr55
    + (expr3 * expr6 * momz_7) + (expr17 * expr6 * momz_8));
  double expr206 = (expr3 * 1.0 * Bx_1);
  double expr207 = (expr17 * 1.0 * Bx_2);
  double expr208 = (expr57 + expr206 + expr207 + expr60 + (expr3 * expr4 * Bx_4) + (expr17 * expr4 * Bx_5) + expr61 +
    (expr3 * expr6 * Bx_7) + (expr17 * expr6 * Bx_8));
  double expr209 = (expr208 * expr208);
  double expr210 = (expr3 * 1.0 * By_1);
  double expr211 = (expr17 * 1.0 * By_2);
  double expr212 = (expr64 + expr210 + expr211 + expr67 + (expr3 * expr4 * By_4) + (expr17 * expr4 * By_5) + expr68 +
    (expr3 * expr6 * By_7) + (expr17 * expr6 * By_8));
  double expr213 = (expr212 * expr212);
  double expr214 = (expr3 * 1.0 * Bz_1);
  double expr215 = (expr17 * 1.0 * Bz_2);
  double expr216 = (expr71 + expr214 + expr215 + expr74 + (expr3 * expr4 * Bz_4) + (expr17 * expr4 * Bz_5) + expr75 +
    (expr3 * expr6 * Bz_7) + (expr17 * expr6 * Bz_8));
  double expr217 = (0.5 * (expr209 + expr213 + (expr216 * expr216)));
  double expr218 = ((expr37 * (expr198 - ((0.5 * (expr195 + expr202 + ((expr205 * expr205) / expr194))) + expr217))) +
    expr217);
  double expr219 = ((expr195 + expr218) - expr209);
  double expr220 = (expr30 + expr192 + expr193 + expr80 + (expr3 * 0.0 * rho_4) + (expr17 * 0.0 * rho_5) + expr81 +
    (expr3 * expr13 * rho_7) + (expr17 * expr13 * rho_8));
  double expr221 = ((expr28 * expr28) / expr220);
  double expr222 = (expr38 + expr196 + expr197 + expr84 + (expr3 * 0.0 * energy_4) + (expr17 * 0.0 * energy_5) + expr85
    + (expr3 * expr13 * energy_7) + (expr17 * expr13 * energy_8));
  double expr223 = (expr44 + expr199 + expr200 + expr87 + (expr3 * 0.0 * momy_4) + (expr17 * 0.0 * momy_5) + expr88 +
    (expr3 * expr13 * momy_7) + (expr17 * expr13 * momy_8));
  double expr224 = ((expr223 * expr223) / expr220);
  double expr225 = (expr51 + expr203 + expr204 + expr91 + (expr3 * 0.0 * momz_4) + (expr17 * 0.0 * momz_5) + expr92 +
    (expr3 * expr13 * momz_7) + (expr17 * expr13 * momz_8));
  double expr226 = (expr57 + expr206 + expr207 + expr94 + (expr3 * 0.0 * Bx_4) + (expr17 * 0.0 * Bx_5) + expr95 + (expr3
    * expr13 * Bx_7) + (expr17 * expr13 * Bx_8));
  double expr227 = (expr226 * expr226);
  double expr228 = (expr64 + expr210 + expr211 + expr98 + (expr3 * 0.0 * By_4) + (expr17 * 0.0 * By_5) + expr99 + (expr3
    * expr13 * By_7) + (expr17 * expr13 * By_8));
  double expr229 = (expr228 * expr228);
  double expr230 = (expr71 + expr214 + expr215 + expr102 + (expr3 * 0.0 * Bz_4) + (expr17 * 0.0 * Bz_5) + expr103 +
    (expr3 * expr13 * Bz_7) + (expr17 * expr13 * Bz_8));
  double expr231 = (0.5 * (expr227 + expr229 + (expr230 * expr230)));
  double expr232 = ((expr37 * (expr222 - ((0.5 * (expr221 + expr224 + ((expr225 * expr225) / expr220))) + expr231))) +
    expr231);
  double expr233 = ((expr221 + expr232) - expr227);
  double expr234 = (expr30 + expr192 + expr193 + expr108 + (expr3 * expr3 * rho_4) + (expr17 * expr3 * rho_5) + expr109
    + (expr3 * expr17 * rho_7) + (expr17 * expr17 * rho_8));
  double expr235 = ((expr29 * expr29) / expr234);
  double expr236 = (expr38 + expr196 + expr197 + expr112 + (expr3 * expr3 * energy_4) + (expr17 * expr3 * energy_5) +
    expr113 + (expr3 * expr17 * energy_7) + (expr17 * expr17 * energy_8));
  double expr237 = (expr44 + expr199 + expr200 + expr115 + (expr3 * expr3 * momy_4) + (expr17 * expr3 * momy_5) +
    expr116 + (expr3 * expr17 * momy_7) + (expr17 * expr17 * momy_8));
  double expr238 = ((expr237 * expr237) / expr234);
  double expr239 = (expr51 + expr203 + expr204 + expr119 + (expr3 * expr3 * momz_4) + (expr17 * expr3 * momz_5) +
    expr120 + (expr3 * expr17 * momz_7) + (expr17 * expr17 * momz_8));
  double expr240 = (expr57 + expr206 + expr207 + expr122 + (expr3 * expr3 * Bx_4) + (expr17 * expr3 * Bx_5) + expr123 +
    (expr3 * expr17 * Bx_7) + (expr17 * expr17 * Bx_8));
  double expr241 = (expr240 * expr240);
  double expr242 = (expr64 + expr210 + expr211 + expr126 + (expr3 * expr3 * By_4) + (expr17 * expr3 * By_5) + expr127 +
    (expr3 * expr17 * By_7) + (expr17 * expr17 * By_8));
  double expr243 = (expr242 * expr242);
  double expr244 = (expr71 + expr214 + expr215 + expr130 + (expr3 * expr3 * Bz_4) + (expr17 * expr3 * Bz_5) + expr131 +
    (expr3 * expr17 * Bz_7) + (expr17 * expr17 * Bz_8));
  double expr245 = (0.5 * (expr241 + expr243 + (expr244 * expr244)));
  double expr246 = ((expr37 * (expr236 - ((0.5 * (expr235 + expr238 + ((expr239 * expr239) / expr234))) + expr245))) +
    expr245);
  double expr247 = ((expr235 + expr246) - expr241);
  double expr248 = (((expr10 * expr49) / expr35) - (expr62 * expr69));
  double expr249 = (((expr15 * expr89) / expr82) - (expr96 * expr100));
  double expr250 = (((expr19 * expr117) / expr110) - (expr124 * expr128));
  double expr251 = (((expr22 * expr145) / expr138) - (expr152 * expr156));
  double expr252 = (((expr23 * expr167) / expr164) - (expr170 * expr172));
  double expr253 = (((expr24 * expr181) / expr178) - (expr184 * expr186));
  double expr254 = (((expr27 * expr201) / expr194) - (expr208 * expr212));
  double expr255 = (((expr28 * expr223) / expr220) - (expr226 * expr228));
  double expr256 = (((expr29 * expr237) / expr234) - (expr240 * expr242));
  double expr257 = (((expr10 * expr56) / expr35) - (expr62 * expr76));
  double expr258 = (((expr15 * expr93) / expr82) - (expr96 * expr104));
  double expr259 = (((expr19 * expr121) / expr110) - (expr124 * expr132));
  double expr260 = (((expr22 * expr149) / expr138) - (expr152 * expr160));
  double expr261 = (((expr23 * expr169) / expr164) - (expr170 * expr174));
  double expr262 = (((expr24 * expr183) / expr178) - (expr184 * expr188));
  double expr263 = (((expr27 * expr205) / expr194) - (expr208 * expr216));
  double expr264 = (((expr28 * expr225) / expr220) - (expr226 * expr230));
  double expr265 = (((expr29 * expr239) / expr234) - (expr240 * expr244));
  double expr266 = (1.0 * 1.0 * psi_0);
  double expr267 = (expr4 * 1.0 * psi_1);
  double expr268 = (expr6 * 1.0 * psi_2);
  double expr269 = (1.0 * expr4 * psi_3);
  double expr270 = (1.0 * expr6 * psi_6);
  double expr271 = (expr266 + expr267 + expr268 + expr269 + (expr4 * expr4 * psi_4) + (expr6 * expr4 * psi_5) + expr270
    + (expr4 * expr6 * psi_7) + (expr6 * expr6 * psi_8));
  double expr272 = (1.0 * 0.0 * psi_3);
  double expr273 = (1.0 * expr13 * psi_6);
  double expr274 = (expr266 + expr267 + expr268 + expr272 + (expr4 * 0.0 * psi_4) + (expr6 * 0.0 * psi_5) + expr273 +
    (expr4 * expr13 * psi_7) + (expr6 * expr13 * psi_8));
  double expr275 = (1.0 * expr3 * psi_3);
  double expr276 = (1.0 * expr17 * psi_6);
  double expr277 = (expr266 + expr267 + expr268 + expr275 + (expr4 * expr3 * psi_4) + (expr6 * expr3 * psi_5) + expr276
    + (expr4 * expr17 * psi_7) + (expr6 * expr17 * psi_8));
  double expr278 = (0.0 * 1.0 * psi_1);
  double expr279 = (expr13 * 1.0 * psi_2);
  double expr280 = (expr266 + expr278 + expr279 + expr269 + (0.0 * expr4 * psi_4) + (expr13 * expr4 * psi_5) + expr270 +
    (0.0 * expr6 * psi_7) + (expr13 * expr6 * psi_8));
  double expr281 = (expr266 + expr278 + expr279 + expr272 + (0.0 * 0.0 * psi_4) + (expr13 * 0.0 * psi_5) + expr273 +
    (0.0 * expr13 * psi_7) + (expr13 * expr13 * psi_8));
  double expr282 = (expr266 + expr278 + expr279 + expr275 + (0.0 * expr3 * psi_4) + (expr13 * expr3 * psi_5) + expr276 +
    (0.0 * expr17 * psi_7) + (expr13 * expr17 * psi_8));
  double expr283 = (expr3 * 1.0 * psi_1);
  double expr284 = (expr17 * 1.0 * psi_2);
  double expr285 = (expr266 + expr283 + expr284 + expr269 + (expr3 * expr4 * psi_4) + (expr17 * expr4 * psi_5) + expr270
    + (expr3 * expr6 * psi_7) + (expr17 * expr6 * psi_8));
  double expr286 = (expr266 + expr283 + expr284 + expr272 + (expr3 * 0.0 * psi_4) + (expr17 * 0.0 * psi_5) + expr273 +
    (expr3 * expr13 * psi_7) + (expr17 * expr13 * psi_8));
  double expr287 = (expr266 + expr283 + expr284 + expr275 + (expr3 * expr3 * psi_4) + (expr17 * expr3 * psi_5) + expr276
    + (expr3 * expr17 * psi_7) + (expr17 * expr17 * psi_8));
  double expr288 = ((expr1 * expr1 * 1.0 * 1.0 * expr271) + (expr1 * expr11 * 1.0 * 1.0 * expr274) + (expr1 * expr1 *
    1.0 * 1.0 * expr277) + (expr11 * expr1 * 1.0 * 1.0 * expr280) + (expr11 * expr11 * 1.0 * 1.0 * expr281) + (expr11 *
    expr1 * 1.0 * 1.0 * expr282) + (expr1 * expr1 * 1.0 * 1.0 * expr285) + (expr1 * expr11 * 1.0 * 1.0 * expr286) +
    (expr1 * expr1 * 1.0 * 1.0 * expr287));
  double expr289 = (expr10 / expr35);
  double expr290 = (expr69 * expr289);
  double expr291 = (expr49 / expr35);
  double expr292 = (expr62 * expr291);
  double expr293 = (expr290 - expr292);
  double expr294 = (expr15 / expr82);
  double expr295 = (expr100 * expr294);
  double expr296 = (expr89 / expr82);
  double expr297 = (expr96 * expr296);
  double expr298 = (expr295 - expr297);
  double expr299 = (expr19 / expr110);
  double expr300 = (expr128 * expr299);
  double expr301 = (expr117 / expr110);
  double expr302 = (expr124 * expr301);
  double expr303 = (expr300 - expr302);
  double expr304 = (expr22 / expr138);
  double expr305 = (expr156 * expr304);
  double expr306 = (expr145 / expr138);
  double expr307 = (expr152 * expr306);
  double expr308 = (expr305 - expr307);
  double expr309 = (expr23 / expr164);
  double expr310 = (expr172 * expr309);
  double expr311 = (expr167 / expr164);
  double expr312 = (expr170 * expr311);
  double expr313 = (expr310 - expr312);
  double expr314 = (expr24 / expr178);
  double expr315 = (expr186 * expr314);
  double expr316 = (expr181 / expr178);
  double expr317 = (expr184 * expr316);
  double expr318 = (expr315 - expr317);
  double expr319 = (expr27 / expr194);
  double expr320 = (expr212 * expr319);
  double expr321 = (expr201 / expr194);
  double expr322 = (expr208 * expr321);
  double expr323 = (expr320 - expr322);
  double expr324 = (expr28 / expr220);
  double expr325 = (expr228 * expr324);
  double expr326 = (expr223 / expr220);
  double expr327 = (expr226 * expr326);
  double expr328 = (expr325 - expr327);
  double expr329 = (expr29 / expr234);
  double expr330 = (expr242 * expr329);
  double expr331 = (expr237 / expr234);
  double expr332 = (expr240 * expr331);
  double expr333 = (expr330 - expr332);
  double expr334 = (expr56 / expr35);
  double expr335 = ((expr76 * expr289) - (expr62 * expr334));
  double expr336 = (expr93 / expr82);
  double expr337 = ((expr104 * expr294) - (expr96 * expr336));
  double expr338 = (expr121 / expr110);
  double expr339 = ((expr132 * expr299) - (expr124 * expr338));
  double expr340 = (expr149 / expr138);
  double expr341 = ((expr160 * expr304) - (expr152 * expr340));
  double expr342 = (expr169 / expr164);
  double expr343 = ((expr174 * expr309) - (expr170 * expr342));
  double expr344 = (expr183 / expr178);
  double expr345 = ((expr188 * expr314) - (expr184 * expr344));
  double expr346 = (expr205 / expr194);
  double expr347 = ((expr216 * expr319) - (expr208 * expr346));
  double expr348 = (expr225 / expr220);
  double expr349 = ((expr230 * expr324) - (expr226 * expr348));
  double expr350 = (expr239 / expr234);
  double expr351 = ((expr244 * expr329) - (expr240 * expr350));
  double expr352 = (expr43 + expr78);
  double expr353 = ((expr62 * expr289) + (expr69 * expr291) + (expr76 * expr334));
  double expr354 = ((expr352 * expr289) - (expr62 * expr353));
  double expr355 = (expr86 + expr106);
  double expr356 = ((expr96 * expr294) + (expr100 * expr296) + (expr104 * expr336));
  double expr357 = ((expr355 * expr294) - (expr96 * expr356));
  double expr358 = (expr114 + expr134);
  double expr359 = ((expr124 * expr299) + (expr128 * expr301) + (expr132 * expr338));
  double expr360 = ((expr358 * expr299) - (expr124 * expr359));
  double expr361 = (expr142 + expr162);
  double expr362 = ((expr152 * expr304) + (expr156 * expr306) + (expr160 * expr340));
  double expr363 = ((expr361 * expr304) - (expr152 * expr362));
  double expr364 = (expr166 + expr176);
  double expr365 = ((expr170 * expr309) + (expr172 * expr311) + (expr174 * expr342));
  double expr366 = ((expr364 * expr309) - (expr170 * expr365));
  double expr367 = (expr180 + expr190);
  double expr368 = ((expr184 * expr314) + (expr186 * expr316) + (expr188 * expr344));
  double expr369 = ((expr367 * expr314) - (expr184 * expr368));
  double expr370 = (expr198 + expr218);
  double expr371 = ((expr208 * expr319) + (expr212 * expr321) + (expr216 * expr346));
  double expr372 = ((expr370 * expr319) - (expr208 * expr371));
  double expr373 = (expr222 + expr232);
  double expr374 = ((expr226 * expr324) + (expr228 * expr326) + (expr230 * expr348));
  double expr375 = ((expr373 * expr324) - (expr226 * expr374));
  double expr376 = (expr236 + expr246);
  double expr377 = ((expr240 * expr329) + (expr242 * expr331) + (expr244 * expr350));
  double expr378 = ((expr376 * expr329) - (expr240 * expr377));
  double expr379 = (ch * ch);
  double expr380 = (expr379 * expr62);
  double expr381 = (expr379 * expr96);
  double expr382 = (expr379 * expr124);
  double expr383 = (expr379 * expr152);
  double expr384 = (expr379 * expr170);
  double expr385 = (expr379 * expr184);
  double expr386 = (expr379 * expr208);
  double expr387 = (expr379 * expr226);
  double expr388 = (expr379 * expr240);
  double expr389 = (3.0 * expr4);
  double expr390 = (3.0 * expr3);
  double expr391 = (expr1 * expr1 * expr389 * 1.0 * expr271);
  double expr392 = (expr1 * expr1 * expr390 * 1.0 * expr287);
  double expr393 = (expr1 * expr1 * 1.0 * expr4 * expr271);
  double expr394 = (expr1 * expr1 * 1.0 * expr3 * expr287);
  double expr395 = (expr1 * expr1 * expr389 * expr4 * expr271);
  double expr396 = (expr1 * expr1 * expr390 * expr3 * expr287);
  double expr397 = (expr1 * expr1 * 1.0 * expr6 * expr271);
  double expr398 = (expr11 * expr11 * 1.0 * expr13 * expr281);
  double expr399 = (expr1 * expr1 * 1.0 * expr17 * expr287);
  double expr400 = (expr1 * expr1 * expr389 * expr6 * expr271);
  double expr401 = (expr1 * expr1 * expr390 * expr17 * expr287);
  double expr402 = (((expr49 * expr10) / expr35) - (expr69 * expr62));
  double expr403 = (((expr89 * expr15) / expr82) - (expr100 * expr96));
  double expr404 = (((expr117 * expr19) / expr110) - (expr128 * expr124));
  double expr405 = (((expr145 * expr22) / expr138) - (expr156 * expr152));
  double expr406 = (((expr167 * expr23) / expr164) - (expr172 * expr170));
  double expr407 = (((expr181 * expr24) / expr178) - (expr186 * expr184));
  double expr408 = (((expr201 * expr27) / expr194) - (expr212 * expr208));
  double expr409 = (((expr223 * expr28) / expr220) - (expr228 * expr226));
  double expr410 = (((expr237 * expr29) / expr234) - (expr242 * expr240));
  double expr411 = ((expr50 + expr78) - expr70);
  double expr412 = ((expr90 + expr106) - expr101);
  double expr413 = ((expr118 + expr134) - expr129);
  double expr414 = ((expr146 + expr162) - expr157);
  double expr415 = ((expr168 + expr176) - expr173);
  double expr416 = ((expr182 + expr190) - expr187);
  double expr417 = ((expr202 + expr218) - expr213);
  double expr418 = ((expr224 + expr232) - expr229);
  double expr419 = ((expr238 + expr246) - expr243);
  double expr420 = (((expr49 * expr56) / expr35) - (expr69 * expr76));
  double expr421 = (((expr89 * expr93) / expr82) - (expr100 * expr104));
  double expr422 = (((expr117 * expr121) / expr110) - (expr128 * expr132));
  double expr423 = (((expr145 * expr149) / expr138) - (expr156 * expr160));
  double expr424 = (((expr167 * expr169) / expr164) - (expr172 * expr174));
  double expr425 = (((expr181 * expr183) / expr178) - (expr186 * expr188));
  double expr426 = (((expr201 * expr205) / expr194) - (expr212 * expr216));
  double expr427 = (((expr223 * expr225) / expr220) - (expr228 * expr230));
  double expr428 = (((expr237 * expr239) / expr234) - (expr242 * expr244));
  double expr429 = (expr292 - expr290);
  double expr430 = (expr297 - expr295);
  double expr431 = (expr302 - expr300);
  double expr432 = (expr307 - expr305);
  double expr433 = (expr312 - expr310);
  double expr434 = (expr317 - expr315);
  double expr435 = (expr322 - expr320);
  double expr436 = (expr327 - expr325);
  double expr437 = (expr332 - expr330);
  double expr438 = ((expr76 * expr291) - (expr69 * expr334));
  double expr439 = ((expr104 * expr296) - (expr100 * expr336));
  double expr440 = ((expr132 * expr301) - (expr128 * expr338));
  double expr441 = ((expr160 * expr306) - (expr156 * expr340));
  double expr442 = ((expr174 * expr311) - (expr172 * expr342));
  double expr443 = ((expr188 * expr316) - (expr186 * expr344));
  double expr444 = ((expr216 * expr321) - (expr212 * expr346));
  double expr445 = ((expr230 * expr326) - (expr228 * expr348));
  double expr446 = ((expr244 * expr331) - (expr242 * expr350));
  double expr447 = ((expr352 * expr291) - (expr69 * expr353));
  double expr448 = ((expr355 * expr296) - (expr100 * expr356));
  double expr449 = ((expr358 * expr301) - (expr128 * expr359));
  double expr450 = ((expr361 * expr306) - (expr156 * expr362));
  double expr451 = ((expr364 * expr311) - (expr172 * expr365));
  double expr452 = ((expr367 * expr316) - (expr186 * expr368));
  double expr453 = ((expr370 * expr321) - (expr212 * expr371));
  double expr454 = ((expr373 * expr326) - (expr228 * expr374));
  double expr455 = ((expr376 * expr331) - (expr242 * expr377));
  double expr456 = (expr379 * expr69);
  double expr457 = (expr379 * expr100);
  double expr458 = (expr379 * expr128);
  double expr459 = (expr379 * expr156);
  double expr460 = (expr379 * expr172);
  double expr461 = (expr379 * expr186);
  double expr462 = (expr379 * expr212);
  double expr463 = (expr379 * expr228);
  double expr464 = (expr379 * expr242);

  volume_integral->dg_volume_integral_rho_0 = 0.0;
  volume_integral->dg_volume_integral_rho_1 = 0.0;
  volume_integral->dg_volume_integral_rho_2 = 0.0;
  volume_integral->dg_volume_integral_rho_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr49) + (expr1 * expr11 * 1.0 * 1.0 *
    expr89) + (expr1 * expr1 * 1.0 * 1.0 * expr117) + (expr11 * expr1 * 1.0 * 1.0 * expr145) + (expr11 * expr11 * 1.0 *
    1.0 * expr167) + (expr11 * expr1 * 1.0 * 1.0 * expr181) + (expr1 * expr1 * 1.0 * 1.0 * expr201) + (expr1 * expr11 *
    1.0 * 1.0 * expr223) + (expr1 * expr1 * 1.0 * 1.0 * expr237));
  volume_integral->dg_volume_integral_rho_4 = ((expr1 * expr1 * 1.0 * expr4 * expr49) + (expr1 * expr11 * 1.0 * expr4 *
    expr89) + (expr1 * expr1 * 1.0 * expr4 * expr117) + (expr1 * expr1 * 1.0 * expr3 * expr201) + (expr1 * expr11 * 1.0
    * expr3 * expr223) + (expr1 * expr1 * 1.0 * expr3 * expr237));
  volume_integral->dg_volume_integral_rho_5 = ((expr1 * expr1 * 1.0 * expr6 * expr49) + (expr1 * expr11 * 1.0 * expr6 *
    expr89) + (expr1 * expr1 * 1.0 * expr6 * expr117) + (expr11 * expr1 * 1.0 * expr13 * expr145) + (expr11 * expr11 *
    1.0 * expr13 * expr167) + (expr11 * expr1 * 1.0 * expr13 * expr181) + (expr1 * expr1 * 1.0 * expr17 * expr201) +
    (expr1 * expr11 * 1.0 * expr17 * expr223) + (expr1 * expr1 * 1.0 * expr17 * expr237));
  volume_integral->dg_volume_integral_rho_6 = ((expr1 * expr1 * expr389 * 1.0 * expr49) + (expr1 * expr1 * expr390 * 1.0
    * expr117) + (expr11 * expr1 * expr389 * 1.0 * expr145) + (expr11 * expr1 * expr390 * 1.0 * expr181) + (expr1 *
    expr1 * expr389 * 1.0 * expr201) + (expr1 * expr1 * expr390 * 1.0 * expr237));
  volume_integral->dg_volume_integral_rho_7 = ((expr1 * expr1 * expr389 * expr4 * expr49) + (expr1 * expr1 * expr390 *
    expr4 * expr117) + (expr1 * expr1 * expr389 * expr3 * expr201) + (expr1 * expr1 * expr390 * expr3 * expr237));
  volume_integral->dg_volume_integral_rho_8 = ((expr1 * expr1 * expr389 * expr6 * expr49) + (expr1 * expr1 * expr390 *
    expr6 * expr117) + (expr11 * expr1 * expr389 * expr13 * expr145) + (expr11 * expr1 * expr390 * expr13 * expr181) +
    (expr1 * expr1 * expr389 * expr17 * expr201) + (expr1 * expr1 * expr390 * expr17 * expr237));

  volume_integral->dg_volume_integral_momx_0 = 0.0;
  volume_integral->dg_volume_integral_momx_1 = 0.0;
  volume_integral->dg_volume_integral_momx_2 = 0.0;
  volume_integral->dg_volume_integral_momx_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr402) + (expr1 * expr11 * 1.0 * 1.0 *
    expr403) + (expr1 * expr1 * 1.0 * 1.0 * expr404) + (expr11 * expr1 * 1.0 * 1.0 * expr405) + (expr11 * expr11 * 1.0 *
    1.0 * expr406) + (expr11 * expr1 * 1.0 * 1.0 * expr407) + (expr1 * expr1 * 1.0 * 1.0 * expr408) + (expr1 * expr11 *
    1.0 * 1.0 * expr409) + (expr1 * expr1 * 1.0 * 1.0 * expr410));
  volume_integral->dg_volume_integral_momx_4 = ((expr1 * expr1 * 1.0 * expr4 * expr402) + (expr1 * expr11 * 1.0 * expr4
    * expr403) + (expr1 * expr1 * 1.0 * expr4 * expr404) + (expr1 * expr1 * 1.0 * expr3 * expr408) + (expr1 * expr11 *
    1.0 * expr3 * expr409) + (expr1 * expr1 * 1.0 * expr3 * expr410));
  volume_integral->dg_volume_integral_momx_5 = ((expr1 * expr1 * 1.0 * expr6 * expr402) + (expr1 * expr11 * 1.0 * expr6
    * expr403) + (expr1 * expr1 * 1.0 * expr6 * expr404) + (expr11 * expr1 * 1.0 * expr13 * expr405) + (expr11 * expr11
    * 1.0 * expr13 * expr406) + (expr11 * expr1 * 1.0 * expr13 * expr407) + (expr1 * expr1 * 1.0 * expr17 * expr408) +
    (expr1 * expr11 * 1.0 * expr17 * expr409) + (expr1 * expr1 * 1.0 * expr17 * expr410));
  volume_integral->dg_volume_integral_momx_6 = ((expr1 * expr1 * expr389 * 1.0 * expr402) + (expr1 * expr1 * expr390 *
    1.0 * expr404) + (expr11 * expr1 * expr389 * 1.0 * expr405) + (expr11 * expr1 * expr390 * 1.0 * expr407) + (expr1 *
    expr1 * expr389 * 1.0 * expr408) + (expr1 * expr1 * expr390 * 1.0 * expr410));
  volume_integral->dg_volume_integral_momx_7 = ((expr1 * expr1 * expr389 * expr4 * expr402) + (expr1 * expr1 * expr390 *
    expr4 * expr404) + (expr1 * expr1 * expr389 * expr3 * expr408) + (expr1 * expr1 * expr390 * expr3 * expr410));
  volume_integral->dg_volume_integral_momx_8 = ((expr1 * expr1 * expr389 * expr6 * expr402) + (expr1 * expr1 * expr390 *
    expr6 * expr404) + (expr11 * expr1 * expr389 * expr13 * expr405) + (expr11 * expr1 * expr390 * expr13 * expr407) +
    (expr1 * expr1 * expr389 * expr17 * expr408) + (expr1 * expr1 * expr390 * expr17 * expr410));

  volume_integral->dg_volume_integral_momy_0 = 0.0;
  volume_integral->dg_volume_integral_momy_1 = 0.0;
  volume_integral->dg_volume_integral_momy_2 = 0.0;
  volume_integral->dg_volume_integral_momy_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr411) + (expr1 * expr11 * 1.0 * 1.0 *
    expr412) + (expr1 * expr1 * 1.0 * 1.0 * expr413) + (expr11 * expr1 * 1.0 * 1.0 * expr414) + (expr11 * expr11 * 1.0 *
    1.0 * expr415) + (expr11 * expr1 * 1.0 * 1.0 * expr416) + (expr1 * expr1 * 1.0 * 1.0 * expr417) + (expr1 * expr11 *
    1.0 * 1.0 * expr418) + (expr1 * expr1 * 1.0 * 1.0 * expr419));
  volume_integral->dg_volume_integral_momy_4 = ((expr1 * expr1 * 1.0 * expr4 * expr411) + (expr1 * expr11 * 1.0 * expr4
    * expr412) + (expr1 * expr1 * 1.0 * expr4 * expr413) + (expr1 * expr1 * 1.0 * expr3 * expr417) + (expr1 * expr11 *
    1.0 * expr3 * expr418) + (expr1 * expr1 * 1.0 * expr3 * expr419));
  volume_integral->dg_volume_integral_momy_5 = ((expr1 * expr1 * 1.0 * expr6 * expr411) + (expr1 * expr11 * 1.0 * expr6
    * expr412) + (expr1 * expr1 * 1.0 * expr6 * expr413) + (expr11 * expr1 * 1.0 * expr13 * expr414) + (expr11 * expr11
    * 1.0 * expr13 * expr415) + (expr11 * expr1 * 1.0 * expr13 * expr416) + (expr1 * expr1 * 1.0 * expr17 * expr417) +
    (expr1 * expr11 * 1.0 * expr17 * expr418) + (expr1 * expr1 * 1.0 * expr17 * expr419));
  volume_integral->dg_volume_integral_momy_6 = ((expr1 * expr1 * expr389 * 1.0 * expr411) + (expr1 * expr1 * expr390 *
    1.0 * expr413) + (expr11 * expr1 * expr389 * 1.0 * expr414) + (expr11 * expr1 * expr390 * 1.0 * expr416) + (expr1 *
    expr1 * expr389 * 1.0 * expr417) + (expr1 * expr1 * expr390 * 1.0 * expr419));
  volume_integral->dg_volume_integral_momy_7 = ((expr1 * expr1 * expr389 * expr4 * expr411) + (expr1 * expr1 * expr390 *
    expr4 * expr413) + (expr1 * expr1 * expr389 * expr3 * expr417) + (expr1 * expr1 * expr390 * expr3 * expr419));
  volume_integral->dg_volume_integral_momy_8 = ((expr1 * expr1 * expr389 * expr6 * expr411) + (expr1 * expr1 * expr390 *
    expr6 * expr413) + (expr11 * expr1 * expr389 * expr13 * expr414) + (expr11 * expr1 * expr390 * expr13 * expr416) +
    (expr1 * expr1 * expr389 * expr17 * expr417) + (expr1 * expr1 * expr390 * expr17 * expr419));

  volume_integral->dg_volume_integral_momz_0 = 0.0;
  volume_integral->dg_volume_integral_momz_1 = 0.0;
  volume_integral->dg_volume_integral_momz_2 = 0.0;
  volume_integral->dg_volume_integral_momz_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr420) + (expr1 * expr11 * 1.0 * 1.0 *
    expr421) + (expr1 * expr1 * 1.0 * 1.0 * expr422) + (expr11 * expr1 * 1.0 * 1.0 * expr423) + (expr11 * expr11 * 1.0 *
    1.0 * expr424) + (expr11 * expr1 * 1.0 * 1.0 * expr425) + (expr1 * expr1 * 1.0 * 1.0 * expr426) + (expr1 * expr11 *
    1.0 * 1.0 * expr427) + (expr1 * expr1 * 1.0 * 1.0 * expr428));
  volume_integral->dg_volume_integral_momz_4 = ((expr1 * expr1 * 1.0 * expr4 * expr420) + (expr1 * expr11 * 1.0 * expr4
    * expr421) + (expr1 * expr1 * 1.0 * expr4 * expr422) + (expr1 * expr1 * 1.0 * expr3 * expr426) + (expr1 * expr11 *
    1.0 * expr3 * expr427) + (expr1 * expr1 * 1.0 * expr3 * expr428));
  volume_integral->dg_volume_integral_momz_5 = ((expr1 * expr1 * 1.0 * expr6 * expr420) + (expr1 * expr11 * 1.0 * expr6
    * expr421) + (expr1 * expr1 * 1.0 * expr6 * expr422) + (expr11 * expr1 * 1.0 * expr13 * expr423) + (expr11 * expr11
    * 1.0 * expr13 * expr424) + (expr11 * expr1 * 1.0 * expr13 * expr425) + (expr1 * expr1 * 1.0 * expr17 * expr426) +
    (expr1 * expr11 * 1.0 * expr17 * expr427) + (expr1 * expr1 * 1.0 * expr17 * expr428));
  volume_integral->dg_volume_integral_momz_6 = ((expr1 * expr1 * expr389 * 1.0 * expr420) + (expr1 * expr1 * expr390 *
    1.0 * expr422) + (expr11 * expr1 * expr389 * 1.0 * expr423) + (expr11 * expr1 * expr390 * 1.0 * expr425) + (expr1 *
    expr1 * expr389 * 1.0 * expr426) + (expr1 * expr1 * expr390 * 1.0 * expr428));
  volume_integral->dg_volume_integral_momz_7 = ((expr1 * expr1 * expr389 * expr4 * expr420) + (expr1 * expr1 * expr390 *
    expr4 * expr422) + (expr1 * expr1 * expr389 * expr3 * expr426) + (expr1 * expr1 * expr390 * expr3 * expr428));
  volume_integral->dg_volume_integral_momz_8 = ((expr1 * expr1 * expr389 * expr6 * expr420) + (expr1 * expr1 * expr390 *
    expr6 * expr422) + (expr11 * expr1 * expr389 * expr13 * expr423) + (expr11 * expr1 * expr390 * expr13 * expr425) +
    (expr1 * expr1 * expr389 * expr17 * expr426) + (expr1 * expr1 * expr390 * expr17 * expr428));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;
  volume_integral->dg_volume_integral_Bx_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr429) + (expr1 * expr11 * 1.0 * 1.0 *
    expr430) + (expr1 * expr1 * 1.0 * 1.0 * expr431) + (expr11 * expr1 * 1.0 * 1.0 * expr432) + (expr11 * expr11 * 1.0 *
    1.0 * expr433) + (expr11 * expr1 * 1.0 * 1.0 * expr434) + (expr1 * expr1 * 1.0 * 1.0 * expr435) + (expr1 * expr11 *
    1.0 * 1.0 * expr436) + (expr1 * expr1 * 1.0 * 1.0 * expr437));
  volume_integral->dg_volume_integral_Bx_4 = ((expr1 * expr1 * 1.0 * expr4 * expr429) + (expr1 * expr11 * 1.0 * expr4 *
    expr430) + (expr1 * expr1 * 1.0 * expr4 * expr431) + (expr1 * expr1 * 1.0 * expr3 * expr435) + (expr1 * expr11 * 1.0
    * expr3 * expr436) + (expr1 * expr1 * 1.0 * expr3 * expr437));
  volume_integral->dg_volume_integral_Bx_5 = ((expr1 * expr1 * 1.0 * expr6 * expr429) + (expr1 * expr11 * 1.0 * expr6 *
    expr430) + (expr1 * expr1 * 1.0 * expr6 * expr431) + (expr11 * expr1 * 1.0 * expr13 * expr432) + (expr11 * expr11 *
    1.0 * expr13 * expr433) + (expr11 * expr1 * 1.0 * expr13 * expr434) + (expr1 * expr1 * 1.0 * expr17 * expr435) +
    (expr1 * expr11 * 1.0 * expr17 * expr436) + (expr1 * expr1 * 1.0 * expr17 * expr437));
  volume_integral->dg_volume_integral_Bx_6 = ((expr1 * expr1 * expr389 * 1.0 * expr429) + (expr1 * expr1 * expr390 * 1.0
    * expr431) + (expr11 * expr1 * expr389 * 1.0 * expr432) + (expr11 * expr1 * expr390 * 1.0 * expr434) + (expr1 *
    expr1 * expr389 * 1.0 * expr435) + (expr1 * expr1 * expr390 * 1.0 * expr437));
  volume_integral->dg_volume_integral_Bx_7 = ((expr1 * expr1 * expr389 * expr4 * expr429) + (expr1 * expr1 * expr390 *
    expr4 * expr431) + (expr1 * expr1 * expr389 * expr3 * expr435) + (expr1 * expr1 * expr390 * expr3 * expr437));
  volume_integral->dg_volume_integral_Bx_8 = ((expr1 * expr1 * expr389 * expr6 * expr429) + (expr1 * expr1 * expr390 *
    expr6 * expr431) + (expr11 * expr1 * expr389 * expr13 * expr432) + (expr11 * expr1 * expr390 * expr13 * expr434) +
    (expr1 * expr1 * expr389 * expr17 * expr435) + (expr1 * expr1 * expr390 * expr17 * expr437));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = 0.0;
  volume_integral->dg_volume_integral_By_2 = 0.0;
  volume_integral->dg_volume_integral_By_3 = expr288;
  volume_integral->dg_volume_integral_By_4 = (expr393 + (expr1 * expr11 * 1.0 * expr4 * expr274) + (expr1 * expr1 * 1.0
    * expr4 * expr277) + (expr1 * expr1 * 1.0 * expr3 * expr285) + (expr1 * expr11 * 1.0 * expr3 * expr286) + expr394);
  volume_integral->dg_volume_integral_By_5 = (expr397 + (expr1 * expr11 * 1.0 * expr6 * expr274) + (expr1 * expr1 * 1.0
    * expr6 * expr277) + (expr11 * expr1 * 1.0 * expr13 * expr280) + expr398 + (expr11 * expr1 * 1.0 * expr13 * expr282)
    + (expr1 * expr1 * 1.0 * expr17 * expr285) + (expr1 * expr11 * 1.0 * expr17 * expr286) + expr399);
  volume_integral->dg_volume_integral_By_6 = (expr391 + (expr1 * expr1 * expr390 * 1.0 * expr277) + (expr11 * expr1 *
    expr389 * 1.0 * expr280) + (expr11 * expr1 * expr390 * 1.0 * expr282) + (expr1 * expr1 * expr389 * 1.0 * expr285) +
    expr392);
  volume_integral->dg_volume_integral_By_7 = (expr395 + (expr1 * expr1 * expr390 * expr4 * expr277) + (expr1 * expr1 *
    expr389 * expr3 * expr285) + expr396);
  volume_integral->dg_volume_integral_By_8 = (expr400 + (expr1 * expr1 * expr390 * expr6 * expr277) + (expr11 * expr1 *
    expr389 * expr13 * expr280) + (expr11 * expr1 * expr390 * expr13 * expr282) + (expr1 * expr1 * expr389 * expr17 *
    expr285) + expr401);

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = 0.0;
  volume_integral->dg_volume_integral_Bz_2 = 0.0;
  volume_integral->dg_volume_integral_Bz_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr438) + (expr1 * expr11 * 1.0 * 1.0 *
    expr439) + (expr1 * expr1 * 1.0 * 1.0 * expr440) + (expr11 * expr1 * 1.0 * 1.0 * expr441) + (expr11 * expr11 * 1.0 *
    1.0 * expr442) + (expr11 * expr1 * 1.0 * 1.0 * expr443) + (expr1 * expr1 * 1.0 * 1.0 * expr444) + (expr1 * expr11 *
    1.0 * 1.0 * expr445) + (expr1 * expr1 * 1.0 * 1.0 * expr446));
  volume_integral->dg_volume_integral_Bz_4 = ((expr1 * expr1 * 1.0 * expr4 * expr438) + (expr1 * expr11 * 1.0 * expr4 *
    expr439) + (expr1 * expr1 * 1.0 * expr4 * expr440) + (expr1 * expr1 * 1.0 * expr3 * expr444) + (expr1 * expr11 * 1.0
    * expr3 * expr445) + (expr1 * expr1 * 1.0 * expr3 * expr446));
  volume_integral->dg_volume_integral_Bz_5 = ((expr1 * expr1 * 1.0 * expr6 * expr438) + (expr1 * expr11 * 1.0 * expr6 *
    expr439) + (expr1 * expr1 * 1.0 * expr6 * expr440) + (expr11 * expr1 * 1.0 * expr13 * expr441) + (expr11 * expr11 *
    1.0 * expr13 * expr442) + (expr11 * expr1 * 1.0 * expr13 * expr443) + (expr1 * expr1 * 1.0 * expr17 * expr444) +
    (expr1 * expr11 * 1.0 * expr17 * expr445) + (expr1 * expr1 * 1.0 * expr17 * expr446));
  volume_integral->dg_volume_integral_Bz_6 = ((expr1 * expr1 * expr389 * 1.0 * expr438) + (expr1 * expr1 * expr390 * 1.0
    * expr440) + (expr11 * expr1 * expr389 * 1.0 * expr441) + (expr11 * expr1 * expr390 * 1.0 * expr443) + (expr1 *
    expr1 * expr389 * 1.0 * expr444) + (expr1 * expr1 * expr390 * 1.0 * expr446));
  volume_integral->dg_volume_integral_Bz_7 = ((expr1 * expr1 * expr389 * expr4 * expr438) + (expr1 * expr1 * expr390 *
    expr4 * expr440) + (expr1 * expr1 * expr389 * expr3 * expr444) + (expr1 * expr1 * expr390 * expr3 * expr446));
  volume_integral->dg_volume_integral_Bz_8 = ((expr1 * expr1 * expr389 * expr6 * expr438) + (expr1 * expr1 * expr390 *
    expr6 * expr440) + (expr11 * expr1 * expr389 * expr13 * expr441) + (expr11 * expr1 * expr390 * expr13 * expr443) +
    (expr1 * expr1 * expr389 * expr17 * expr444) + (expr1 * expr1 * expr390 * expr17 * expr446));

  volume_integral->dg_volume_integral_energy_0 = 0.0;
  volume_integral->dg_volume_integral_energy_1 = 0.0;
  volume_integral->dg_volume_integral_energy_2 = 0.0;
  volume_integral->dg_volume_integral_energy_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr447) + (expr1 * expr11 * 1.0 * 1.0 *
    expr448) + (expr1 * expr1 * 1.0 * 1.0 * expr449) + (expr11 * expr1 * 1.0 * 1.0 * expr450) + (expr11 * expr11 * 1.0 *
    1.0 * expr451) + (expr11 * expr1 * 1.0 * 1.0 * expr452) + (expr1 * expr1 * 1.0 * 1.0 * expr453) + (expr1 * expr11 *
    1.0 * 1.0 * expr454) + (expr1 * expr1 * 1.0 * 1.0 * expr455));
  volume_integral->dg_volume_integral_energy_4 = ((expr1 * expr1 * 1.0 * expr4 * expr447) + (expr1 * expr11 * 1.0 *
    expr4 * expr448) + (expr1 * expr1 * 1.0 * expr4 * expr449) + (expr1 * expr1 * 1.0 * expr3 * expr453) + (expr1 *
    expr11 * 1.0 * expr3 * expr454) + (expr1 * expr1 * 1.0 * expr3 * expr455));
  volume_integral->dg_volume_integral_energy_5 = ((expr1 * expr1 * 1.0 * expr6 * expr447) + (expr1 * expr11 * 1.0 *
    expr6 * expr448) + (expr1 * expr1 * 1.0 * expr6 * expr449) + (expr11 * expr1 * 1.0 * expr13 * expr450) + (expr11 *
    expr11 * 1.0 * expr13 * expr451) + (expr11 * expr1 * 1.0 * expr13 * expr452) + (expr1 * expr1 * 1.0 * expr17 *
    expr453) + (expr1 * expr11 * 1.0 * expr17 * expr454) + (expr1 * expr1 * 1.0 * expr17 * expr455));
  volume_integral->dg_volume_integral_energy_6 = ((expr1 * expr1 * expr389 * 1.0 * expr447) + (expr1 * expr1 * expr390 *
    1.0 * expr449) + (expr11 * expr1 * expr389 * 1.0 * expr450) + (expr11 * expr1 * expr390 * 1.0 * expr452) + (expr1 *
    expr1 * expr389 * 1.0 * expr453) + (expr1 * expr1 * expr390 * 1.0 * expr455));
  volume_integral->dg_volume_integral_energy_7 = ((expr1 * expr1 * expr389 * expr4 * expr447) + (expr1 * expr1 * expr390
    * expr4 * expr449) + (expr1 * expr1 * expr389 * expr3 * expr453) + (expr1 * expr1 * expr390 * expr3 * expr455));
  volume_integral->dg_volume_integral_energy_8 = ((expr1 * expr1 * expr389 * expr6 * expr447) + (expr1 * expr1 * expr390
    * expr6 * expr449) + (expr11 * expr1 * expr389 * expr13 * expr450) + (expr11 * expr1 * expr390 * expr13 * expr452) +
    (expr1 * expr1 * expr389 * expr17 * expr453) + (expr1 * expr1 * expr390 * expr17 * expr455));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = 0.0;
  volume_integral->dg_volume_integral_psi_2 = 0.0;
  volume_integral->dg_volume_integral_psi_3 = ((expr1 * expr1 * 1.0 * 1.0 * expr456) + (expr1 * expr11 * 1.0 * 1.0 *
    expr457) + (expr1 * expr1 * 1.0 * 1.0 * expr458) + (expr11 * expr1 * 1.0 * 1.0 * expr459) + (expr11 * expr11 * 1.0 *
    1.0 * expr460) + (expr11 * expr1 * 1.0 * 1.0 * expr461) + (expr1 * expr1 * 1.0 * 1.0 * expr462) + (expr1 * expr11 *
    1.0 * 1.0 * expr463) + (expr1 * expr1 * 1.0 * 1.0 * expr464));
  volume_integral->dg_volume_integral_psi_4 = ((expr1 * expr1 * 1.0 * expr4 * expr456) + (expr1 * expr11 * 1.0 * expr4 *
    expr457) + (expr1 * expr1 * 1.0 * expr4 * expr458) + (expr1 * expr1 * 1.0 * expr3 * expr462) + (expr1 * expr11 * 1.0
    * expr3 * expr463) + (expr1 * expr1 * 1.0 * expr3 * expr464));
  volume_integral->dg_volume_integral_psi_5 = ((expr1 * expr1 * 1.0 * expr6 * expr456) + (expr1 * expr11 * 1.0 * expr6 *
    expr457) + (expr1 * expr1 * 1.0 * expr6 * expr458) + (expr11 * expr1 * 1.0 * expr13 * expr459) + (expr11 * expr11 *
    1.0 * expr13 * expr460) + (expr11 * expr1 * 1.0 * expr13 * expr461) + (expr1 * expr1 * 1.0 * expr17 * expr462) +
    (expr1 * expr11 * 1.0 * expr17 * expr463) + (expr1 * expr1 * 1.0 * expr17 * expr464));
  volume_integral->dg_volume_integral_psi_6 = ((expr1 * expr1 * expr389 * 1.0 * expr456) + (expr1 * expr1 * expr390 *
    1.0 * expr458) + (expr11 * expr1 * expr389 * 1.0 * expr459) + (expr11 * expr1 * expr390 * 1.0 * expr461) + (expr1 *
    expr1 * expr389 * 1.0 * expr462) + (expr1 * expr1 * expr390 * 1.0 * expr464));
  volume_integral->dg_volume_integral_psi_7 = ((expr1 * expr1 * expr389 * expr4 * expr456) + (expr1 * expr1 * expr390 *
    expr4 * expr458) + (expr1 * expr1 * expr389 * expr3 * expr462) + (expr1 * expr1 * expr390 * expr3 * expr464));
  volume_integral->dg_volume_integral_psi_8 = ((expr1 * expr1 * expr389 * expr6 * expr456) + (expr1 * expr1 * expr390 *
    expr6 * expr458) + (expr11 * expr1 * expr389 * expr13 * expr459) + (expr11 * expr1 * expr390 * expr13 * expr461) +
    (expr1 * expr1 * expr389 * expr17 * expr462) + (expr1 * expr1 * expr390 * expr17 * expr464));
}

static inline hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_volume_integrals_2D
create_volume_integrals()
{
  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_x_volume_integral;
  volume_integrals.y_volume_integral = hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_y_volume_integral;

  return volume_integrals;
}

static inline void
hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_evaluate_reference(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state,
    hyperbolic_ideal_mhd_2d_state *U_eval)
{
  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_basis x_basis;
  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_x_basis(xi, &x_basis);
  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_basis y_basis;
  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_y_basis(eta, &y_basis);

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

  U_eval->psi = 
    (dg_state->dg_state_psi_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_2 * x_basis.dg_basis_0 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_psi_3 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_4 * x_basis.dg_basis_1 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_5 * x_basis.dg_basis_1 * y_basis.dg_basis_2) + 
    (dg_state->dg_state_psi_6 * x_basis.dg_basis_2 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_7 * x_basis.dg_basis_2 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_8 * x_basis.dg_basis_2 * y_basis.dg_basis_2);
}

static inline void
hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_evaluate(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C,
  const hyperbolic_ideal_mhd_2d_coordinates *C_R, const hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state,
  hyperbolic_ideal_mhd_2d_state *U_eval)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;

  double xi = ((2.0 * x) - x_L - x_R) / (x_R - x_L);
  double eta = ((2.0 * y) - y_L - y_R) / (y_R - y_L);

  hyperbolic_ideal_mhd_2d_p2_modal_dg_hyperbolic_ideal_mhd_2d_evaluate_reference(xi, eta, dg_state, U_eval);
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
  double stage_psi;
} hyperbolic_ideal_mhd_2d_ssp_rk3_stage;

typedef struct {
  hyperbolic_ideal_mhd_2d_ssp_rk3_stage stage1;
  hyperbolic_ideal_mhd_2d_ssp_rk3_stage stage2;
  hyperbolic_ideal_mhd_2d_ssp_rk3_stage stage3;
} hyperbolic_ideal_mhd_2d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const hyperbolic_ideal_mhd_2d_coordinates *C0, const hyperbolic_ideal_mhd_2d_coordinates *C1,
    const hyperbolic_ideal_mhd_2d_coordinates *C2, const hyperbolic_ideal_mhd_2d_state *U0, const hyperbolic_ideal_mhd_2d_state *U1,
    const hyperbolic_ideal_mhd_2d_state *U2, const hyperbolic_ideal_mhd_2d_state *U0_RHS, const hyperbolic_ideal_mhd_2d_state *U1_RHS,
    const hyperbolic_ideal_mhd_2d_state *U2_RHS, const hyperbolic_ideal_mhd_2d_parameters *P, const double dt,
    hyperbolic_ideal_mhd_2d_ssp_rk3_stage_family *stage_family);
  void (*y_stage_family)(const hyperbolic_ideal_mhd_2d_coordinates *C0, const hyperbolic_ideal_mhd_2d_coordinates *C1,
    const hyperbolic_ideal_mhd_2d_coordinates *C2, const hyperbolic_ideal_mhd_2d_state *U0, const hyperbolic_ideal_mhd_2d_state *U1,
    const hyperbolic_ideal_mhd_2d_state *U2, const hyperbolic_ideal_mhd_2d_state *U0_RHS, const hyperbolic_ideal_mhd_2d_state *U1_RHS,
    const hyperbolic_ideal_mhd_2d_state *U2_RHS, const hyperbolic_ideal_mhd_2d_parameters *P, const double dt,
    hyperbolic_ideal_mhd_2d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const hyperbolic_ideal_mhd_2d_coordinates *C0, const hyperbolic_ideal_mhd_2d_coordinates *C1,
    const hyperbolic_ideal_mhd_2d_coordinates *C2, const hyperbolic_ideal_mhd_2d_state *U0, const hyperbolic_ideal_mhd_2d_state *U1,
    const hyperbolic_ideal_mhd_2d_state *U2, const hyperbolic_ideal_mhd_2d_state *U0_RHS, const hyperbolic_ideal_mhd_2d_state *U1_RHS,
    const hyperbolic_ideal_mhd_2d_state *U2_RHS, const hyperbolic_ideal_mhd_2d_parameters *P, const double dt,
    hyperbolic_ideal_mhd_2d_ssp_rk3_stage_family *stage_family);
} hyperbolic_ideal_mhd_2d_ssp_rk3_stages_2D;

static inline void
hyperbolic_ideal_mhd_2d_ssp_rk3_x_stage_family(const hyperbolic_ideal_mhd_2d_coordinates *C0, const hyperbolic_ideal_mhd_2d_coordinates *C1,
  const hyperbolic_ideal_mhd_2d_coordinates *C2, const hyperbolic_ideal_mhd_2d_state *U0, const hyperbolic_ideal_mhd_2d_state *U1,
  const hyperbolic_ideal_mhd_2d_state *U2, const hyperbolic_ideal_mhd_2d_state *U0_RHS, const hyperbolic_ideal_mhd_2d_state *U1_RHS,
  const hyperbolic_ideal_mhd_2d_state *U2_RHS, const hyperbolic_ideal_mhd_2d_parameters *P, const double dt,
  hyperbolic_ideal_mhd_2d_ssp_rk3_stage_family *stage_family)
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
  double psi0 = U0->psi;
  double psi1 = U1->psi;
  double psi2 = U2->psi;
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
  double psi0_rhs = U0_RHS->psi;
  double psi1_rhs = U1_RHS->psi;
  double psi2_rhs = U2_RHS->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

  stage_family->stage1.stage_rho = (rho0 + (dt * rho0_rhs));
  stage_family->stage1.stage_momx = (momx0 + (dt * momx0_rhs));
  stage_family->stage1.stage_momy = (momy0 + (dt * momy0_rhs));
  stage_family->stage1.stage_momz = (momz0 + (dt * momz0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_energy = (energy0 + (dt * energy0_rhs));
  stage_family->stage1.stage_psi = (psi0 + (dt * psi0_rhs));

  stage_family->stage2.stage_rho = ((0.75 * rho0) + (0.25 * (rho1 + (dt * rho1_rhs))));
  stage_family->stage2.stage_momx = ((0.75 * momx0) + (0.25 * (momx1 + (dt * momx1_rhs))));
  stage_family->stage2.stage_momy = ((0.75 * momy0) + (0.25 * (momy1 + (dt * momy1_rhs))));
  stage_family->stage2.stage_momz = ((0.75 * momz0) + (0.25 * (momz1 + (dt * momz1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));
  stage_family->stage2.stage_energy = ((0.75 * energy0) + (0.25 * (energy1 + (dt * energy1_rhs))));
  stage_family->stage2.stage_psi = ((0.75 * psi0) + (0.25 * (psi1 + (dt * psi1_rhs))));

  stage_family->stage3.stage_rho = (((1.0 / 3.0) * rho0) + ((2.0 / 3.0) * (rho2 + (dt * rho2_rhs))));
  stage_family->stage3.stage_momx = (((1.0 / 3.0) * momx0) + ((2.0 / 3.0) * (momx2 + (dt * momx2_rhs))));
  stage_family->stage3.stage_momy = (((1.0 / 3.0) * momy0) + ((2.0 / 3.0) * (momy2 + (dt * momy2_rhs))));
  stage_family->stage3.stage_momz = (((1.0 / 3.0) * momz0) + ((2.0 / 3.0) * (momz2 + (dt * momz2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
  stage_family->stage3.stage_energy = (((1.0 / 3.0) * energy0) + ((2.0 / 3.0) * (energy2 + (dt * energy2_rhs))));
  stage_family->stage3.stage_psi = (((1.0 / 3.0) * psi0) + ((2.0 / 3.0) * (psi2 + (dt * psi2_rhs))));
}

static inline void
hyperbolic_ideal_mhd_2d_ssp_rk3_y_stage_family(const hyperbolic_ideal_mhd_2d_coordinates *C0, const hyperbolic_ideal_mhd_2d_coordinates *C1,
  const hyperbolic_ideal_mhd_2d_coordinates *C2, const hyperbolic_ideal_mhd_2d_state *U0, const hyperbolic_ideal_mhd_2d_state *U1,
  const hyperbolic_ideal_mhd_2d_state *U2, const hyperbolic_ideal_mhd_2d_state *U0_RHS, const hyperbolic_ideal_mhd_2d_state *U1_RHS,
  const hyperbolic_ideal_mhd_2d_state *U2_RHS, const hyperbolic_ideal_mhd_2d_parameters *P, const double dt,
  hyperbolic_ideal_mhd_2d_ssp_rk3_stage_family *stage_family)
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
  double psi0 = U0->psi;
  double psi1 = U1->psi;
  double psi2 = U2->psi;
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
  double psi0_rhs = U0_RHS->psi;
  double psi1_rhs = U1_RHS->psi;
  double psi2_rhs = U2_RHS->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

  stage_family->stage1.stage_rho = (rho0 + (dt * rho0_rhs));
  stage_family->stage1.stage_momx = (momx0 + (dt * momx0_rhs));
  stage_family->stage1.stage_momy = (momy0 + (dt * momy0_rhs));
  stage_family->stage1.stage_momz = (momz0 + (dt * momz0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_energy = (energy0 + (dt * energy0_rhs));
  stage_family->stage1.stage_psi = (psi0 + (dt * psi0_rhs));

  stage_family->stage2.stage_rho = ((0.75 * rho0) + (0.25 * (rho1 + (dt * rho1_rhs))));
  stage_family->stage2.stage_momx = ((0.75 * momx0) + (0.25 * (momx1 + (dt * momx1_rhs))));
  stage_family->stage2.stage_momy = ((0.75 * momy0) + (0.25 * (momy1 + (dt * momy1_rhs))));
  stage_family->stage2.stage_momz = ((0.75 * momz0) + (0.25 * (momz1 + (dt * momz1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));
  stage_family->stage2.stage_energy = ((0.75 * energy0) + (0.25 * (energy1 + (dt * energy1_rhs))));
  stage_family->stage2.stage_psi = ((0.75 * psi0) + (0.25 * (psi1 + (dt * psi1_rhs))));

  stage_family->stage3.stage_rho = (((1.0 / 3.0) * rho0) + ((2.0 / 3.0) * (rho2 + (dt * rho2_rhs))));
  stage_family->stage3.stage_momx = (((1.0 / 3.0) * momx0) + ((2.0 / 3.0) * (momx2 + (dt * momx2_rhs))));
  stage_family->stage3.stage_momy = (((1.0 / 3.0) * momy0) + ((2.0 / 3.0) * (momy2 + (dt * momy2_rhs))));
  stage_family->stage3.stage_momz = (((1.0 / 3.0) * momz0) + ((2.0 / 3.0) * (momz2 + (dt * momz2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
  stage_family->stage3.stage_energy = (((1.0 / 3.0) * energy0) + ((2.0 / 3.0) * (energy2 + (dt * energy2_rhs))));
  stage_family->stage3.stage_psi = (((1.0 / 3.0) * psi0) + ((2.0 / 3.0) * (psi2 + (dt * psi2_rhs))));
}

static inline void
hyperbolic_ideal_mhd_2d_ssp_rk3_source_stage_family(const hyperbolic_ideal_mhd_2d_coordinates *C0, const hyperbolic_ideal_mhd_2d_coordinates *C1,
  const hyperbolic_ideal_mhd_2d_coordinates *C2, const hyperbolic_ideal_mhd_2d_state *U0, const hyperbolic_ideal_mhd_2d_state *U1,
  const hyperbolic_ideal_mhd_2d_state *U2, const hyperbolic_ideal_mhd_2d_state *U0_RHS, const hyperbolic_ideal_mhd_2d_state *U1_RHS,
  const hyperbolic_ideal_mhd_2d_state *U2_RHS, const hyperbolic_ideal_mhd_2d_parameters *P, const double dt,
  hyperbolic_ideal_mhd_2d_ssp_rk3_stage_family *stage_family)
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
  double psi0 = U0->psi;
  double psi1 = U1->psi;
  double psi2 = U2->psi;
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
  double psi0_rhs = U0_RHS->psi;
  double psi1_rhs = U1_RHS->psi;
  double psi2_rhs = U2_RHS->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

  stage_family->stage1.stage_rho = (rho0 + (dt * rho0_rhs));
  stage_family->stage1.stage_momx = (momx0 + (dt * momx0_rhs));
  stage_family->stage1.stage_momy = (momy0 + (dt * momy0_rhs));
  stage_family->stage1.stage_momz = (momz0 + (dt * momz0_rhs));
  stage_family->stage1.stage_Bx = (Bx0 + (dt * Bx0_rhs));
  stage_family->stage1.stage_By = (By0 + (dt * By0_rhs));
  stage_family->stage1.stage_Bz = (Bz0 + (dt * Bz0_rhs));
  stage_family->stage1.stage_energy = (energy0 + (dt * energy0_rhs));
  stage_family->stage1.stage_psi = (psi0 + (dt * psi0_rhs));

  stage_family->stage2.stage_rho = ((0.75 * rho0) + (0.25 * (rho1 + (dt * rho1_rhs))));
  stage_family->stage2.stage_momx = ((0.75 * momx0) + (0.25 * (momx1 + (dt * momx1_rhs))));
  stage_family->stage2.stage_momy = ((0.75 * momy0) + (0.25 * (momy1 + (dt * momy1_rhs))));
  stage_family->stage2.stage_momz = ((0.75 * momz0) + (0.25 * (momz1 + (dt * momz1_rhs))));
  stage_family->stage2.stage_Bx = ((0.75 * Bx0) + (0.25 * (Bx1 + (dt * Bx1_rhs))));
  stage_family->stage2.stage_By = ((0.75 * By0) + (0.25 * (By1 + (dt * By1_rhs))));
  stage_family->stage2.stage_Bz = ((0.75 * Bz0) + (0.25 * (Bz1 + (dt * Bz1_rhs))));
  stage_family->stage2.stage_energy = ((0.75 * energy0) + (0.25 * (energy1 + (dt * energy1_rhs))));
  stage_family->stage2.stage_psi = ((0.75 * psi0) + (0.25 * (psi1 + (dt * psi1_rhs))));

  stage_family->stage3.stage_rho = (((1.0 / 3.0) * rho0) + ((2.0 / 3.0) * (rho2 + (dt * rho2_rhs))));
  stage_family->stage3.stage_momx = (((1.0 / 3.0) * momx0) + ((2.0 / 3.0) * (momx2 + (dt * momx2_rhs))));
  stage_family->stage3.stage_momy = (((1.0 / 3.0) * momy0) + ((2.0 / 3.0) * (momy2 + (dt * momy2_rhs))));
  stage_family->stage3.stage_momz = (((1.0 / 3.0) * momz0) + ((2.0 / 3.0) * (momz2 + (dt * momz2_rhs))));
  stage_family->stage3.stage_Bx = (((1.0 / 3.0) * Bx0) + ((2.0 / 3.0) * (Bx2 + (dt * Bx2_rhs))));
  stage_family->stage3.stage_By = (((1.0 / 3.0) * By0) + ((2.0 / 3.0) * (By2 + (dt * By2_rhs))));
  stage_family->stage3.stage_Bz = (((1.0 / 3.0) * Bz0) + ((2.0 / 3.0) * (Bz2 + (dt * Bz2_rhs))));
  stage_family->stage3.stage_energy = (((1.0 / 3.0) * energy0) + ((2.0 / 3.0) * (energy2 + (dt * energy2_rhs))));
  stage_family->stage3.stage_psi = (((1.0 / 3.0) * psi0) + ((2.0 / 3.0) * (psi2 + (dt * psi2_rhs))));
}

static inline hyperbolic_ideal_mhd_2d_ssp_rk3_stages_2D
create_stages()
{
  hyperbolic_ideal_mhd_2d_ssp_rk3_stages_2D stages;

  stages.x_stage_family = hyperbolic_ideal_mhd_2d_ssp_rk3_x_stage_family;
  stages.y_stage_family = hyperbolic_ideal_mhd_2d_ssp_rk3_y_stage_family;
  stages.source_stage_family = hyperbolic_ideal_mhd_2d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
hyperbolic_ideal_mhd_2d_ssp_rk3_x_stages_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_state *U_RHS, const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_ssp_rk3_stage_family stage_family;
  hyperbolic_ideal_mhd_2d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
  double psi_stage1 = stage_family.stage1.stage_psi;
  double psi_stage2 = stage_family.stage2.stage_psi;
  double psi_stage3 = stage_family.stage3.stage_psi;

  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

  return ((fabs(rho_stage1 - rho) < 1.0e-8) && (fabs(rho_stage2 - rho) < 1.0e-8) && (fabs(rho_stage3 - rho) < 1.0e-8) &&
    (fabs(momx_stage1 - momx) < 1.0e-8) && (fabs(momx_stage2 - momx) < 1.0e-8) && (fabs(momx_stage3 - momx) < 1.0e-8) &&
    (fabs(momy_stage1 - momy) < 1.0e-8) && (fabs(momy_stage2 - momy) < 1.0e-8) && (fabs(momy_stage3 - momy) < 1.0e-8) &&
    (fabs(momz_stage1 - momz) < 1.0e-8) && (fabs(momz_stage2 - momz) < 1.0e-8) && (fabs(momz_stage3 - momz) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8) &&
    (fabs(energy_stage1 - energy) < 1.0e-8) && (fabs(energy_stage2 - energy) < 1.0e-8) && (fabs(energy_stage3 - energy) < 1.0e-8) &&
    (fabs(psi_stage1 - psi) < 1.0e-8) && (fabs(psi_stage2 - psi) < 1.0e-8) && (fabs(psi_stage3 - psi) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_2d_ssp_rk3_y_stages_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_state *U_RHS, const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_ssp_rk3_stage_family stage_family;
  hyperbolic_ideal_mhd_2d_ssp_rk3_y_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
  double psi_stage1 = stage_family.stage1.stage_psi;
  double psi_stage2 = stage_family.stage2.stage_psi;
  double psi_stage3 = stage_family.stage3.stage_psi;

  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

  return ((fabs(rho_stage1 - rho) < 1.0e-8) && (fabs(rho_stage2 - rho) < 1.0e-8) && (fabs(rho_stage3 - rho) < 1.0e-8) &&
    (fabs(momx_stage1 - momx) < 1.0e-8) && (fabs(momx_stage2 - momx) < 1.0e-8) && (fabs(momx_stage3 - momx) < 1.0e-8) &&
    (fabs(momy_stage1 - momy) < 1.0e-8) && (fabs(momy_stage2 - momy) < 1.0e-8) && (fabs(momy_stage3 - momy) < 1.0e-8) &&
    (fabs(momz_stage1 - momz) < 1.0e-8) && (fabs(momz_stage2 - momz) < 1.0e-8) && (fabs(momz_stage3 - momz) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8) &&
    (fabs(energy_stage1 - energy) < 1.0e-8) && (fabs(energy_stage2 - energy) < 1.0e-8) && (fabs(energy_stage3 - energy) < 1.0e-8) &&
    (fabs(psi_stage1 - psi) < 1.0e-8) && (fabs(psi_stage2 - psi) < 1.0e-8) && (fabs(psi_stage3 - psi) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_2d_ssp_rk3_source_stages_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_state *U_RHS, const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_ssp_rk3_stage_family stage_family;
  hyperbolic_ideal_mhd_2d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
  double psi_stage1 = stage_family.stage1.stage_psi;
  double psi_stage2 = stage_family.stage2.stage_psi;
  double psi_stage3 = stage_family.stage3.stage_psi;

  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

  return ((fabs(rho_stage1 - rho) < 1.0e-8) && (fabs(rho_stage2 - rho) < 1.0e-8) && (fabs(rho_stage3 - rho) < 1.0e-8) &&
    (fabs(momx_stage1 - momx) < 1.0e-8) && (fabs(momx_stage2 - momx) < 1.0e-8) && (fabs(momx_stage3 - momx) < 1.0e-8) &&
    (fabs(momy_stage1 - momy) < 1.0e-8) && (fabs(momy_stage2 - momy) < 1.0e-8) && (fabs(momy_stage3 - momy) < 1.0e-8) &&
    (fabs(momz_stage1 - momz) < 1.0e-8) && (fabs(momz_stage2 - momz) < 1.0e-8) && (fabs(momz_stage3 - momz) < 1.0e-8) &&
    (fabs(Bx_stage1 - Bx) < 1.0e-8) && (fabs(Bx_stage2 - Bx) < 1.0e-8) && (fabs(Bx_stage3 - Bx) < 1.0e-8) &&
    (fabs(By_stage1 - By) < 1.0e-8) && (fabs(By_stage2 - By) < 1.0e-8) && (fabs(By_stage3 - By) < 1.0e-8) &&
    (fabs(Bz_stage1 - Bz) < 1.0e-8) && (fabs(Bz_stage2 - Bz) < 1.0e-8) && (fabs(Bz_stage3 - Bz) < 1.0e-8) &&
    (fabs(energy_stage1 - energy) < 1.0e-8) && (fabs(energy_stage2 - energy) < 1.0e-8) && (fabs(energy_stage3 - energy) < 1.0e-8) &&
    (fabs(psi_stage1 - psi) < 1.0e-8) && (fabs(psi_stage2 - psi) < 1.0e-8) && (fabs(psi_stage3 - psi) < 1.0e-8));
}

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                    