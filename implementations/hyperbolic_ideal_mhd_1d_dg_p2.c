
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
} hyperbolic_ideal_mhd_1d_coordinates;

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
} hyperbolic_ideal_mhd_1d_state;

static inline bool
hyperbolic_ideal_mhd_1d_state_valid(const hyperbolic_ideal_mhd_1d_state *U)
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
} hyperbolic_ideal_mhd_1d_parameters;

static inline bool
hyperbolic_ideal_mhd_1d_parameters_valid(const hyperbolic_ideal_mhd_1d_parameters *P)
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
} hyperbolic_ideal_mhd_1d_flux;

typedef struct {
  void (*x_flux)(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_parameters *P,
    const hyperbolic_ideal_mhd_1d_state *U, hyperbolic_ideal_mhd_1d_flux *flux);
} hyperbolic_ideal_mhd_1d_fluxes_1D;

static inline void
hyperbolic_ideal_mhd_1d_x_flux(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_parameters *P,
  const hyperbolic_ideal_mhd_1d_state *U, hyperbolic_ideal_mhd_1d_flux *flux)
{
  double x = C->x;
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
  double expr2 = (Bx * Bx);
  double expr3 = (0.5 * (expr2 + (By * By) + (Bz * Bz)));
  double expr4 = (((gas_gamma - 1.0) * (energy - ((0.5 * (expr1 + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    expr3))) + expr3);
  double expr5 = (momx / rho);
  double expr6 = (momy / rho);
  double expr7 = (momz / rho);

  flux->flux_rho = momx;
  flux->flux_momx = ((expr1 + expr4) - expr2);
  flux->flux_momy = (((momx * momy) / rho) - (Bx * By));
  flux->flux_momz = (((momx * momz) / rho) - (Bx * Bz));
  flux->flux_Bx = psi;
  flux->flux_By = ((By * expr5) - (Bx * expr6));
  flux->flux_Bz = ((Bz * expr5) - (Bx * expr7));
  flux->flux_energy = (((energy + expr4) * expr5) - (Bx * ((Bx * expr5) + (By * expr6) + (Bz * expr7))));
  flux->flux_psi = ((ch * ch) * Bx);
}

static inline hyperbolic_ideal_mhd_1d_fluxes_1D
create_fluxes()
{
  hyperbolic_ideal_mhd_1d_fluxes_1D fluxes;

  fluxes.x_flux = hyperbolic_ideal_mhd_1d_x_flux;
  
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
} hyperbolic_ideal_mhd_1d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_parameters *P,
    const hyperbolic_ideal_mhd_1d_state *U, hyperbolic_ideal_mhd_1d_wavespeed *wavespeed);
} hyperbolic_ideal_mhd_1d_wavespeed_estimate_1D;

static inline void
hyperbolic_ideal_mhd_1d_x_wavespeed(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_parameters *P,
  const hyperbolic_ideal_mhd_1d_state *U, hyperbolic_ideal_mhd_1d_wavespeed *wavespeed)
{
  double x = C->x;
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

  double expr1 = (momx / rho);
  double expr2 = (Bx * Bx);
  double expr3 = (expr2 + (By * By) + (Bz * Bz));
  double expr4 = (sqrt(expr3) / sqrt(rho));
  double expr5 = (expr4 * expr4);
  double expr6 = sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * expr3))))) / rho));
  double expr7 = (expr6 * expr6);
  double expr8 = (expr5 + expr7);
  double expr9 = sqrt((expr2 / rho));
  double expr10 = sqrt(((expr8 * expr8) - (4.0 * expr9 * expr9 * expr6 * expr6)));
  double expr11 = sqrt((0.5 * (expr5 + expr7 + expr10)));
  double expr12 = sqrt((0.5 * (expr8 - expr10)));

  wavespeed->mu1 = -(ch);
  wavespeed->mu2 = (expr1 - expr11);
  wavespeed->mu3 = (expr1 - expr12);
  wavespeed->mu4 = (expr1 - expr9);
  wavespeed->mu5 = expr1;
  wavespeed->mu6 = (expr1 + expr9);
  wavespeed->mu7 = (expr1 + expr12);
  wavespeed->mu8 = (expr1 + expr11);
  wavespeed->mu9 = ch;
}

static inline hyperbolic_ideal_mhd_1d_wavespeed_estimate_1D
create_wavespeeds()
{
  hyperbolic_ideal_mhd_1d_wavespeed_estimate_1D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = hyperbolic_ideal_mhd_1d_x_wavespeed;
  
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
} hyperbolic_ideal_mhd_1d_gradient;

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
} hyperbolic_ideal_mhd_1d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_parameters *P,
    const hyperbolic_ideal_mhd_1d_state *U, hyperbolic_ideal_mhd_1d_gradient *DU, hyperbolic_ideal_mhd_1d_diffusive_flux *flux);
} hyperbolic_ideal_mhd_1d_diffusive_fluxes_1D;

