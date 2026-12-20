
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
} hyperbolic_ideal_mhd_2d_hll_wave;

typedef struct {
  hyperbolic_ideal_mhd_2d_hll_wave wave1;
  hyperbolic_ideal_mhd_2d_hll_wave wave2;
} hyperbolic_ideal_mhd_2d_hll_wave_family;

typedef struct {
  void (*x_wave_family)(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
    const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
    const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_wave_family *wave_family);
  void (*y_wave_family)(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
    const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
    const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_wave_family *wave_family);
} hyperbolic_ideal_mhd_2d_hll_waves_2D;

static inline void
hyperbolic_ideal_mhd_2d_hll_x_wave_family(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_wave_family *wave_family)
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
hyperbolic_ideal_mhd_2d_hll_y_wave_family(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_wave_family *wave_family)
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

static inline hyperbolic_ideal_mhd_2d_hll_waves_2D
create_waves()
{
  hyperbolic_ideal_mhd_2d_hll_waves_2D waves;

  waves.x_wave_family = hyperbolic_ideal_mhd_2d_hll_x_wave_family;
  waves.y_wave_family = hyperbolic_ideal_mhd_2d_hll_y_wave_family;
  
  return waves;
}

static inline bool
hyperbolic_ideal_mhd_2d_hll_x_waves_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_x_wave_family(C, C, U, U, P, &wave_family);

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
hyperbolic_ideal_mhd_2d_hll_y_waves_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_y_wave_family(C, C, U, U, P, &wave_family);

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
hyperbolic_ideal_mhd_2d_hll_x_waves_valid(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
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

  hyperbolic_ideal_mhd_2d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
hyperbolic_ideal_mhd_2d_hll_y_waves_valid(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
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

  hyperbolic_ideal_mhd_2d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
} hyperbolic_ideal_mhd_2d_hll_speed_family;

typedef struct {
  void (*x_speed_family)(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
    const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
    const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_speed_family *speed_family);
  void (*y_speed_family)(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
    const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
    const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_speed_family *speed_family);
} hyperbolic_ideal_mhd_2d_hll_speeds_2D;

static inline void
hyperbolic_ideal_mhd_2d_hll_x_speed_family(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_speed_family *speed_family)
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
hyperbolic_ideal_mhd_2d_hll_y_speed_family(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_speed_family *speed_family)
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

static inline hyperbolic_ideal_mhd_2d_hll_speeds_2D
create_speeds()
{
  hyperbolic_ideal_mhd_2d_hll_speeds_2D speeds;

  speeds.x_speed_family = hyperbolic_ideal_mhd_2d_hll_x_speed_family;
  speeds.y_speed_family = hyperbolic_ideal_mhd_2d_hll_y_speed_family;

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
} hyperbolic_ideal_mhd_2d_hll_fluctuation;

typedef struct {
  void (*x_fluctuation)(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
    const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
    const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_fluctuation *fluctuation);
  void (*y_fluctuation)(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
    const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
    const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_fluctuation *fluctuation);
} hyperbolic_ideal_mhd_2d_hll_fluctuations_2D;

static inline void
hyperbolic_ideal_mhd_2d_hll_x_left_fluctuation(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_fluctuation *left_fluctuation)
{
  hyperbolic_ideal_mhd_2d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_2d_hll_speed_family speed_family;
  hyperbolic_ideal_mhd_2d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_2d_hll_y_left_fluctuation(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_fluctuation *left_fluctuation)
{
  hyperbolic_ideal_mhd_2d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_2d_hll_speed_family speed_family;
  hyperbolic_ideal_mhd_2d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_2d_hll_x_right_fluctuation(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_fluctuation *right_fluctuation)
{
  hyperbolic_ideal_mhd_2d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_2d_hll_speed_family speed_family;
  hyperbolic_ideal_mhd_2d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_2d_hll_y_right_fluctuation(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
  const hyperbolic_ideal_mhd_2d_state *U_L, const hyperbolic_ideal_mhd_2d_state *U_R,
  const hyperbolic_ideal_mhd_2d_parameters *P, hyperbolic_ideal_mhd_2d_hll_fluctuation *right_fluctuation)
{
  hyperbolic_ideal_mhd_2d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_2d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_2d_hll_speed_family speed_family;
  hyperbolic_ideal_mhd_2d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

static inline hyperbolic_ideal_mhd_2d_hll_fluctuations_2D
create_left_fluctuations()
{
  hyperbolic_ideal_mhd_2d_hll_fluctuations_2D left_fluctuations;

  left_fluctuations.x_fluctuation = hyperbolic_ideal_mhd_2d_hll_x_left_fluctuation;
  left_fluctuations.y_fluctuation = hyperbolic_ideal_mhd_2d_hll_y_left_fluctuation;

  return left_fluctuations;
}

static inline hyperbolic_ideal_mhd_2d_hll_fluctuations_2D
create_right_fluctuations()
{
  hyperbolic_ideal_mhd_2d_hll_fluctuations_2D right_fluctuations;

  right_fluctuations.x_fluctuation = hyperbolic_ideal_mhd_2d_hll_x_right_fluctuation;
  right_fluctuations.y_fluctuation = hyperbolic_ideal_mhd_2d_hll_y_right_fluctuation;

  return right_fluctuations;
}

static inline bool
hyperbolic_ideal_mhd_2d_hll_x_left_fluctuations_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_hll_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
hyperbolic_ideal_mhd_2d_hll_y_left_fluctuations_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_hll_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
hyperbolic_ideal_mhd_2d_hll_x_right_fluctuations_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_hll_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_2d_hll_y_right_fluctuations_consistent(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_state *U,
  const hyperbolic_ideal_mhd_2d_parameters *P)
{
  hyperbolic_ideal_mhd_2d_hll_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_2d_hll_x_fluctuations_valid(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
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

  hyperbolic_ideal_mhd_2d_hll_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_ideal_mhd_2d_hll_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_2d_hll_y_fluctuations_valid(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C_R,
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

  hyperbolic_ideal_mhd_2d_hll_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_ideal_mhd_2d_hll_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_2d_hll_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
  double dg_state_momx_0;
  double dg_state_momx_1;
  double dg_state_momx_2;
  double dg_state_momx_3;
  double dg_state_momy_0;
  double dg_state_momy_1;
  double dg_state_momy_2;
  double dg_state_momy_3;
  double dg_state_momz_0;
  double dg_state_momz_1;
  double dg_state_momz_2;
  double dg_state_momz_3;
  double dg_state_Bx_0;
  double dg_state_Bx_1;
  double dg_state_Bx_2;
  double dg_state_Bx_3;
  double dg_state_By_0;
  double dg_state_By_1;
  double dg_state_By_2;
  double dg_state_By_3;
  double dg_state_Bz_0;
  double dg_state_Bz_1;
  double dg_state_Bz_2;
  double dg_state_Bz_3;
  double dg_state_energy_0;
  double dg_state_energy_1;
  double dg_state_energy_2;
  double dg_state_energy_3;
  double dg_state_psi_0;
  double dg_state_psi_1;
  double dg_state_psi_2;
  double dg_state_psi_3;
} hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
} hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_basis;

typedef struct {
  void (*x_basis)(const double xi, hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_basis *basis);
  void (*y_basis)(const double eta, hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_basis *basis);
} hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_basis_2D;

static inline void
hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_x_basis(const double xi, hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
}

static inline void
hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_y_basis(const double eta, hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = eta;
}

static inline hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_basis_2D
create_basis()
{
  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_basis_2D basis;

  basis.x_basis = hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_x_basis;
  basis.y_basis = hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_y_basis;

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
} hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state, hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction *dg_reconstruction);
  void (*y_dg_reconstruction)(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state, hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction *dg_reconstruction);
} hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction_2D;

static inline void
hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_x_left_reconstruction(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_coordinates *C,
  const hyperbolic_ideal_mhd_2d_parameters *P, const hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state,
  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction *left_reconstruction)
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
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momx_3 = dg_state->dg_state_momx_3;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momy_3 = dg_state->dg_state_momy_3;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double momz_3 = dg_state->dg_state_momz_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double energy_3 = dg_state->dg_state_energy_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;

  left_reconstruction->dg_reconstruction_rho = ((rho_0 - rho_1) + (eta * (rho_2 - rho_3)));
  left_reconstruction->dg_reconstruction_momx = ((momx_0 - momx_1) + (eta * (momx_2 - momx_3)));
  left_reconstruction->dg_reconstruction_momy = ((momy_0 - momy_1) + (eta * (momy_2 - momy_3)));
  left_reconstruction->dg_reconstruction_momz = ((momz_0 - momz_1) + (eta * (momz_2 - momz_3)));
  left_reconstruction->dg_reconstruction_Bx = ((Bx_0 - Bx_1) + (eta * (Bx_2 - Bx_3)));
  left_reconstruction->dg_reconstruction_By = ((By_0 - By_1) + (eta * (By_2 - By_3)));
  left_reconstruction->dg_reconstruction_Bz = ((Bz_0 - Bz_1) + (eta * (Bz_2 - Bz_3)));
  left_reconstruction->dg_reconstruction_energy = ((energy_0 - energy_1) + (eta * (energy_2 - energy_3)));
  left_reconstruction->dg_reconstruction_psi = ((psi_0 - psi_1) + (eta * (psi_2 - psi_3)));
}

static inline void
hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_y_left_reconstruction(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_coordinates *C,
  const hyperbolic_ideal_mhd_2d_parameters *P, const hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state,
  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction *left_reconstruction)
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
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momx_3 = dg_state->dg_state_momx_3;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momy_3 = dg_state->dg_state_momy_3;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double momz_3 = dg_state->dg_state_momz_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double energy_3 = dg_state->dg_state_energy_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;

  left_reconstruction->dg_reconstruction_rho = ((rho_0 - rho_2) + (xi * (rho_1 - rho_3)));
  left_reconstruction->dg_reconstruction_momx = ((momx_0 - momx_2) + (xi * (momx_1 - momx_3)));
  left_reconstruction->dg_reconstruction_momy = ((momy_0 - momy_2) + (xi * (momy_1 - momy_3)));
  left_reconstruction->dg_reconstruction_momz = ((momz_0 - momz_2) + (xi * (momz_1 - momz_3)));
  left_reconstruction->dg_reconstruction_Bx = ((Bx_0 - Bx_2) + (xi * (Bx_1 - Bx_3)));
  left_reconstruction->dg_reconstruction_By = ((By_0 - By_2) + (xi * (By_1 - By_3)));
  left_reconstruction->dg_reconstruction_Bz = ((Bz_0 - Bz_2) + (xi * (Bz_1 - Bz_3)));
  left_reconstruction->dg_reconstruction_energy = ((energy_0 - energy_2) + (xi * (energy_1 - energy_3)));
  left_reconstruction->dg_reconstruction_psi = ((psi_0 - psi_2) + (xi * (psi_1 - psi_3)));
}

static inline void
hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_x_right_reconstruction(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_coordinates *C,
  const hyperbolic_ideal_mhd_2d_parameters *P, const hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state,
  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction *right_reconstruction)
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
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momx_3 = dg_state->dg_state_momx_3;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momy_3 = dg_state->dg_state_momy_3;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double momz_3 = dg_state->dg_state_momz_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double energy_3 = dg_state->dg_state_energy_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;

  right_reconstruction->dg_reconstruction_rho = ((rho_0 + rho_1) + (eta * (rho_2 + rho_3)));
  right_reconstruction->dg_reconstruction_momx = ((momx_0 + momx_1) + (eta * (momx_2 + momx_3)));
  right_reconstruction->dg_reconstruction_momy = ((momy_0 + momy_1) + (eta * (momy_2 + momy_3)));
  right_reconstruction->dg_reconstruction_momz = ((momz_0 + momz_1) + (eta * (momz_2 + momz_3)));
  right_reconstruction->dg_reconstruction_Bx = ((Bx_0 + Bx_1) + (eta * (Bx_2 + Bx_3)));
  right_reconstruction->dg_reconstruction_By = ((By_0 + By_1) + (eta * (By_2 + By_3)));
  right_reconstruction->dg_reconstruction_Bz = ((Bz_0 + Bz_1) + (eta * (Bz_2 + Bz_3)));
  right_reconstruction->dg_reconstruction_energy = ((energy_0 + energy_1) + (eta * (energy_2 + energy_3)));
  right_reconstruction->dg_reconstruction_psi = ((psi_0 + psi_1) + (eta * (psi_2 + psi_3)));
}

static inline void
hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_y_right_reconstruction(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_coordinates *C,
  const hyperbolic_ideal_mhd_2d_parameters *P, const hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state,
  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction *right_reconstruction)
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
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momx_3 = dg_state->dg_state_momx_3;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momy_3 = dg_state->dg_state_momy_3;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double momz_3 = dg_state->dg_state_momz_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double energy_3 = dg_state->dg_state_energy_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;

  right_reconstruction->dg_reconstruction_rho = ((rho_0 + rho_2) + (xi * (rho_1 + rho_3)));
  right_reconstruction->dg_reconstruction_momx = ((momx_0 + momx_2) + (xi * (momx_1 + momx_3)));
  right_reconstruction->dg_reconstruction_momy = ((momy_0 + momy_2) + (xi * (momy_1 + momy_3)));
  right_reconstruction->dg_reconstruction_momz = ((momz_0 + momz_2) + (xi * (momz_1 + momz_3)));
  right_reconstruction->dg_reconstruction_Bx = ((Bx_0 + Bx_2) + (xi * (Bx_1 + Bx_3)));
  right_reconstruction->dg_reconstruction_By = ((By_0 + By_2) + (xi * (By_1 + By_3)));
  right_reconstruction->dg_reconstruction_Bz = ((Bz_0 + Bz_2) + (xi * (Bz_1 + Bz_3)));
  right_reconstruction->dg_reconstruction_energy = ((energy_0 + energy_2) + (xi * (energy_1 + energy_3)));
  right_reconstruction->dg_reconstruction_psi = ((psi_0 + psi_2) + (xi * (psi_1 + psi_3)));
}

static inline hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction_2D
create_left_reconstruction()
{
  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction_2D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_x_left_reconstruction;
  left_reconstruction.y_dg_reconstruction = hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_y_left_reconstruction;

  return left_reconstruction;
}

static inline hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction_2D
create_right_reconstruction()
{
  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_reconstruction_2D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_x_right_reconstruction;
  right_reconstruction.y_dg_reconstruction = hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_y_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_rho_0;
  double dg_volume_integral_rho_1;
  double dg_volume_integral_rho_2;
  double dg_volume_integral_rho_3;
  double dg_volume_integral_momx_0;
  double dg_volume_integral_momx_1;
  double dg_volume_integral_momx_2;
  double dg_volume_integral_momx_3;
  double dg_volume_integral_momy_0;
  double dg_volume_integral_momy_1;
  double dg_volume_integral_momy_2;
  double dg_volume_integral_momy_3;
  double dg_volume_integral_momz_0;
  double dg_volume_integral_momz_1;
  double dg_volume_integral_momz_2;
  double dg_volume_integral_momz_3;
  double dg_volume_integral_Bx_0;
  double dg_volume_integral_Bx_1;
  double dg_volume_integral_Bx_2;
  double dg_volume_integral_Bx_3;
  double dg_volume_integral_By_0;
  double dg_volume_integral_By_1;
  double dg_volume_integral_By_2;
  double dg_volume_integral_By_3;
  double dg_volume_integral_Bz_0;
  double dg_volume_integral_Bz_1;
  double dg_volume_integral_Bz_2;
  double dg_volume_integral_Bz_3;
  double dg_volume_integral_energy_0;
  double dg_volume_integral_energy_1;
  double dg_volume_integral_energy_2;
  double dg_volume_integral_energy_3;
  double dg_volume_integral_psi_0;
  double dg_volume_integral_psi_1;
  double dg_volume_integral_psi_2;
  double dg_volume_integral_psi_3;
} hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_volume_integral;