static inline void
hyperbolic_ideal_mhd_1d_x_diffusive_flux(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_parameters *P,
  const hyperbolic_ideal_mhd_1d_state *U, hyperbolic_ideal_mhd_1d_gradient *DU, hyperbolic_ideal_mhd_1d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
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

static inline hyperbolic_ideal_mhd_1d_diffusive_fluxes_1D
create_diffusive_fluxes()
{
  hyperbolic_ideal_mhd_1d_diffusive_fluxes_1D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = hyperbolic_ideal_mhd_1d_x_diffusive_flux;
  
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
} hyperbolic_ideal_mhd_1d_source;

static inline void
hyperbolic_ideal_mhd_1d_source_term(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_parameters *P,
  const hyperbolic_ideal_mhd_1d_state *U, hyperbolic_ideal_mhd_1d_source *source)
{
  double x = C->x;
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
} hyperbolic_ideal_mhd_1d_source_speed;

static inline void
hyperbolic_ideal_mhd_1d_source_speed_estimate(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_parameters *P,
  const hyperbolic_ideal_mhd_1d_state *U, hyperbolic_ideal_mhd_1d_source_speed *source_speed)
{
  double x = C->x;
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
} hyperbolic_ideal_mhd_1d_hll_wave;

typedef struct {
  hyperbolic_ideal_mhd_1d_hll_wave wave1;
  hyperbolic_ideal_mhd_1d_hll_wave wave2;
} hyperbolic_ideal_mhd_1d_hll_wave_family;

typedef struct {
  void (*x_wave_family)(const hyperbolic_ideal_mhd_1d_coordinates *C_L, const hyperbolic_ideal_mhd_1d_coordinates *C_R,
    const hyperbolic_ideal_mhd_1d_state *U_L, const hyperbolic_ideal_mhd_1d_state *U_R,
    const hyperbolic_ideal_mhd_1d_parameters *P, hyperbolic_ideal_mhd_1d_hll_wave_family *wave_family);
} hyperbolic_ideal_mhd_1d_hll_waves_1D;

static inline void
hyperbolic_ideal_mhd_1d_hll_x_wave_family(const hyperbolic_ideal_mhd_1d_coordinates *C_L, const hyperbolic_ideal_mhd_1d_coordinates *C_R,
  const hyperbolic_ideal_mhd_1d_state *U_L, const hyperbolic_ideal_mhd_1d_state *U_R,
  const hyperbolic_ideal_mhd_1d_parameters *P, hyperbolic_ideal_mhd_1d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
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
  double expr5 = (expr4 + (By_L * By_L) + (Bz_L * Bz_L));
  double expr6 = (sqrt(expr5) / sqrt(rho_L));
  double expr7 = (expr6 * expr6);
  double expr8 = (gas_gamma - 1.0);
  double expr9 = ((momx_L * momx_L) / rho_L);
  double expr10 = (0.5 * expr5);
  double expr11 = (expr8 * (energy_L - ((0.5 * (expr9 + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    expr10)));
  double expr12 = sqrt(((gas_gamma * expr11) / rho_L));
  double expr13 = (expr12 * expr12);
  double expr14 = (expr7 + expr13);
  double expr15 = sqrt((expr4 / rho_L));
  double expr16 = sqrt((0.5 * (expr7 + expr13 + sqrt(((expr14 * expr14) - (4.0 * expr15 * expr15 * expr12 *
    expr12))))));
  double expr17 = (momx_R / rho_R);
  double expr18 = (Bx_R * Bx_R);
  double expr19 = (expr18 + (By_R * By_R) + (Bz_R * Bz_R));
  double expr20 = (sqrt(expr19) / sqrt(rho_R));
  double expr21 = (expr20 * expr20);
  double expr22 = ((momx_R * momx_R) / rho_R);
  double expr23 = (0.5 * expr19);
  double expr24 = (expr8 * (energy_R - ((0.5 * (expr22 + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    expr23)));
  double expr25 = sqrt(((gas_gamma * expr24) / rho_R));
  double expr26 = (expr25 * expr25);
  double expr27 = (expr21 + expr26);
  double expr28 = sqrt((expr18 / rho_R));
  double expr29 = sqrt((0.5 * (expr21 + expr26 + sqrt(((expr27 * expr27) - (4.0 * expr28 * expr28 * expr25 *
    expr25))))));
  double expr30 = fmin((expr3 - expr16), (expr17 - expr29));
  double expr31 = fmax((expr3 + expr16), (expr17 + expr29));
  double expr32 = (expr30 + expr31);
  double expr33 = (momx_R - momx_L);
  double expr34 = (expr31 - expr30);
  double expr35 = (((0.5 * (expr32 * expr1)) - expr33) / expr34);
  double expr36 = (0.5 * expr33);
  double expr37 = (expr24 + expr23);
  double expr38 = (expr11 + expr10);
  double expr39 = (((0.5 * (expr32 * expr33)) - (((expr22 + expr37) - expr18) - ((expr9 + expr38) - expr4))) / expr34);
  double expr40 = (momy_R - momy_L);
  double expr41 = (0.5 * expr40);
  double expr42 = (((0.5 * (expr32 * expr40)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L * momy_L) /
    rho_L) - (Bx_L * By_L)))) / expr34);
  double expr43 = (momz_R - momz_L);
  double expr44 = (0.5 * expr43);
  double expr45 = (((0.5 * (expr32 * expr43)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L * momz_L) /
    rho_L) - (Bx_L * Bz_L)))) / expr34);
  double expr46 = (Bx_R - Bx_L);
  double expr47 = (0.5 * expr46);
  double expr48 = (psi_R - psi_L);
  double expr49 = (((0.5 * (expr32 * expr46)) - expr48) / expr34);
  double expr50 = (By_R - By_L);
  double expr51 = (0.5 * expr50);
  double expr52 = (momy_R / rho_R);
  double expr53 = (momy_L / rho_L);
  double expr54 = (((0.5 * (expr32 * expr50)) - (((By_R * expr17) - (Bx_R * expr52)) - ((By_L * expr3) - (Bx_L *
    expr53)))) / expr34);
  double expr55 = (Bz_R - Bz_L);
  double expr56 = (0.5 * expr55);
  double expr57 = (momz_R / rho_R);
  double expr58 = (momz_L / rho_L);
  double expr59 = (((0.5 * (expr32 * expr55)) - (((Bz_R * expr17) - (Bx_R * expr57)) - ((Bz_L * expr3) - (Bx_L *
    expr58)))) / expr34);
  double expr60 = (energy_R - energy_L);
  double expr61 = (0.5 * expr60);
  double expr62 = (((0.5 * (expr32 * expr60)) - ((((energy_R + expr37) * expr17) - (Bx_R * ((Bx_R * expr17) + (By_R *
    expr52) + (Bz_R * expr57)))) - (((energy_L + expr38) * expr3) - (Bx_L * ((Bx_L * expr3) + (By_L * expr53) + (Bz_L *
    expr58)))))) / expr34);
  double expr63 = (0.5 * expr48);
  double expr64 = (ch * ch);
  double expr65 = (((0.5 * (expr32 * expr48)) - ((expr64 * Bx_R) - (expr64 * Bx_L))) / expr34);

  wave_family->wave1.wave_rho = (expr2 + expr35);
  wave_family->wave1.wave_momx = (expr36 + expr39);
  wave_family->wave1.wave_momy = (expr41 + expr42);
  wave_family->wave1.wave_momz = (expr44 + expr45);
  wave_family->wave1.wave_Bx = (expr47 + expr49);
  wave_family->wave1.wave_By = (expr51 + expr54);
  wave_family->wave1.wave_Bz = (expr56 + expr59);
  wave_family->wave1.wave_energy = (expr61 + expr62);
  wave_family->wave1.wave_psi = (expr63 + expr65);

  wave_family->wave2.wave_rho = (expr2 - expr35);
  wave_family->wave2.wave_momx = (expr36 - expr39);
  wave_family->wave2.wave_momy = (expr41 - expr42);
  wave_family->wave2.wave_momz = (expr44 - expr45);
  wave_family->wave2.wave_Bx = (expr47 - expr49);
  wave_family->wave2.wave_By = (expr51 - expr54);
  wave_family->wave2.wave_Bz = (expr56 - expr59);
  wave_family->wave2.wave_energy = (expr61 - expr62);
  wave_family->wave2.wave_psi = (expr63 - expr65);
}

static inline hyperbolic_ideal_mhd_1d_hll_waves_1D
create_waves()
{
  hyperbolic_ideal_mhd_1d_hll_waves_1D waves;

  waves.x_wave_family = hyperbolic_ideal_mhd_1d_hll_x_wave_family;
  
  return waves;
}

static inline bool
hyperbolic_ideal_mhd_1d_hll_x_waves_consistent(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_state *U,
  const hyperbolic_ideal_mhd_1d_parameters *P)
{
  hyperbolic_ideal_mhd_1d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_1d_hll_x_wave_family(C, C, U, U, P, &wave_family);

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
hyperbolic_ideal_mhd_1d_hll_x_waves_valid(const hyperbolic_ideal_mhd_1d_coordinates *C_L, const hyperbolic_ideal_mhd_1d_coordinates *C_R,
  const hyperbolic_ideal_mhd_1d_state *U_L, const hyperbolic_ideal_mhd_1d_state *U_R, const hyperbolic_ideal_mhd_1d_parameters *P)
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

  hyperbolic_ideal_mhd_1d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_1d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
} hyperbolic_ideal_mhd_1d_hll_speed_family;

typedef struct {
  void (*x_speed_family)(const hyperbolic_ideal_mhd_1d_coordinates *C_L, const hyperbolic_ideal_mhd_1d_coordinates *C_R,
    const hyperbolic_ideal_mhd_1d_state *U_L, const hyperbolic_ideal_mhd_1d_state *U_R,
    const hyperbolic_ideal_mhd_1d_parameters *P, hyperbolic_ideal_mhd_1d_hll_speed_family *speed_family);
} hyperbolic_ideal_mhd_1d_hll_speeds_1D;

static inline void
hyperbolic_ideal_mhd_1d_hll_x_speed_family(const hyperbolic_ideal_mhd_1d_coordinates *C_L, const hyperbolic_ideal_mhd_1d_coordinates *C_R,
  const hyperbolic_ideal_mhd_1d_state *U_L, const hyperbolic_ideal_mhd_1d_state *U_R,
  const hyperbolic_ideal_mhd_1d_parameters *P, hyperbolic_ideal_mhd_1d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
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
  double expr3 = (expr2 + (By_L * By_L) + (Bz_L * Bz_L));
  double expr4 = (sqrt(expr3) / sqrt(rho_L));
  double expr5 = (expr4 * expr4);
  double expr6 = (gas_gamma - 1.0);
  double expr7 = sqrt(((gas_gamma * (expr6 * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * expr3))))) / rho_L));
  double expr8 = (expr7 * expr7);
  double expr9 = (expr5 + expr8);
  double expr10 = sqrt((expr2 / rho_L));
  double expr11 = sqrt((0.5 * (expr5 + expr8 + sqrt(((expr9 * expr9) - (4.0 * expr10 * expr10 * expr7 * expr7))))));
  double expr12 = (momx_R / rho_R);
  double expr13 = (Bx_R * Bx_R);
  double expr14 = (expr13 + (By_R * By_R) + (Bz_R * Bz_R));
  double expr15 = (sqrt(expr14) / sqrt(rho_R));
  double expr16 = (expr15 * expr15);
  double expr17 = sqrt(((gas_gamma * (expr6 * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * expr14))))) / rho_R));
  double expr18 = (expr17 * expr17);
  double expr19 = (expr16 + expr18);
  double expr20 = sqrt((expr13 / rho_R));
  double expr21 = sqrt((0.5 * (expr16 + expr18 + sqrt(((expr19 * expr19) - (4.0 * expr20 * expr20 * expr17 *
    expr17))))));

  speed_family->speed1 = fmin((expr1 - expr11), (expr12 - expr21));
  speed_family->speed2 = fmax((expr1 + expr11), (expr12 + expr21));
}

static inline hyperbolic_ideal_mhd_1d_hll_speeds_1D
create_speeds()
{
  hyperbolic_ideal_mhd_1d_hll_speeds_1D speeds;

  speeds.x_speed_family = hyperbolic_ideal_mhd_1d_hll_x_speed_family;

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
} hyperbolic_ideal_mhd_1d_hll_fluctuation;