typedef struct {
  void (*x_volume_integral)(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state, hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_volume_integral *volume_integral);
  void (*y_volume_integral)(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
    const hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state, hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_volume_integral *volume_integral);
} hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_volume_integrals_2D;

static inline void
hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_x_volume_integral(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
  const hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state, hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_volume_integral *volume_integral)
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
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momx_3 = dg_state->dg_state_momx_3;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momy_3 = dg_state->dg_state_momy_3;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double momz_3 = dg_state->dg_state_momz_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double energy_3 = dg_state->dg_state_energy_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double expr1 = (1.0 / sqrt(3.0));
  double expr2 = (expr1 * momx_1);
  double expr3 = (momx_0 - expr2);
  double expr4 = (expr1 * momx_2);
  double expr5 = (1.0 / 3.0);
  double expr6 = (expr5 * momx_3);
  double expr7 = ((expr3 - expr4) + expr6);
  double expr8 = (((momx_0 - expr4) + expr2) - expr6);
  double expr9 = (expr7 + expr8);
  double expr10 = ((expr3 + expr4) - expr6);
  double expr11 = (((momx_0 + expr2) + expr4) + expr6);
  double expr12 = (expr1 * rho_1);
  double expr13 = (rho_0 - expr12);
  double expr14 = (expr1 * rho_2);
  double expr15 = (expr5 * rho_3);
  double expr16 = ((expr13 - expr14) + expr15);
  double expr17 = ((expr7 * expr7) / expr16);
  double expr18 = (gas_gamma - 1.0);
  double expr19 = (expr1 * energy_1);
  double expr20 = (energy_0 - expr19);
  double expr21 = (expr1 * energy_2);
  double expr22 = (expr5 * energy_3);
  double expr23 = ((expr20 - expr21) + expr22);
  double expr24 = (expr1 * momy_1);
  double expr25 = (momy_0 - expr24);
  double expr26 = (expr1 * momy_2);
  double expr27 = (expr5 * momy_3);
  double expr28 = ((expr25 - expr26) + expr27);
  double expr29 = ((expr28 * expr28) / expr16);
  double expr30 = (expr1 * momz_1);
  double expr31 = (momz_0 - expr30);
  double expr32 = (expr1 * momz_2);
  double expr33 = (expr5 * momz_3);
  double expr34 = ((expr31 - expr32) + expr33);
  double expr35 = (expr1 * Bx_1);
  double expr36 = (Bx_0 - expr35);
  double expr37 = (expr1 * Bx_2);
  double expr38 = (expr5 * Bx_3);
  double expr39 = ((expr36 - expr37) + expr38);
  double expr40 = (expr39 * expr39);
  double expr41 = (expr1 * By_1);
  double expr42 = (By_0 - expr41);
  double expr43 = (expr1 * By_2);
  double expr44 = (expr5 * By_3);
  double expr45 = ((expr42 - expr43) + expr44);
  double expr46 = (expr45 * expr45);
  double expr47 = (expr1 * Bz_1);
  double expr48 = (Bz_0 - expr47);
  double expr49 = (expr1 * Bz_2);
  double expr50 = (expr5 * Bz_3);
  double expr51 = ((expr48 - expr49) + expr50);
  double expr52 = (0.5 * (expr40 + expr46 + (expr51 * expr51)));
  double expr53 = ((expr18 * (expr23 - ((0.5 * (expr17 + expr29 + ((expr34 * expr34) / expr16))) + expr52))) + expr52);
  double expr54 = (((rho_0 - expr14) + expr12) - expr15);
  double expr55 = ((expr8 * expr8) / expr54);
  double expr56 = (((energy_0 - expr21) + expr19) - expr22);
  double expr57 = (((momy_0 - expr26) + expr24) - expr27);
  double expr58 = ((expr57 * expr57) / expr54);
  double expr59 = (((momz_0 - expr32) + expr30) - expr33);
  double expr60 = (((Bx_0 - expr37) + expr35) - expr38);
  double expr61 = (expr60 * expr60);
  double expr62 = (((By_0 - expr43) + expr41) - expr44);
  double expr63 = (expr62 * expr62);
  double expr64 = (((Bz_0 - expr49) + expr47) - expr50);
  double expr65 = (0.5 * (expr61 + expr63 + (expr64 * expr64)));
  double expr66 = ((expr18 * (expr56 - ((0.5 * (expr55 + expr58 + ((expr59 * expr59) / expr54))) + expr65))) + expr65);
  double expr67 = (((expr17 + expr53) - expr40) + ((expr55 + expr66) - expr61));
  double expr68 = ((expr13 + expr14) - expr15);
  double expr69 = ((expr10 * expr10) / expr68);
  double expr70 = ((expr20 + expr21) - expr22);
  double expr71 = ((expr25 + expr26) - expr27);
  double expr72 = ((expr71 * expr71) / expr68);
  double expr73 = ((expr31 + expr32) - expr33);
  double expr74 = ((expr36 + expr37) - expr38);
  double expr75 = (expr74 * expr74);
  double expr76 = ((expr42 + expr43) - expr44);
  double expr77 = (expr76 * expr76);
  double expr78 = ((expr48 + expr49) - expr50);
  double expr79 = (0.5 * (expr75 + expr77 + (expr78 * expr78)));
  double expr80 = ((expr18 * (expr70 - ((0.5 * (expr69 + expr72 + ((expr73 * expr73) / expr68))) + expr79))) + expr79);
  double expr81 = ((expr69 + expr80) - expr75);
  double expr82 = (((rho_0 + expr12) + expr14) + expr15);
  double expr83 = ((expr11 * expr11) / expr82);
  double expr84 = (((energy_0 + expr19) + expr21) + expr22);
  double expr85 = (((momy_0 + expr24) + expr26) + expr27);
  double expr86 = ((expr85 * expr85) / expr82);
  double expr87 = (((momz_0 + expr30) + expr32) + expr33);
  double expr88 = (((Bx_0 + expr35) + expr37) + expr38);
  double expr89 = (expr88 * expr88);
  double expr90 = (((By_0 + expr41) + expr43) + expr44);
  double expr91 = (expr90 * expr90);
  double expr92 = (((Bz_0 + expr47) + expr49) + expr50);
  double expr93 = (0.5 * (expr89 + expr91 + (expr92 * expr92)));
  double expr94 = ((expr18 * (expr84 - ((0.5 * (expr83 + expr86 + ((expr87 * expr87) / expr82))) + expr93))) + expr93);
  double expr95 = ((expr83 + expr94) - expr89);
  double expr96 = ((((expr7 * expr28) / expr16) - (expr39 * expr45)) + (((expr8 * expr57) / expr54) - (expr60 *
    expr62)));
  double expr97 = (((expr10 * expr71) / expr68) - (expr74 * expr76));
  double expr98 = (((expr11 * expr85) / expr82) - (expr88 * expr90));
  double expr99 = ((((expr7 * expr34) / expr16) - (expr39 * expr51)) + (((expr8 * expr59) / expr54) - (expr60 *
    expr64)));
  double expr100 = (((expr10 * expr73) / expr68) - (expr74 * expr78));
  double expr101 = (((expr11 * expr87) / expr82) - (expr88 * expr92));
  double expr102 = (expr1 * psi_1);
  double expr103 = (psi_0 - expr102);
  double expr104 = (expr1 * psi_2);
  double expr105 = (expr5 * psi_3);
  double expr106 = ((expr103 - expr104) + expr105);
  double expr107 = (((psi_0 - expr104) + expr102) - expr105);
  double expr108 = (expr106 + expr107);
  double expr109 = ((expr103 + expr104) - expr105);
  double expr110 = (((psi_0 + expr102) + expr104) + expr105);
  double expr111 = ((expr108 + expr109) + expr110);
  double expr112 = (expr7 / expr16);
  double expr113 = (expr45 * expr112);
  double expr114 = (expr28 / expr16);
  double expr115 = (expr39 * expr114);
  double expr116 = (expr8 / expr54);
  double expr117 = (expr62 * expr116);
  double expr118 = (expr57 / expr54);
  double expr119 = (expr60 * expr118);
  double expr120 = ((expr113 - expr115) + (expr117 - expr119));
  double expr121 = (expr10 / expr68);
  double expr122 = (expr76 * expr121);
  double expr123 = (expr71 / expr68);
  double expr124 = (expr74 * expr123);
  double expr125 = (expr122 - expr124);
  double expr126 = (expr11 / expr82);
  double expr127 = (expr90 * expr126);
  double expr128 = (expr85 / expr82);
  double expr129 = (expr88 * expr128);
  double expr130 = (expr127 - expr129);
  double expr131 = (expr34 / expr16);
  double expr132 = (expr59 / expr54);
  double expr133 = (((expr51 * expr112) - (expr39 * expr131)) + ((expr64 * expr116) - (expr60 * expr132)));
  double expr134 = (expr73 / expr68);
  double expr135 = ((expr78 * expr121) - (expr74 * expr134));
  double expr136 = (expr87 / expr82);
  double expr137 = ((expr92 * expr126) - (expr88 * expr136));
  double expr138 = (expr23 + expr53);
  double expr139 = ((expr39 * expr112) + (expr45 * expr114) + (expr51 * expr131));
  double expr140 = (expr56 + expr66);
  double expr141 = ((expr60 * expr116) + (expr62 * expr118) + (expr64 * expr132));
  double expr142 = (((expr138 * expr112) - (expr39 * expr139)) + ((expr140 * expr116) - (expr60 * expr141)));
  double expr143 = (expr70 + expr80);
  double expr144 = ((expr74 * expr121) + (expr76 * expr123) + (expr78 * expr134));
  double expr145 = ((expr143 * expr121) - (expr74 * expr144));
  double expr146 = (expr84 + expr94);
  double expr147 = ((expr88 * expr126) + (expr90 * expr128) + (expr92 * expr136));
  double expr148 = ((expr146 * expr126) - (expr88 * expr147));
  double expr149 = (ch * ch);
  double expr150 = ((expr149 * expr39) + (expr149 * expr60));
  double expr151 = (expr149 * expr74);
  double expr152 = (expr149 * expr88);
  double expr153 = (((expr28 * expr7) / expr16) - (expr45 * expr39));
  double expr154 = (((expr57 * expr8) / expr54) - (expr62 * expr60));
  double expr155 = (((expr71 * expr10) / expr68) - (expr76 * expr74));
  double expr156 = (((expr85 * expr11) / expr82) - (expr90 * expr88));
  double expr157 = ((expr29 + expr53) - expr46);
  double expr158 = ((expr58 + expr66) - expr63);
  double expr159 = ((expr72 + expr80) - expr77);
  double expr160 = ((expr86 + expr94) - expr91);
  double expr161 = (((expr28 * expr34) / expr16) - (expr45 * expr51));
  double expr162 = (((expr57 * expr59) / expr54) - (expr62 * expr64));
  double expr163 = (((expr71 * expr73) / expr68) - (expr76 * expr78));
  double expr164 = (((expr85 * expr87) / expr82) - (expr90 * expr92));
  double expr165 = (expr115 - expr113);
  double expr166 = (expr119 - expr117);
  double expr167 = (expr124 - expr122);
  double expr168 = (expr129 - expr127);
  double expr169 = ((expr51 * expr114) - (expr45 * expr131));
  double expr170 = ((expr64 * expr118) - (expr62 * expr132));
  double expr171 = ((expr78 * expr123) - (expr76 * expr134));
  double expr172 = ((expr92 * expr128) - (expr90 * expr136));
  double expr173 = ((expr138 * expr114) - (expr45 * expr139));
  double expr174 = ((expr140 * expr118) - (expr62 * expr141));
  double expr175 = ((expr143 * expr123) - (expr76 * expr144));
  double expr176 = ((expr146 * expr128) - (expr90 * expr147));
  double expr177 = (expr149 * expr45);
  double expr178 = (expr149 * expr62);
  double expr179 = (expr149 * expr76);
  double expr180 = (expr149 * expr90);

  volume_integral->dg_volume_integral_rho_0 = 0.0;
  volume_integral->dg_volume_integral_rho_1 = ((expr9 + expr10) + expr11);
  volume_integral->dg_volume_integral_rho_2 = 0.0;
  volume_integral->dg_volume_integral_rho_3 = (expr1 * ((expr10 + expr11) - expr9));

  volume_integral->dg_volume_integral_momx_0 = 0.0;
  volume_integral->dg_volume_integral_momx_1 = ((expr67 + expr81) + expr95);
  volume_integral->dg_volume_integral_momx_2 = 0.0;
  volume_integral->dg_volume_integral_momx_3 = (expr1 * ((expr81 + expr95) - expr67));

  volume_integral->dg_volume_integral_momy_0 = 0.0;
  volume_integral->dg_volume_integral_momy_1 = ((expr96 + expr97) + expr98);
  volume_integral->dg_volume_integral_momy_2 = 0.0;
  volume_integral->dg_volume_integral_momy_3 = (expr1 * ((expr97 + expr98) - expr96));

  volume_integral->dg_volume_integral_momz_0 = 0.0;
  volume_integral->dg_volume_integral_momz_1 = ((expr99 + expr100) + expr101);
  volume_integral->dg_volume_integral_momz_2 = 0.0;
  volume_integral->dg_volume_integral_momz_3 = (expr1 * ((expr100 + expr101) - expr99));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = expr111;
  volume_integral->dg_volume_integral_Bx_2 = 0.0;
  volume_integral->dg_volume_integral_Bx_3 = (expr1 * ((expr109 + expr110) - expr108));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = ((expr120 + expr125) + expr130);
  volume_integral->dg_volume_integral_By_2 = 0.0;
  volume_integral->dg_volume_integral_By_3 = (expr1 * ((expr125 + expr130) - expr120));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = ((expr133 + expr135) + expr137);
  volume_integral->dg_volume_integral_Bz_2 = 0.0;
  volume_integral->dg_volume_integral_Bz_3 = (expr1 * ((expr135 + expr137) - expr133));

  volume_integral->dg_volume_integral_energy_0 = 0.0;
  volume_integral->dg_volume_integral_energy_1 = ((expr142 + expr145) + expr148);
  volume_integral->dg_volume_integral_energy_2 = 0.0;
  volume_integral->dg_volume_integral_energy_3 = (expr1 * ((expr145 + expr148) - expr142));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = ((expr150 + expr151) + expr152);
  volume_integral->dg_volume_integral_psi_2 = 0.0;
  volume_integral->dg_volume_integral_psi_3 = (expr1 * ((expr151 + expr152) - expr150));
}