typedef struct {
  void (*x_fluctuation)(const hyperbolic_ideal_mhd_1d_coordinates *C_L, const hyperbolic_ideal_mhd_1d_coordinates *C_R,
    const hyperbolic_ideal_mhd_1d_state *U_L, const hyperbolic_ideal_mhd_1d_state *U_R,
    const hyperbolic_ideal_mhd_1d_parameters *P, hyperbolic_ideal_mhd_1d_hll_fluctuation *fluctuation);
} hyperbolic_ideal_mhd_1d_hll_fluctuations_1D;

static inline void
hyperbolic_ideal_mhd_1d_hll_x_left_fluctuation(const hyperbolic_ideal_mhd_1d_coordinates *C_L, const hyperbolic_ideal_mhd_1d_coordinates *C_R,
  const hyperbolic_ideal_mhd_1d_state *U_L, const hyperbolic_ideal_mhd_1d_state *U_R,
  const hyperbolic_ideal_mhd_1d_parameters *P, hyperbolic_ideal_mhd_1d_hll_fluctuation *left_fluctuation)
{
  hyperbolic_ideal_mhd_1d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_1d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_1d_hll_speed_family speed_family;
  hyperbolic_ideal_mhd_1d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_1d_hll_x_right_fluctuation(const hyperbolic_ideal_mhd_1d_coordinates *C_L, const hyperbolic_ideal_mhd_1d_coordinates *C_R,
  const hyperbolic_ideal_mhd_1d_state *U_L, const hyperbolic_ideal_mhd_1d_state *U_R,
  const hyperbolic_ideal_mhd_1d_parameters *P, hyperbolic_ideal_mhd_1d_hll_fluctuation *right_fluctuation)
{
  hyperbolic_ideal_mhd_1d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_1d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_1d_hll_speed_family speed_family;
  hyperbolic_ideal_mhd_1d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

static inline hyperbolic_ideal_mhd_1d_hll_fluctuations_1D
create_left_fluctuations()
{
  hyperbolic_ideal_mhd_1d_hll_fluctuations_1D left_fluctuations;

  left_fluctuations.x_fluctuation = hyperbolic_ideal_mhd_1d_hll_x_left_fluctuation;

  return left_fluctuations;
}

static inline hyperbolic_ideal_mhd_1d_hll_fluctuations_1D
create_right_fluctuations()
{
  hyperbolic_ideal_mhd_1d_hll_fluctuations_1D right_fluctuations;

  right_fluctuations.x_fluctuation = hyperbolic_ideal_mhd_1d_hll_x_right_fluctuation;

  return right_fluctuations;
}

static inline bool
hyperbolic_ideal_mhd_1d_hll_x_left_fluctuations_consistent(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_state *U,
  const hyperbolic_ideal_mhd_1d_parameters *P)
{
  hyperbolic_ideal_mhd_1d_hll_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_1d_hll_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
hyperbolic_ideal_mhd_1d_hll_x_right_fluctuations_consistent(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_state *U,
  const hyperbolic_ideal_mhd_1d_parameters *P)
{
  hyperbolic_ideal_mhd_1d_hll_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_1d_hll_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_1d_hll_x_fluctuations_valid(const hyperbolic_ideal_mhd_1d_coordinates *C_L, const hyperbolic_ideal_mhd_1d_coordinates *C_R,
  const hyperbolic_ideal_mhd_1d_state *U_L, const hyperbolic_ideal_mhd_1d_state *U_R, const hyperbolic_ideal_mhd_1d_parameters *P)
{
  hyperbolic_ideal_mhd_1d_flux left_flux;
  hyperbolic_ideal_mhd_1d_x_flux(C_L, P, U_L, &left_flux);

  hyperbolic_ideal_mhd_1d_flux right_flux;
  hyperbolic_ideal_mhd_1d_x_flux(C_R, P, U_R, &right_flux);

  double rho_flux_jump = right_flux.flux_rho - left_flux.flux_rho;
  double momx_flux_jump = right_flux.flux_momx - left_flux.flux_momx;
  double momy_flux_jump = right_flux.flux_momy - left_flux.flux_momy;
  double momz_flux_jump = right_flux.flux_momz - left_flux.flux_momz;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double energy_flux_jump = right_flux.flux_energy - left_flux.flux_energy;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;

  hyperbolic_ideal_mhd_1d_hll_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_1d_hll_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_ideal_mhd_1d_hll_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_1d_hll_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
  double dg_state_momx_0;
  double dg_state_momx_1;
  double dg_state_momx_2;
  double dg_state_momy_0;
  double dg_state_momy_1;
  double dg_state_momy_2;
  double dg_state_momz_0;
  double dg_state_momz_1;
  double dg_state_momz_2;
  double dg_state_Bx_0;
  double dg_state_Bx_1;
  double dg_state_Bx_2;
  double dg_state_By_0;
  double dg_state_By_1;
  double dg_state_By_2;
  double dg_state_Bz_0;
  double dg_state_Bz_1;
  double dg_state_Bz_2;
  double dg_state_energy_0;
  double dg_state_energy_1;
  double dg_state_energy_2;
  double dg_state_psi_0;
  double dg_state_psi_1;
  double dg_state_psi_2;
} hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_state;

typedef struct {
  double dg_basis_0;
  double dg_basis_1;
  double dg_basis_2;
} hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_basis;

typedef struct {
  void (*x_basis)(const double xi, hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_basis *basis);
} hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_basis_1D;

static inline void
hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_x_basis(const double xi, hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_basis *basis)
{
  basis->dg_basis_0 = 1.0;
  basis->dg_basis_1 = xi;
  basis->dg_basis_2 = (0.5 * ((3.0 * xi * xi) - 1.0));
}

static inline hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_basis_1D
create_basis()
{
  hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_basis_1D basis;

  basis.x_basis = hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_x_basis;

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
} hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_reconstruction;

typedef struct {
  void (*x_dg_reconstruction)(const double xi, const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_parameters *P,
    const hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_state *dg_state, hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_reconstruction *dg_reconstruction);
} hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_reconstruction_1D;

static inline void
hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_x_left_reconstruction(const double xi, const hyperbolic_ideal_mhd_1d_coordinates *C,
  const hyperbolic_ideal_mhd_1d_parameters *P, const hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_state *dg_state,
  hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_reconstruction *left_reconstruction)
{
  double x = C->x;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
  double rho_0 = dg_state->dg_state_rho_0;
  double rho_1 = dg_state->dg_state_rho_1;
  double rho_2 = dg_state->dg_state_rho_2;
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;

  left_reconstruction->dg_reconstruction_rho = ((rho_0 - rho_1) + rho_2);
  left_reconstruction->dg_reconstruction_momx = ((momx_0 - momx_1) + momx_2);
  left_reconstruction->dg_reconstruction_momy = ((momy_0 - momy_1) + momy_2);
  left_reconstruction->dg_reconstruction_momz = ((momz_0 - momz_1) + momz_2);
  left_reconstruction->dg_reconstruction_Bx = ((Bx_0 - Bx_1) + Bx_2);
  left_reconstruction->dg_reconstruction_By = ((By_0 - By_1) + By_2);
  left_reconstruction->dg_reconstruction_Bz = ((Bz_0 - Bz_1) + Bz_2);
  left_reconstruction->dg_reconstruction_energy = ((energy_0 - energy_1) + energy_2);
  left_reconstruction->dg_reconstruction_psi = ((psi_0 - psi_1) + psi_2);
}

static inline void
hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_x_right_reconstruction(const double xi, const hyperbolic_ideal_mhd_1d_coordinates *C,
  const hyperbolic_ideal_mhd_1d_parameters *P, const hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_state *dg_state,
  hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_reconstruction *right_reconstruction)
{
  double x = C->x;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
  double rho_0 = dg_state->dg_state_rho_0;
  double rho_1 = dg_state->dg_state_rho_1;
  double rho_2 = dg_state->dg_state_rho_2;
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;

  right_reconstruction->dg_reconstruction_rho = ((rho_0 + rho_1) + rho_2);
  right_reconstruction->dg_reconstruction_momx = ((momx_0 + momx_1) + momx_2);
  right_reconstruction->dg_reconstruction_momy = ((momy_0 + momy_1) + momy_2);
  right_reconstruction->dg_reconstruction_momz = ((momz_0 + momz_1) + momz_2);
  right_reconstruction->dg_reconstruction_Bx = ((Bx_0 + Bx_1) + Bx_2);
  right_reconstruction->dg_reconstruction_By = ((By_0 + By_1) + By_2);
  right_reconstruction->dg_reconstruction_Bz = ((Bz_0 + Bz_1) + Bz_2);
  right_reconstruction->dg_reconstruction_energy = ((energy_0 + energy_1) + energy_2);
  right_reconstruction->dg_reconstruction_psi = ((psi_0 + psi_1) + psi_2);
}

static inline hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_reconstruction_1D
create_left_reconstruction()
{
  hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_reconstruction_1D left_reconstruction;

  left_reconstruction.x_dg_reconstruction = hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_x_left_reconstruction;

  return left_reconstruction;
}

static inline hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_reconstruction_1D
create_right_reconstruction()
{
  hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_reconstruction_1D right_reconstruction;

  right_reconstruction.x_dg_reconstruction = hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_x_right_reconstruction;

  return right_reconstruction;
}

typedef struct {
  double dg_volume_integral_rho_0;
  double dg_volume_integral_rho_1;
  double dg_volume_integral_rho_2;
  double dg_volume_integral_momx_0;
  double dg_volume_integral_momx_1;
  double dg_volume_integral_momx_2;
  double dg_volume_integral_momy_0;
  double dg_volume_integral_momy_1;
  double dg_volume_integral_momy_2;
  double dg_volume_integral_momz_0;
  double dg_volume_integral_momz_1;
  double dg_volume_integral_momz_2;
  double dg_volume_integral_Bx_0;
  double dg_volume_integral_Bx_1;
  double dg_volume_integral_Bx_2;
  double dg_volume_integral_By_0;
  double dg_volume_integral_By_1;
  double dg_volume_integral_By_2;
  double dg_volume_integral_Bz_0;
  double dg_volume_integral_Bz_1;
  double dg_volume_integral_Bz_2;
  double dg_volume_integral_energy_0;
  double dg_volume_integral_energy_1;
  double dg_volume_integral_energy_2;
  double dg_volume_integral_psi_0;
  double dg_volume_integral_psi_1;
  double dg_volume_integral_psi_2;
} hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_volume_integral;

typedef struct {
  void (*x_volume_integral)(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_parameters *P,
    const hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_state *dg_state, hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_volume_integral *volume_integral);
} hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_volume_integrals_1D;

static inline void
hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_x_volume_integral(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_parameters *P,
  const hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_state *dg_state, hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_volume_integral *volume_integral)
{
  double x = C->x;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;
  double rho_0 = dg_state->dg_state_rho_0;
  double rho_1 = dg_state->dg_state_rho_1;
  double rho_2 = dg_state->dg_state_rho_2;
  double momx_0 = dg_state->dg_state_momx_0;
  double momx_1 = dg_state->dg_state_momx_1;
  double momx_2 = dg_state->dg_state_momx_2;
  double momy_0 = dg_state->dg_state_momy_0;
  double momy_1 = dg_state->dg_state_momy_1;
  double momy_2 = dg_state->dg_state_momy_2;
  double momz_0 = dg_state->dg_state_momz_0;
  double momz_1 = dg_state->dg_state_momz_1;
  double momz_2 = dg_state->dg_state_momz_2;
  double Bx_0 = dg_state->dg_state_Bx_0;
  double Bx_1 = dg_state->dg_state_Bx_1;
  double Bx_2 = dg_state->dg_state_Bx_2;
  double By_0 = dg_state->dg_state_By_0;
  double By_1 = dg_state->dg_state_By_1;
  double By_2 = dg_state->dg_state_By_2;
  double Bz_0 = dg_state->dg_state_Bz_0;
  double Bz_1 = dg_state->dg_state_Bz_1;
  double Bz_2 = dg_state->dg_state_Bz_2;
  double energy_0 = dg_state->dg_state_energy_0;
  double energy_1 = dg_state->dg_state_energy_1;
  double energy_2 = dg_state->dg_state_energy_2;
  double psi_0 = dg_state->dg_state_psi_0;
  double psi_1 = dg_state->dg_state_psi_1;
  double psi_2 = dg_state->dg_state_psi_2;
  double expr1 = (5.0 / 9.0);
  double expr2 = sqrt((3.0 / 5.0));
  double expr3 = (expr2 * momx_1);
  double expr4 = (0.4 * momx_2);
  double expr5 = ((momx_0 - expr3) + expr4);
  double expr6 = (8.0 / 9.0);
  double expr7 = (momx_0 - (0.5 * momx_2));
  double expr8 = ((momx_0 + expr3) + expr4);
  double expr9 = (expr2 * rho_1);
  double expr10 = (0.4 * rho_2);
  double expr11 = ((rho_0 - expr9) + expr10);
  double expr12 = ((expr5 * expr5) / expr11);
  double expr13 = (gas_gamma - 1.0);
  double expr14 = (expr2 * energy_1);
  double expr15 = (0.4 * energy_2);
  double expr16 = ((energy_0 - expr14) + expr15);
  double expr17 = (expr2 * momy_1);
  double expr18 = (0.4 * momy_2);
  double expr19 = ((momy_0 - expr17) + expr18);
  double expr20 = (expr2 * momz_1);
  double expr21 = (0.4 * momz_2);
  double expr22 = ((momz_0 - expr20) + expr21);
  double expr23 = (expr2 * Bx_1);
  double expr24 = (0.4 * Bx_2);
  double expr25 = ((Bx_0 - expr23) + expr24);
  double expr26 = (expr25 * expr25);
  double expr27 = (expr2 * By_1);
  double expr28 = (0.4 * By_2);
  double expr29 = ((By_0 - expr27) + expr28);
  double expr30 = (expr2 * Bz_1);
  double expr31 = (0.4 * Bz_2);
  double expr32 = ((Bz_0 - expr30) + expr31);
  double expr33 = (0.5 * (expr26 + (expr29 * expr29) + (expr32 * expr32)));
  double expr34 = ((expr13 * (expr16 - ((0.5 * (expr12 + ((expr19 * expr19) / expr11) + ((expr22 * expr22) / expr11))) +
    expr33))) + expr33);
  double expr35 = ((expr12 + expr34) - expr26);
  double expr36 = (rho_0 - (0.5 * rho_2));
  double expr37 = ((expr7 * expr7) / expr36);
  double expr38 = (energy_0 - (0.5 * energy_2));
  double expr39 = (momy_0 - (0.5 * momy_2));
  double expr40 = (momz_0 - (0.5 * momz_2));
  double expr41 = (Bx_0 - (0.5 * Bx_2));
  double expr42 = (expr41 * expr41);
  double expr43 = (By_0 - (0.5 * By_2));
  double expr44 = (Bz_0 - (0.5 * Bz_2));
  double expr45 = (0.5 * (expr42 + (expr43 * expr43) + (expr44 * expr44)));
  double expr46 = ((expr13 * (expr38 - ((0.5 * (expr37 + ((expr39 * expr39) / expr36) + ((expr40 * expr40) / expr36))) +
    expr45))) + expr45);
  double expr47 = ((rho_0 + expr9) + expr10);
  double expr48 = ((expr8 * expr8) / expr47);
  double expr49 = ((energy_0 + expr14) + expr15);
  double expr50 = ((momy_0 + expr17) + expr18);
  double expr51 = ((momz_0 + expr20) + expr21);
  double expr52 = ((Bx_0 + expr23) + expr24);
  double expr53 = (expr52 * expr52);
  double expr54 = ((By_0 + expr27) + expr28);
  double expr55 = ((Bz_0 + expr30) + expr31);
  double expr56 = (0.5 * (expr53 + (expr54 * expr54) + (expr55 * expr55)));
  double expr57 = ((expr13 * (expr49 - ((0.5 * (expr48 + ((expr50 * expr50) / expr47) + ((expr51 * expr51) / expr47))) +
    expr56))) + expr56);
  double expr58 = ((expr48 + expr57) - expr53);
  double expr59 = (((expr5 * expr19) / expr11) - (expr25 * expr29));
  double expr60 = (((expr8 * expr50) / expr47) - (expr52 * expr54));
  double expr61 = (((expr5 * expr22) / expr11) - (expr25 * expr32));
  double expr62 = (((expr8 * expr51) / expr47) - (expr52 * expr55));
  double expr63 = (expr2 * psi_1);
  double expr64 = (0.4 * psi_2);
  double expr65 = ((psi_0 - expr63) + expr64);
  double expr66 = ((psi_0 + expr63) + expr64);
  double expr67 = (expr5 / expr11);
  double expr68 = (expr19 / expr11);
  double expr69 = ((expr29 * expr67) - (expr25 * expr68));
  double expr70 = (expr7 / expr36);
  double expr71 = (expr39 / expr36);
  double expr72 = (expr8 / expr47);
  double expr73 = (expr50 / expr47);
  double expr74 = ((expr54 * expr72) - (expr52 * expr73));
  double expr75 = (expr22 / expr11);
  double expr76 = ((expr32 * expr67) - (expr25 * expr75));
  double expr77 = (expr40 / expr36);
  double expr78 = (expr51 / expr47);
  double expr79 = ((expr55 * expr72) - (expr52 * expr78));
  double expr80 = (((expr16 + expr34) * expr67) - (expr25 * ((expr25 * expr67) + (expr29 * expr68) + (expr32 *
    expr75))));
  double expr81 = (((expr49 + expr57) * expr72) - (expr52 * ((expr52 * expr72) + (expr54 * expr73) + (expr55 *
    expr78))));
  double expr82 = (ch * ch);
  double expr83 = (expr82 * expr25);
  double expr84 = (expr82 * expr52);
  double expr85 = ((5.0 / 3.0) * expr2);

  volume_integral->dg_volume_integral_rho_0 = 0.0;
  volume_integral->dg_volume_integral_rho_1 = (((expr1 * expr5) + (expr6 * expr7)) + (expr1 * expr8));
  volume_integral->dg_volume_integral_rho_2 = (expr85 * (expr8 - expr5));

  volume_integral->dg_volume_integral_momx_0 = 0.0;
  volume_integral->dg_volume_integral_momx_1 = (((expr1 * expr35) + (expr6 * ((expr37 + expr46) - expr42))) + (expr1 *
    expr58));
  volume_integral->dg_volume_integral_momx_2 = (expr85 * (expr58 - expr35));

  volume_integral->dg_volume_integral_momy_0 = 0.0;
  volume_integral->dg_volume_integral_momy_1 = (((expr1 * expr59) + (expr6 * (((expr7 * expr39) / expr36) - (expr41 *
    expr43)))) + (expr1 * expr60));
  volume_integral->dg_volume_integral_momy_2 = (expr85 * (expr60 - expr59));

  volume_integral->dg_volume_integral_momz_0 = 0.0;
  volume_integral->dg_volume_integral_momz_1 = (((expr1 * expr61) + (expr6 * (((expr7 * expr40) / expr36) - (expr41 *
    expr44)))) + (expr1 * expr62));
  volume_integral->dg_volume_integral_momz_2 = (expr85 * (expr62 - expr61));

  volume_integral->dg_volume_integral_Bx_0 = 0.0;
  volume_integral->dg_volume_integral_Bx_1 = (((expr1 * expr65) + (expr6 * (psi_0 - (0.5 * psi_2)))) + (expr1 *
    expr66));
  volume_integral->dg_volume_integral_Bx_2 = (expr85 * (expr66 - expr65));

  volume_integral->dg_volume_integral_By_0 = 0.0;
  volume_integral->dg_volume_integral_By_1 = (((expr1 * expr69) + (expr6 * ((expr43 * expr70) - (expr41 * expr71)))) +
    (expr1 * expr74));
  volume_integral->dg_volume_integral_By_2 = (expr85 * (expr74 - expr69));

  volume_integral->dg_volume_integral_Bz_0 = 0.0;
  volume_integral->dg_volume_integral_Bz_1 = (((expr1 * expr76) + (expr6 * ((expr44 * expr70) - (expr41 * expr77)))) +
    (expr1 * expr79));
  volume_integral->dg_volume_integral_Bz_2 = (expr85 * (expr79 - expr76));

  volume_integral->dg_volume_integral_energy_0 = 0.0;
  volume_integral->dg_volume_integral_energy_1 = (((expr1 * expr80) + (expr6 * (((expr38 + expr46) * expr70) - (expr41 *
    ((expr41 * expr70) + (expr43 * expr71) + (expr44 * expr77)))))) + (expr1 * expr81));
  volume_integral->dg_volume_integral_energy_2 = (expr85 * (expr81 - expr80));

  volume_integral->dg_volume_integral_psi_0 = 0.0;
  volume_integral->dg_volume_integral_psi_1 = (((expr1 * expr83) + (expr6 * (expr82 * expr41))) + (expr1 * expr84));
  volume_integral->dg_volume_integral_psi_2 = (expr85 * (expr84 - expr83));
}

static inline hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_volume_integrals_1D
create_volume_integrals()
{
  hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_volume_integrals_1D volume_integrals;

  volume_integrals.x_volume_integral = hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_x_volume_integral;

  return volume_integrals;
}

static inline void
hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_evaluate_reference(const double xi, const hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_state *dg_state,
    hyperbolic_ideal_mhd_1d_state *U_eval)
{
  hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_basis x_basis;
  hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_x_basis(xi, &x_basis);

  U_eval->rho = 
    (dg_state->dg_state_rho_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_rho_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_rho_2 * x_basis.dg_basis_2);

  U_eval->momx = 
    (dg_state->dg_state_momx_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_momx_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_momx_2 * x_basis.dg_basis_2);

  U_eval->momy = 
    (dg_state->dg_state_momy_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_momy_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_momy_2 * x_basis.dg_basis_2);

  U_eval->momz = 
    (dg_state->dg_state_momz_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_momz_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_momz_2 * x_basis.dg_basis_2);

  U_eval->Bx = 
    (dg_state->dg_state_Bx_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_Bx_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_Bx_2 * x_basis.dg_basis_2);

  U_eval->By = 
    (dg_state->dg_state_By_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_By_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_By_2 * x_basis.dg_basis_2);

  U_eval->Bz = 
    (dg_state->dg_state_Bz_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_Bz_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_Bz_2 * x_basis.dg_basis_2);

  U_eval->energy = 
    (dg_state->dg_state_energy_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_energy_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_energy_2 * x_basis.dg_basis_2);

  U_eval->psi = 
    (dg_state->dg_state_psi_0 * x_basis.dg_basis_0) + 
    (dg_state->dg_state_psi_1 * x_basis.dg_basis_1) + 
    (dg_state->dg_state_psi_2 * x_basis.dg_basis_2);
}

static inline void
hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_evaluate(const hyperbolic_ideal_mhd_1d_coordinates *C_L, const hyperbolic_ideal_mhd_1d_coordinates *C,
  const hyperbolic_ideal_mhd_1d_coordinates *C_R, const hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_state *dg_state,
  hyperbolic_ideal_mhd_1d_state *U_eval)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;

  double xi = ((2.0 * x) - x_L - x_R) / (x_R - x_L);

  hyperbolic_ideal_mhd_1d_p2_modal_dg_hyperbolic_ideal_mhd_1d_evaluate_reference(xi, dg_state, U_eval);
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
} hyperbolic_ideal_mhd_1d_ssp_rk3_stage;

typedef struct {
  hyperbolic_ideal_mhd_1d_ssp_rk3_stage stage1;
  hyperbolic_ideal_mhd_1d_ssp_rk3_stage stage2;
  hyperbolic_ideal_mhd_1d_ssp_rk3_stage stage3;
} hyperbolic_ideal_mhd_1d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const hyperbolic_ideal_mhd_1d_coordinates *C0, const hyperbolic_ideal_mhd_1d_coordinates *C1,
    const hyperbolic_ideal_mhd_1d_coordinates *C2, const hyperbolic_ideal_mhd_1d_state *U0, const hyperbolic_ideal_mhd_1d_state *U1,
    const hyperbolic_ideal_mhd_1d_state *U2, const hyperbolic_ideal_mhd_1d_state *U0_RHS, const hyperbolic_ideal_mhd_1d_state *U1_RHS,
    const hyperbolic_ideal_mhd_1d_state *U2_RHS, const hyperbolic_ideal_mhd_1d_parameters *P, const double dt,
    hyperbolic_ideal_mhd_1d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const hyperbolic_ideal_mhd_1d_coordinates *C0, const hyperbolic_ideal_mhd_1d_coordinates *C1,
    const hyperbolic_ideal_mhd_1d_coordinates *C2, const hyperbolic_ideal_mhd_1d_state *U0, const hyperbolic_ideal_mhd_1d_state *U1,
    const hyperbolic_ideal_mhd_1d_state *U2, const hyperbolic_ideal_mhd_1d_state *U0_RHS, const hyperbolic_ideal_mhd_1d_state *U1_RHS,
    const hyperbolic_ideal_mhd_1d_state *U2_RHS, const hyperbolic_ideal_mhd_1d_parameters *P, const double dt,
    hyperbolic_ideal_mhd_1d_ssp_rk3_stage_family *stage_family);
} hyperbolic_ideal_mhd_1d_ssp_rk3_stages_1D;

static inline void
hyperbolic_ideal_mhd_1d_ssp_rk3_x_stage_family(const hyperbolic_ideal_mhd_1d_coordinates *C0, const hyperbolic_ideal_mhd_1d_coordinates *C1,
  const hyperbolic_ideal_mhd_1d_coordinates *C2, const hyperbolic_ideal_mhd_1d_state *U0, const hyperbolic_ideal_mhd_1d_state *U1,
  const hyperbolic_ideal_mhd_1d_state *U2, const hyperbolic_ideal_mhd_1d_state *U0_RHS, const hyperbolic_ideal_mhd_1d_state *U1_RHS,
  const hyperbolic_ideal_mhd_1d_state *U2_RHS, const hyperbolic_ideal_mhd_1d_parameters *P, const double dt,
  hyperbolic_ideal_mhd_1d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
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
hyperbolic_ideal_mhd_1d_ssp_rk3_source_stage_family(const hyperbolic_ideal_mhd_1d_coordinates *C0, const hyperbolic_ideal_mhd_1d_coordinates *C1,
  const hyperbolic_ideal_mhd_1d_coordinates *C2, const hyperbolic_ideal_mhd_1d_state *U0, const hyperbolic_ideal_mhd_1d_state *U1,
  const hyperbolic_ideal_mhd_1d_state *U2, const hyperbolic_ideal_mhd_1d_state *U0_RHS, const hyperbolic_ideal_mhd_1d_state *U1_RHS,
  const hyperbolic_ideal_mhd_1d_state *U2_RHS, const hyperbolic_ideal_mhd_1d_parameters *P, const double dt,
  hyperbolic_ideal_mhd_1d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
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

static inline hyperbolic_ideal_mhd_1d_ssp_rk3_stages_1D
create_stages()
{
  hyperbolic_ideal_mhd_1d_ssp_rk3_stages_1D stages;

  stages.x_stage_family = hyperbolic_ideal_mhd_1d_ssp_rk3_x_stage_family;
  stages.source_stage_family = hyperbolic_ideal_mhd_1d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
hyperbolic_ideal_mhd_1d_ssp_rk3_x_stages_consistent(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_state *U,
  const hyperbolic_ideal_mhd_1d_state *U_RHS, const hyperbolic_ideal_mhd_1d_parameters *P)
{
  hyperbolic_ideal_mhd_1d_ssp_rk3_stage_family stage_family;
  hyperbolic_ideal_mhd_1d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
hyperbolic_ideal_mhd_1d_ssp_rk3_source_stages_consistent(const hyperbolic_ideal_mhd_1d_coordinates *C, const hyperbolic_ideal_mhd_1d_state *U,
  const hyperbolic_ideal_mhd_1d_state *U_RHS, const hyperbolic_ideal_mhd_1d_parameters *P)
{
  hyperbolic_ideal_mhd_1d_ssp_rk3_stage_family stage_family;
  hyperbolic_ideal_mhd_1d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
                    