static inline void
hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_y_volume_integral(const hyperbolic_ideal_mhd_2d_coordinates *C, const hyperbolic_ideal_mhd_2d_parameters *P,
  const hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state, hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_volume_integral *volume_integral)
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
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momx_3 = dg_state->dg_state_momx_3;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momy_3 = dg_state->dg_state_momy_3;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double momz_3 = dg_state->dg_state_momz_3;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double Bx_3 = dg_state->dg_state_Bx_3;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double By_3 = dg_state->dg_state_By_3;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double Bz_3 = dg_state->dg_state_Bz_3;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double energy_3 = dg_state->dg_state_energy_3;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double psi_3 = dg_state->dg_state_psi_3;
  double expr1 = (1.0 / sqrt(3.0));
  double expr2 = (expr1 * momx_1);
  double expr3 = (momx_0 - expr2);
  double expr4 = (expr1 * momx_2);
  double expr5 = (1.0 / 3.0);
  double expr6 = (expr5 * momx_3);
  double expr7 = ((expr3 - expr4) + expr6);
  double expr8 = (((momx_0 - expr4) + expr2) - expr6);
  double expr9 = (expr7 + expr8);
  double expr10 = ((expr3 + expr4) - expr6);
  double expr11 = (((momx_0 + expr2) + expr4) + expr6);
  double expr12 = (expr1 * rho_1);
  double expr13 = (rho_0 - expr12);
  double expr14 = (expr1 * rho_2);
  double expr15 = (expr5 * rho_3);
  double expr16 = ((expr13 - expr14) + expr15);
  double expr17 = ((expr7 * expr7) / expr16);
  double expr18 = (gas_gamma - 1.0);
  double expr19 = (expr1 * energy_1);
  double expr20 = (energy_0 - expr19);
  double expr21 = (expr1 * energy_2);
  double expr22 = (expr5 * energy_3);
  double expr23 = ((expr20 - expr21) + expr22);
  double expr24 = (expr1 * momy_1);
  double expr25 = (momy_0 - expr24);
  double expr26 = (expr1 * momy_2);
  double expr27 = (expr5 * momy_3);
  double expr28 = ((expr25 - expr26) + expr27);
  double expr29 = ((expr28 * expr28) / expr16);
  double expr30 = (expr1 * momz_1);
  double expr31 = (momz_0 - expr30);
  double expr32 = (expr1 * momz_2);
  double expr33 = (expr5 * momz_3);
  double expr34 = ((expr31 - expr32) + expr33);
  double expr35 = (expr1 * Bx_1);
  double expr36 = (Bx_0 - expr35);
  double expr37 = (expr1 * Bx_2);
  double expr38 = (expr5 * Bx_3);
  double expr39 = ((expr36 - expr37) + expr38);
  double expr40 = (expr39 * expr39);
  double expr41 = (expr1 * By_1);
  double expr42 = (By_0 - expr41);
  double expr43 = (expr1 * By_2);
  double expr44 = (expr5 * By_3);
  double expr45 = ((expr42 - expr43) + expr44);
  double expr46 = (expr45 * expr45);
  double expr47 = (expr1 * Bz_1);
  double expr48 = (Bz_0 - expr47);
  double expr49 = (expr1 * Bz_2);
  double expr50 = (expr5 * Bz_3);
  double expr51 = ((expr48 - expr49) + expr50);
  double expr52 = (0.5 * (expr40 + expr46 + (expr51 * expr51)));
  double expr53 = ((expr18 * (expr23 - ((0.5 * (expr17 + expr29 + ((expr34 * expr34) / expr16))) + expr52))) + expr52);
  double expr54 = (((rho_0 - expr14) + expr12) - expr15);
  double expr55 = ((expr8 * expr8) / expr54);
  double expr56 = (((energy_0 - expr21) + expr19) - expr22);
  double expr57 = (((momy_0 - expr26) + expr24) - expr27);
  double expr58 = ((expr57 * expr57) / expr54);
  double expr59 = (((momz_0 - expr32) + expr30) - expr33);
  double expr60 = (((Bx_0 - expr37) + expr35) - expr38);
  double expr61 = (expr60 * expr60);
  double expr62 = (((By_0 - expr43) + expr41) - expr44);
  double expr63 = (expr62 * expr62);
  double expr64 = (((Bz_0 - expr49) + expr47) - expr50);
  double expr65 = (0.5 * (expr61 + expr63 + (expr64 * expr64)));
  double expr66 = ((expr18 * (expr56 - ((0.5 * (expr55 + expr58 + ((expr59 * expr59) / expr54))) + expr65))) + expr65);
  double expr67 = (((expr17 + expr53) - expr40) + ((expr55 + expr66) - expr61));
  double expr68 = ((expr13 + expr14) - expr15);
  double expr69 = ((expr10 * expr10) / expr68);
  double expr70 = ((expr20 + expr21) - expr22);
  double expr71 = ((expr25 + expr26) - expr27);
  double expr72 = ((expr71 * expr71) / expr68);
  double expr73 = ((expr31 + expr32) - expr33);
  double expr74 = ((expr36 + expr37) - expr38);
  double expr75 = (expr74 * expr74);
  double expr76 = ((expr42 + expr43) - expr44);
  double expr77 = (expr76 * expr76);
  double expr78 = ((expr48 + expr49) - expr50);
  double expr79 = (0.5 * (expr75 + expr77 + (expr78 * expr78)));
  double expr80 = ((expr18 * (expr70 - ((0.5 * (expr69 + expr72 + ((expr73 * expr73) / expr68))) + expr79))) + expr79);
  double expr81 = ((expr69 + expr80) - expr75);
  double expr82 = (((rho_0 + expr12) + expr14) + expr15);
  double expr83 = ((expr11 * expr11) / expr82);
  double expr84 = (((energy_0 + expr19) + expr21) + expr22);
  double expr85 = (((momy_0 + expr24) + expr26) + expr27);
  double expr86 = ((expr85 * expr85) / expr82);
  double expr87 = (((momz_0 + expr30) + expr32) + expr33);
  double expr88 = (((Bx_0 + expr35) + expr37) + expr38);
  double expr89 = (expr88 * expr88);
  double expr90 = (((By_0 + expr41) + expr43) + expr44);
  double expr91 = (expr90 * expr90);
  double expr92 = (((Bz_0 + expr47) + expr49) + expr50);
  double expr93 = (0.5 * (expr89 + expr91 + (expr92 * expr92)));
  double expr94 = ((expr18 * (expr84 - ((0.5 * (expr83 + expr86 + ((expr87 * expr87) / expr82))) + expr93))) + expr93);
  double expr95 = ((expr83 + expr94) - expr89);
  double expr96 = ((((expr7 * expr28) / expr16) - (expr39 * expr45)) + (((expr8 * expr57) / expr54) - (expr60 *
    expr62)));
  double expr97 = (((expr10 * expr71) / expr68) - (expr74 * expr76));
  double expr98 = (((expr11 * expr85) / expr82) - (expr88 * expr90));
  double expr99 = ((((expr7 * expr34) / expr16) - (expr39 * expr51)) + (((expr8 * expr59) / expr54) - (expr60 *
    expr64)));
  double expr100 = (((expr10 * expr73) / expr68) - (expr74 * expr78));
  double expr101 = (((expr11 * expr87) / expr82) - (expr88 * expr92));
  double expr102 = (expr1 * psi_1);
  double expr103 = (psi_0 - expr102);
  double expr104 = (expr1 * psi_2);
  double expr105 = (expr5 * psi_3);
  double expr106 = ((expr103 - expr104) + expr105);
  double expr107 = (((psi_0 - expr104) + expr102) - expr105);
  double expr108 = (expr106 + expr107);
  double expr109 = ((expr103 + expr104) - expr105);
  double expr110 = (((psi_0 + expr102) + expr104) + expr105);
  double expr111 = ((expr108 + expr109) + expr110);
  double expr112 = (expr7 / expr16);
  double expr113 = (expr45 * expr112);
  double expr114 = (expr28 / expr16);
  double expr115 = (expr39 * expr114);
  double expr116 = (expr8 / expr54);
  double expr117 = (expr62 * expr116);
  double expr118 = (expr57 / expr54);
  double expr119 = (expr60 * expr118);
  double expr120 = ((expr113 - expr115) + (expr117 - expr119));
  double expr121 = (expr10 / expr68);
  double expr122 = (expr76 * expr121);
  double expr123 = (expr71 / expr68);
  double expr124 = (expr74 * expr123);
  double expr125 = (expr122 - expr124);
  double expr126 = (expr11 / expr82);
  double expr127 = (expr90 * expr126);
  double expr128 = (expr85 / expr82);
  double expr129 = (expr88 * expr128);
  double expr130 = (expr127 - expr129);
  double expr131 = (expr34 / expr16);
  double expr132 = (expr59 / expr54);
  double expr133 = (((expr51 * expr112) - (expr39 * expr131)) + ((expr64 * expr116) - (expr60 * expr132)));
  double expr134 = (expr73 / expr68);
  double expr135 = ((expr78 * expr121) - (expr74 * expr134));
  double expr136 = (expr87 / expr82);
  double expr137 = ((expr92 * expr126) - (expr88 * expr136));
  double expr138 = (expr23 + expr53);
  double expr139 = ((expr39 * expr112) + (expr45 * expr114) + (expr51 * expr131));
  double expr140 = (expr56 + expr66);
  double expr141 = ((expr60 * expr116) + (expr62 * expr118) + (expr64 * expr132));
  double expr142 = (((expr138 * expr112) - (expr39 * expr139)) + ((expr140 * expr116) - (expr60 * expr141)));
  double expr143 = (expr70 + expr80);
  double expr144 = ((expr74 * expr121) + (expr76 * expr123) + (expr78 * expr134));
  double expr145 = ((expr143 * expr121) - (expr74 * expr144));
  double expr146 = (expr84 + expr94);
  double expr147 = ((expr88 * expr126) + (expr90 * expr128) + (expr92 * expr136));
  double expr148 = ((expr146 * expr126) - (expr88 * expr147));
  double expr149 = (ch * ch);
  double expr150 = ((expr149 * expr39) + (expr149 * expr60));
  double expr151 = (expr149 * expr74);
  double expr152 = (expr149 * expr88);
  double expr153 = (((expr28 * expr7) / expr16) - (expr45 * expr39));
  double expr154 = (((expr57 * expr8) / expr54) - (expr62 * expr60));
  double expr155 = (((expr71 * expr10) / expr68) - (expr76 * expr74));
  double expr156 = (((expr85 * expr11) / expr82) - (expr90 * expr88));
  double expr157 = ((expr29 + expr53) - expr46);
  double expr158 = ((expr58 + expr66) - expr63);
  double expr159 = ((expr72 + expr80) - expr77);
  double expr160 = ((expr86 + expr94) - expr91);
  double expr161 = (((expr28 * expr34) / expr16) - (expr45 * expr51));
  double expr162 = (((expr57 * expr59) / expr54) - (expr62 * expr64));
  double expr163 = (((expr71 * expr73) / expr68) - (expr76 * expr78));
  double expr164 = (((expr85 * expr87) / expr82) - (expr90 * expr92));
  double expr165 = (expr115 - expr113);
  double expr166 = (expr119 - expr117);
  double expr167 = (expr124 - expr122);
  double expr168 = (expr129 - expr127);
  double expr169 = ((expr51 * expr114) - (expr45 * expr131));
  double expr170 = ((expr64 * expr118) - (expr62 * expr132));
  double expr171 = ((expr78 * expr123) - (expr76 * expr134));
  double expr172 = ((expr92 * expr128) - (expr90 * expr136));
  double expr173 = ((expr138 * expr114) - (expr45 * expr139));
  double expr174 = ((expr140 * expr118) - (expr62 * expr141));
  double expr175 = ((expr143 * expr123) - (expr76 * expr144));
  double expr176 = ((expr146 * expr128) - (expr90 * expr147));
  double expr177 = (expr149 * expr45);
  double expr178 = (expr149 * expr62);
  double expr179 = (expr149 * expr76);
  double expr180 = (expr149 * expr90);

  volume_integral->dg_volume_integral_rho_0 = 0.0;
  volume_integral->dg_volume_integral_rho_1 = 0.0;
  volume_integral->dg_volume_integral_rho_2 = (((expr28 + expr57) + expr71) + expr85);
  volume_integral->dg_volume_integral_rho_3 = (expr1 * ((expr57 + expr85) - (expr28 + expr71)));

  volume_integral->dg_volume_integral_momx_0 = 0.0;
  volume_integral->dg_volume_integral_momx_1 = 0.0;
  volume_integral->dg_volume_integral_momx_2 = (((expr153 + expr154) + expr155) + expr156);
  volume_integral->dg_volume_integral_momx_3 = (expr1 * ((expr154 + expr156) - (expr153 + expr155)));

  volume_integral->dg_volume_integral_momy_0 = 0.0;
  volume_integral->dg_volume_integral_momy_1 = 0.0;
  volume_integral->dg_volume_integral_momy_2 = (((expr157 + expr158) + expr159) + expr160);
  volume_integral->dg_volume_integral_momy_3 = (expr1 * ((expr158 + expr160) - (expr157 + expr159)));

  volume_integral->dg_volume_integral_momz_0 = 0.0;
  volume_integral->dg_volume_integral_momz_1 = 0.0;
  volume_integral->dg_volume_integral_momz_2 = (((expr161 + expr162) + expr163) + expr164);
  volume_integral->dg_volume_integral_momz_3 = (expr1 * ((expr162 + expr164) - (expr161 + expr163)));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = 0.0;
  volume_integral->dg_volume_integral_Bx_2 = (((expr165 + expr166) + expr167) + expr168);
  volume_integral->dg_volume_integral_Bx_3 = (expr1 * ((expr166 + expr168) - (expr165 + expr167)));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = 0.0;
  volume_integral->dg_volume_integral_By_2 = expr111;
  volume_integral->dg_volume_integral_By_3 = (expr1 * ((expr107 + expr110) - (expr106 + expr109)));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = 0.0;
  volume_integral->dg_volume_integral_Bz_2 = (((expr169 + expr170) + expr171) + expr172);
  volume_integral->dg_volume_integral_Bz_3 = (expr1 * ((expr170 + expr172) - (expr169 + expr171)));

  volume_integral->dg_volume_integral_energy_0 = 0.0;
  volume_integral->dg_volume_integral_energy_1 = 0.0;
  volume_integral->dg_volume_integral_energy_2 = (((expr173 + expr174) + expr175) + expr176);
  volume_integral->dg_volume_integral_energy_3 = (expr1 * ((expr174 + expr176) - (expr173 + expr175)));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = 0.0;
  volume_integral->dg_volume_integral_psi_2 = (((expr177 + expr178) + expr179) + expr180);
  volume_integral->dg_volume_integral_psi_3 = (expr1 * ((expr178 + expr180) - (expr177 + expr179)));
}

static inline hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_volume_integrals_2D
create_volume_integrals()
{
  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_volume_integrals_2D volume_integrals;

  volume_integrals.x_volume_integral = hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_x_volume_integral;
  volume_integrals.y_volume_integral = hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_y_volume_integral;

  return volume_integrals;
}

static inline void
hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_evaluate_reference(const double xi, const double eta, const hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state,
    hyperbolic_ideal_mhd_2d_state *U_eval)
{
  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_basis x_basis;
  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_x_basis(xi, &x_basis);
  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_basis y_basis;
  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_y_basis(eta, &y_basis);

  U_eval->rho = 
    (dg_state->dg_state_rho_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_rho_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_rho_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_rho_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->momx = 
    (dg_state->dg_state_momx_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momx_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_momx_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momx_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->momy = 
    (dg_state->dg_state_momy_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momy_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_momy_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momy_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->momz = 
    (dg_state->dg_state_momz_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momz_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_momz_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_momz_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->Bx = 
    (dg_state->dg_state_Bx_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->By = 
    (dg_state->dg_state_By_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_By_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_By_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->Bz = 
    (dg_state->dg_state_Bz_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->energy = 
    (dg_state->dg_state_energy_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_energy_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_energy_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_energy_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);

  U_eval->psi = 
    (dg_state->dg_state_psi_0 * x_basis.dg_basis_0 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_1 * x_basis.dg_basis_0 * y_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_2 * x_basis.dg_basis_1 * y_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_3 * x_basis.dg_basis_1 * y_basis.dg_basis_1);
}

static inline void
hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_evaluate(const hyperbolic_ideal_mhd_2d_coordinates *C_L, const hyperbolic_ideal_mhd_2d_coordinates *C,
  const hyperbolic_ideal_mhd_2d_coordinates *C_R, const hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_state *dg_state,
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

  hyperbolic_ideal_mhd_2d_p1_modal_dg_hyperbolic_ideal_mhd_2d_evaluate_reference(xi, eta, dg_state, U_eval);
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
                    