
#include <math.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
  double x;
  double y;
  double z;
} hyperbolic_ideal_mhd_3d_coordinates;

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
} hyperbolic_ideal_mhd_3d_state;

static inline bool
hyperbolic_ideal_mhd_3d_state_valid(const hyperbolic_ideal_mhd_3d_state *U)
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
} hyperbolic_ideal_mhd_3d_parameters;

static inline bool
hyperbolic_ideal_mhd_3d_parameters_valid(const hyperbolic_ideal_mhd_3d_parameters *P)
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
} hyperbolic_ideal_mhd_3d_flux;

typedef struct {
  void (*x_flux)(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
    const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_flux *flux);
  void (*y_flux)(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
    const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_flux *flux);
  void (*z_flux)(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
    const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_flux *flux);
} hyperbolic_ideal_mhd_3d_fluxes_3D;

static inline void
hyperbolic_ideal_mhd_3d_x_flux(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double expr3 = ((momz * momz) / rho);
  double expr4 = (Bx * Bx);
  double expr5 = (By * By);
  double expr6 = (Bz * Bz);
  double expr7 = (0.5 * (expr4 + expr5 + expr6));
  double expr8 = (((gas_gamma - 1.0) * (energy - ((0.5 * (expr1 + expr2 + expr3)) + expr7))) + expr7);
  double expr9 = (momx / rho);
  double expr10 = (By * expr9);
  double expr11 = (momy / rho);
  double expr12 = (Bx * expr11);
  double expr13 = (Bz * expr9);
  double expr14 = (momz / rho);
  double expr15 = (Bx * expr14);
  double expr16 = (energy + expr8);
  double expr17 = ((Bx * expr9) + (By * expr11) + (Bz * expr14));
  double expr18 = (ch * ch);
  double expr19 = (Bz * expr11);
  double expr20 = (By * expr14);

  flux->flux_rho = momx;
  flux->flux_momx = ((expr1 + expr8) - expr4);
  flux->flux_momy = (((momx * momy) / rho) - (Bx * By));
  flux->flux_momz = (((momx * momz) / rho) - (Bx * Bz));
  flux->flux_Bx = psi;
  flux->flux_By = (expr10 - expr12);
  flux->flux_Bz = (expr13 - expr15);
  flux->flux_energy = ((expr16 * expr9) - (Bx * expr17));
  flux->flux_psi = (expr18 * Bx);
}

static inline void
hyperbolic_ideal_mhd_3d_y_flux(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double expr3 = ((momz * momz) / rho);
  double expr4 = (Bx * Bx);
  double expr5 = (By * By);
  double expr6 = (Bz * Bz);
  double expr7 = (0.5 * (expr4 + expr5 + expr6));
  double expr8 = (((gas_gamma - 1.0) * (energy - ((0.5 * (expr1 + expr2 + expr3)) + expr7))) + expr7);
  double expr9 = (momx / rho);
  double expr10 = (By * expr9);
  double expr11 = (momy / rho);
  double expr12 = (Bx * expr11);
  double expr13 = (Bz * expr9);
  double expr14 = (momz / rho);
  double expr15 = (Bx * expr14);
  double expr16 = (energy + expr8);
  double expr17 = ((Bx * expr9) + (By * expr11) + (Bz * expr14));
  double expr18 = (ch * ch);
  double expr19 = (Bz * expr11);
  double expr20 = (By * expr14);

  flux->flux_rho = momy;
  flux->flux_momx = (((momy * momx) / rho) - (By * Bx));
  flux->flux_momy = ((expr2 + expr8) - expr5);
  flux->flux_momz = (((momy * momz) / rho) - (By * Bz));
  flux->flux_Bx = (expr12 - expr10);
  flux->flux_By = psi;
  flux->flux_Bz = (expr19 - expr20);
  flux->flux_energy = ((expr16 * expr11) - (By * expr17));
  flux->flux_psi = (expr18 * By);
}

static inline void
hyperbolic_ideal_mhd_3d_z_flux(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double expr3 = ((momz * momz) / rho);
  double expr4 = (Bx * Bx);
  double expr5 = (By * By);
  double expr6 = (Bz * Bz);
  double expr7 = (0.5 * (expr4 + expr5 + expr6));
  double expr8 = (((gas_gamma - 1.0) * (energy - ((0.5 * (expr1 + expr2 + expr3)) + expr7))) + expr7);
  double expr9 = (momx / rho);
  double expr10 = (By * expr9);
  double expr11 = (momy / rho);
  double expr12 = (Bx * expr11);
  double expr13 = (Bz * expr9);
  double expr14 = (momz / rho);
  double expr15 = (Bx * expr14);
  double expr16 = (energy + expr8);
  double expr17 = ((Bx * expr9) + (By * expr11) + (Bz * expr14));
  double expr18 = (ch * ch);
  double expr19 = (Bz * expr11);
  double expr20 = (By * expr14);

  flux->flux_rho = momz;
  flux->flux_momx = (((momz * momx) / rho) - (Bz * Bx));
  flux->flux_momy = (((momz * momy) / rho) - (Bz * By));
  flux->flux_momz = ((expr3 + expr8) - expr6);
  flux->flux_Bx = (expr15 - expr13);
  flux->flux_By = (expr20 - expr19);
  flux->flux_Bz = psi;
  flux->flux_energy = ((expr16 * expr14) - (Bz * expr17));
  flux->flux_psi = (expr18 * Bz);
}

static inline hyperbolic_ideal_mhd_3d_fluxes_3D
create_fluxes()
{
  hyperbolic_ideal_mhd_3d_fluxes_3D fluxes;

  fluxes.x_flux = hyperbolic_ideal_mhd_3d_x_flux;
  fluxes.y_flux = hyperbolic_ideal_mhd_3d_y_flux;
  fluxes.z_flux = hyperbolic_ideal_mhd_3d_z_flux;
  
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
} hyperbolic_ideal_mhd_3d_wavespeed;

typedef struct {
  void (*x_wavespeed)(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
    const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_wavespeed *wavespeed);
  void (*y_wavespeed)(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
    const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_wavespeed *wavespeed);
  void (*z_wavespeed)(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
    const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_wavespeed *wavespeed);
} hyperbolic_ideal_mhd_3d_wavespeed_estimate_3D;

static inline void
hyperbolic_ideal_mhd_3d_x_wavespeed(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double expr5 = (Bz * Bz);
  double expr6 = (expr3 + expr4 + expr5);
  double expr7 = (sqrt(expr6) / sqrt(rho));
  double expr8 = (expr7 * expr7);
  double expr9 = sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * expr6))))) / rho));
  double expr10 = (expr9 * expr9);
  double expr11 = (expr8 + expr10);
  double expr12 = (expr11 * expr11);
  double expr13 = sqrt((expr3 / rho));
  double expr14 = sqrt((expr12 - (4.0 * expr13 * expr13 * expr9 * expr9)));
  double expr15 = sqrt((0.5 * (expr8 + expr10 + expr14)));
  double expr16 = sqrt((0.5 * (expr11 - expr14)));
  double expr17 = (momy / rho);
  double expr18 = sqrt((expr4 / rho));
  double expr19 = sqrt((expr12 - (4.0 * expr18 * expr18 * expr9 * expr9)));
  double expr20 = sqrt((0.5 * (expr8 + expr10 + expr19)));
  double expr21 = sqrt((0.5 * (expr11 - expr19)));
  double expr22 = (momz / rho);
  double expr23 = sqrt((expr5 / rho));
  double expr24 = sqrt((expr12 - (4.0 * expr23 * expr23 * expr9 * expr9)));
  double expr25 = sqrt((0.5 * (expr8 + expr10 + expr24)));
  double expr26 = sqrt((0.5 * (expr11 - expr24)));

  wavespeed->mu1 = expr1;
  wavespeed->mu2 = (expr2 - expr15);
  wavespeed->mu3 = (expr2 - expr16);
  wavespeed->mu4 = (expr2 - expr13);
  wavespeed->mu5 = expr2;
  wavespeed->mu6 = (expr2 + expr13);
  wavespeed->mu7 = (expr2 + expr16);
  wavespeed->mu8 = (expr2 + expr15);
  wavespeed->mu9 = ch;
}

static inline void
hyperbolic_ideal_mhd_3d_y_wavespeed(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double expr5 = (Bz * Bz);
  double expr6 = (expr3 + expr4 + expr5);
  double expr7 = (sqrt(expr6) / sqrt(rho));
  double expr8 = (expr7 * expr7);
  double expr9 = sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * expr6))))) / rho));
  double expr10 = (expr9 * expr9);
  double expr11 = (expr8 + expr10);
  double expr12 = (expr11 * expr11);
  double expr13 = sqrt((expr3 / rho));
  double expr14 = sqrt((expr12 - (4.0 * expr13 * expr13 * expr9 * expr9)));
  double expr15 = sqrt((0.5 * (expr8 + expr10 + expr14)));
  double expr16 = sqrt((0.5 * (expr11 - expr14)));
  double expr17 = (momy / rho);
  double expr18 = sqrt((expr4 / rho));
  double expr19 = sqrt((expr12 - (4.0 * expr18 * expr18 * expr9 * expr9)));
  double expr20 = sqrt((0.5 * (expr8 + expr10 + expr19)));
  double expr21 = sqrt((0.5 * (expr11 - expr19)));
  double expr22 = (momz / rho);
  double expr23 = sqrt((expr5 / rho));
  double expr24 = sqrt((expr12 - (4.0 * expr23 * expr23 * expr9 * expr9)));
  double expr25 = sqrt((0.5 * (expr8 + expr10 + expr24)));
  double expr26 = sqrt((0.5 * (expr11 - expr24)));

  wavespeed->mu1 = expr1;
  wavespeed->mu2 = (expr17 - expr20);
  wavespeed->mu3 = (expr17 - expr21);
  wavespeed->mu4 = (expr17 - expr18);
  wavespeed->mu5 = expr17;
  wavespeed->mu6 = (expr17 + expr18);
  wavespeed->mu7 = (expr17 + expr21);
  wavespeed->mu8 = (expr17 + expr20);
  wavespeed->mu9 = ch;
}

static inline void
hyperbolic_ideal_mhd_3d_z_wavespeed(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double expr5 = (Bz * Bz);
  double expr6 = (expr3 + expr4 + expr5);
  double expr7 = (sqrt(expr6) / sqrt(rho));
  double expr8 = (expr7 * expr7);
  double expr9 = sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * expr6))))) / rho));
  double expr10 = (expr9 * expr9);
  double expr11 = (expr8 + expr10);
  double expr12 = (expr11 * expr11);
  double expr13 = sqrt((expr3 / rho));
  double expr14 = sqrt((expr12 - (4.0 * expr13 * expr13 * expr9 * expr9)));
  double expr15 = sqrt((0.5 * (expr8 + expr10 + expr14)));
  double expr16 = sqrt((0.5 * (expr11 - expr14)));
  double expr17 = (momy / rho);
  double expr18 = sqrt((expr4 / rho));
  double expr19 = sqrt((expr12 - (4.0 * expr18 * expr18 * expr9 * expr9)));
  double expr20 = sqrt((0.5 * (expr8 + expr10 + expr19)));
  double expr21 = sqrt((0.5 * (expr11 - expr19)));
  double expr22 = (momz / rho);
  double expr23 = sqrt((expr5 / rho));
  double expr24 = sqrt((expr12 - (4.0 * expr23 * expr23 * expr9 * expr9)));
  double expr25 = sqrt((0.5 * (expr8 + expr10 + expr24)));
  double expr26 = sqrt((0.5 * (expr11 - expr24)));

  wavespeed->mu1 = expr1;
  wavespeed->mu2 = (expr22 - expr25);
  wavespeed->mu3 = (expr22 - expr26);
  wavespeed->mu4 = (expr22 - expr23);
  wavespeed->mu5 = expr22;
  wavespeed->mu6 = (expr22 + expr23);
  wavespeed->mu7 = (expr22 + expr26);
  wavespeed->mu8 = (expr22 + expr25);
  wavespeed->mu9 = ch;
}

static inline hyperbolic_ideal_mhd_3d_wavespeed_estimate_3D
create_wavespeeds()
{
  hyperbolic_ideal_mhd_3d_wavespeed_estimate_3D wavespeed_estimate;

  wavespeed_estimate.x_wavespeed = hyperbolic_ideal_mhd_3d_x_wavespeed;
  wavespeed_estimate.y_wavespeed = hyperbolic_ideal_mhd_3d_y_wavespeed;
  wavespeed_estimate.z_wavespeed = hyperbolic_ideal_mhd_3d_z_wavespeed;
  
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
  double rho_z;
  double momx_z;
  double momy_z;
  double momz_z;
  double Bx_z;
  double By_z;
  double Bz_z;
  double energy_z;
  double psi_z;
} hyperbolic_ideal_mhd_3d_gradient;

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
} hyperbolic_ideal_mhd_3d_diffusive_flux;

typedef struct {
  void (*x_diffusive_flux)(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
    const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_gradient *DU, hyperbolic_ideal_mhd_3d_diffusive_flux *flux);
  void (*y_diffusive_flux)(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
    const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_gradient *DU, hyperbolic_ideal_mhd_3d_diffusive_flux *flux);
  void (*z_diffusive_flux)(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
    const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_gradient *DU, hyperbolic_ideal_mhd_3d_diffusive_flux *flux);
} hyperbolic_ideal_mhd_3d_diffusive_fluxes_3D;

static inline void
hyperbolic_ideal_mhd_3d_x_diffusive_flux(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_gradient *DU, hyperbolic_ideal_mhd_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double rho_z = DU->rho_z;
  double momx_z = DU->momx_z;
  double momy_z = DU->momy_z;
  double momz_z = DU->momz_z;
  double Bx_z = DU->Bx_z;
  double By_z = DU->By_z;
  double Bz_z = DU->Bz_z;
  double energy_z = DU->energy_z;
  double psi_z = DU->psi_z;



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
hyperbolic_ideal_mhd_3d_y_diffusive_flux(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_gradient *DU, hyperbolic_ideal_mhd_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double rho_z = DU->rho_z;
  double momx_z = DU->momx_z;
  double momy_z = DU->momy_z;
  double momz_z = DU->momz_z;
  double Bx_z = DU->Bx_z;
  double By_z = DU->By_z;
  double Bz_z = DU->Bz_z;
  double energy_z = DU->energy_z;
  double psi_z = DU->psi_z;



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
hyperbolic_ideal_mhd_3d_z_diffusive_flux(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_gradient *DU, hyperbolic_ideal_mhd_3d_diffusive_flux *diffusive_flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
  double rho_z = DU->rho_z;
  double momx_z = DU->momx_z;
  double momy_z = DU->momy_z;
  double momz_z = DU->momz_z;
  double Bx_z = DU->Bx_z;
  double By_z = DU->By_z;
  double Bz_z = DU->Bz_z;
  double energy_z = DU->energy_z;
  double psi_z = DU->psi_z;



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

static inline hyperbolic_ideal_mhd_3d_diffusive_fluxes_3D
create_diffusive_fluxes()
{
  hyperbolic_ideal_mhd_3d_diffusive_fluxes_3D diffusive_fluxes;

  diffusive_fluxes.x_diffusive_flux = hyperbolic_ideal_mhd_3d_x_diffusive_flux;
  diffusive_fluxes.y_diffusive_flux = hyperbolic_ideal_mhd_3d_y_diffusive_flux;
  diffusive_fluxes.z_diffusive_flux = hyperbolic_ideal_mhd_3d_z_diffusive_flux;
  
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
} hyperbolic_ideal_mhd_3d_source;

static inline void
hyperbolic_ideal_mhd_3d_source_term(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_source *source)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
} hyperbolic_ideal_mhd_3d_source_speed;

static inline void
hyperbolic_ideal_mhd_3d_source_speed_estimate(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_source_speed *source_speed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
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
} hyperbolic_ideal_mhd_3d_hll_wave;

typedef struct {
  hyperbolic_ideal_mhd_3d_hll_wave wave1;
  hyperbolic_ideal_mhd_3d_hll_wave wave2;
} hyperbolic_ideal_mhd_3d_hll_wave_family;

typedef struct {
  void (*x_wave_family)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_wave_family *wave_family);
  void (*y_wave_family)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_wave_family *wave_family);
  void (*z_wave_family)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_wave_family *wave_family);
} hyperbolic_ideal_mhd_3d_hll_waves_3D;

static inline void
hyperbolic_ideal_mhd_3d_hll_x_wave_family(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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
  double expr6 = (Bz_L * Bz_L);
  double expr7 = (expr4 + expr5 + expr6);
  double expr8 = (sqrt(expr7) / sqrt(rho_L));
  double expr9 = (expr8 * expr8);
  double expr10 = (gas_gamma - 1.0);
  double expr11 = ((momx_L * momx_L) / rho_L);
  double expr12 = ((momy_L * momy_L) / rho_L);
  double expr13 = ((momz_L * momz_L) / rho_L);
  double expr14 = (0.5 * expr7);
  double expr15 = (expr10 * (energy_L - ((0.5 * (expr11 + expr12 + expr13)) + expr14)));
  double expr16 = sqrt(((gas_gamma * expr15) / rho_L));
  double expr17 = (expr16 * expr16);
  double expr18 = (expr9 + expr17);
  double expr19 = (expr18 * expr18);
  double expr20 = sqrt((expr4 / rho_L));
  double expr21 = sqrt((0.5 * (expr9 + expr17 + sqrt((expr19 - (4.0 * expr20 * expr20 * expr16 * expr16))))));
  double expr22 = (momx_R / rho_R);
  double expr23 = (Bx_R * Bx_R);
  double expr24 = (By_R * By_R);
  double expr25 = (Bz_R * Bz_R);
  double expr26 = (expr23 + expr24 + expr25);
  double expr27 = (sqrt(expr26) / sqrt(rho_R));
  double expr28 = (expr27 * expr27);
  double expr29 = ((momx_R * momx_R) / rho_R);
  double expr30 = ((momy_R * momy_R) / rho_R);
  double expr31 = ((momz_R * momz_R) / rho_R);
  double expr32 = (0.5 * expr26);
  double expr33 = (expr10 * (energy_R - ((0.5 * (expr29 + expr30 + expr31)) + expr32)));
  double expr34 = sqrt(((gas_gamma * expr33) / rho_R));
  double expr35 = (expr34 * expr34);
  double expr36 = (expr28 + expr35);
  double expr37 = (expr36 * expr36);
  double expr38 = sqrt((expr23 / rho_R));
  double expr39 = sqrt((0.5 * (expr28 + expr35 + sqrt((expr37 - (4.0 * expr38 * expr38 * expr34 * expr34))))));
  double expr40 = fmin((expr3 - expr21), (expr22 - expr39));
  double expr41 = fmax((expr3 + expr21), (expr22 + expr39));
  double expr42 = (expr40 + expr41);
  double expr43 = (momx_R - momx_L);
  double expr44 = (expr41 - expr40);
  double expr45 = (((0.5 * (expr42 * expr1)) - expr43) / expr44);
  double expr46 = (0.5 * expr43);
  double expr47 = (expr33 + expr32);
  double expr48 = (expr15 + expr14);
  double expr49 = (((0.5 * (expr42 * expr43)) - (((expr29 + expr47) - expr23) - ((expr11 + expr48) - expr4))) / expr44);
  double expr50 = (momy_R - momy_L);
  double expr51 = (0.5 * expr50);
  double expr52 = (((0.5 * (expr42 * expr50)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L * momy_L) /
    rho_L) - (Bx_L * By_L)))) / expr44);
  double expr53 = (momz_R - momz_L);
  double expr54 = (0.5 * expr53);
  double expr55 = (((0.5 * (expr42 * expr53)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L * momz_L) /
    rho_L) - (Bx_L * Bz_L)))) / expr44);
  double expr56 = (Bx_R - Bx_L);
  double expr57 = (0.5 * expr56);
  double expr58 = (psi_R - psi_L);
  double expr59 = (((0.5 * (expr42 * expr56)) - expr58) / expr44);
  double expr60 = (By_R - By_L);
  double expr61 = (0.5 * expr60);
  double expr62 = (By_R * expr22);
  double expr63 = (momy_R / rho_R);
  double expr64 = (Bx_R * expr63);
  double expr65 = (By_L * expr3);
  double expr66 = (momy_L / rho_L);
  double expr67 = (Bx_L * expr66);
  double expr68 = (((0.5 * (expr42 * expr60)) - ((expr62 - expr64) - (expr65 - expr67))) / expr44);
  double expr69 = (Bz_R - Bz_L);
  double expr70 = (0.5 * expr69);
  double expr71 = (Bz_R * expr22);
  double expr72 = (momz_R / rho_R);
  double expr73 = (Bx_R * expr72);
  double expr74 = (Bz_L * expr3);
  double expr75 = (momz_L / rho_L);
  double expr76 = (Bx_L * expr75);
  double expr77 = (((0.5 * (expr42 * expr69)) - ((expr71 - expr73) - (expr74 - expr76))) / expr44);
  double expr78 = (energy_R - energy_L);
  double expr79 = (0.5 * expr78);
  double expr80 = (energy_R + expr47);
  double expr81 = ((Bx_R * expr22) + (By_R * expr63) + (Bz_R * expr72));
  double expr82 = (energy_L + expr48);
  double expr83 = ((Bx_L * expr3) + (By_L * expr66) + (Bz_L * expr75));
  double expr84 = (((0.5 * (expr42 * expr78)) - (((expr80 * expr22) - (Bx_R * expr81)) - ((expr82 * expr3) - (Bx_L *
    expr83)))) / expr44);
  double expr85 = (0.5 * expr58);
  double expr86 = (ch * ch);
  double expr87 = (((0.5 * (expr42 * expr58)) - ((expr86 * Bx_R) - (expr86 * Bx_L))) / expr44);
  double expr88 = sqrt((expr5 / rho_L));
  double expr89 = sqrt((0.5 * (expr9 + expr17 + sqrt((expr19 - (4.0 * expr88 * expr88 * expr16 * expr16))))));
  double expr90 = sqrt((expr24 / rho_R));
  double expr91 = sqrt((0.5 * (expr28 + expr35 + sqrt((expr37 - (4.0 * expr90 * expr90 * expr34 * expr34))))));
  double expr92 = fmin((expr66 - expr89), (expr63 - expr91));
  double expr93 = fmax((expr66 + expr89), (expr63 + expr91));
  double expr94 = (expr92 + expr93);
  double expr95 = (expr93 - expr92);
  double expr96 = (((0.5 * (expr94 * expr1)) - expr50) / expr95);
  double expr97 = (((0.5 * (expr94 * expr43)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L * momx_L) /
    rho_L) - (By_L * Bx_L)))) / expr95);
  double expr98 = (((0.5 * (expr94 * expr50)) - (((expr30 + expr47) - expr24) - ((expr12 + expr48) - expr5))) / expr95);
  double expr99 = (((0.5 * (expr94 * expr53)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L * momz_L) /
    rho_L) - (By_L * Bz_L)))) / expr95);
  double expr100 = (((0.5 * (expr94 * expr56)) - ((expr64 - expr62) - (expr67 - expr65))) / expr95);
  double expr101 = (((0.5 * (expr94 * expr60)) - expr58) / expr95);
  double expr102 = (Bz_R * expr63);
  double expr103 = (By_R * expr72);
  double expr104 = (Bz_L * expr66);
  double expr105 = (By_L * expr75);
  double expr106 = (((0.5 * (expr94 * expr69)) - ((expr102 - expr103) - (expr104 - expr105))) / expr95);
  double expr107 = (((0.5 * (expr94 * expr78)) - (((expr80 * expr63) - (By_R * expr81)) - ((expr82 * expr66) - (By_L *
    expr83)))) / expr95);
  double expr108 = (((0.5 * (expr94 * expr58)) - ((expr86 * By_R) - (expr86 * By_L))) / expr95);
  double expr109 = sqrt((expr6 / rho_L));
  double expr110 = sqrt((0.5 * (expr9 + expr17 + sqrt((expr19 - (4.0 * expr109 * expr109 * expr16 * expr16))))));
  double expr111 = sqrt((expr25 / rho_R));
  double expr112 = sqrt((0.5 * (expr28 + expr35 + sqrt((expr37 - (4.0 * expr111 * expr111 * expr34 * expr34))))));
  double expr113 = fmin((expr75 - expr110), (expr72 - expr112));
  double expr114 = fmax((expr75 + expr110), (expr72 + expr112));
  double expr115 = (expr113 + expr114);
  double expr116 = (expr114 - expr113);
  double expr117 = (((0.5 * (expr115 * expr1)) - expr53) / expr116);
  double expr118 = (((0.5 * (expr115 * expr43)) - ((((momz_R * momx_R) / rho_R) - (Bz_R * Bx_R)) - (((momz_L * momx_L) /
    rho_L) - (Bz_L * Bx_L)))) / expr116);
  double expr119 = (((0.5 * (expr115 * expr50)) - ((((momz_R * momy_R) / rho_R) - (Bz_R * By_R)) - (((momz_L * momy_L) /
    rho_L) - (Bz_L * By_L)))) / expr116);
  double expr120 = (((0.5 * (expr115 * expr53)) - (((expr31 + expr47) - expr25) - ((expr13 + expr48) - expr6))) /
    expr116);
  double expr121 = (((0.5 * (expr115 * expr56)) - ((expr73 - expr71) - (expr76 - expr74))) / expr116);
  double expr122 = (((0.5 * (expr115 * expr60)) - ((expr103 - expr102) - (expr105 - expr104))) / expr116);
  double expr123 = (((0.5 * (expr115 * expr69)) - expr58) / expr116);
  double expr124 = (((0.5 * (expr115 * expr78)) - (((expr80 * expr72) - (Bz_R * expr81)) - ((expr82 * expr75) - (Bz_L *
    expr83)))) / expr116);
  double expr125 = (((0.5 * (expr115 * expr58)) - ((expr86 * Bz_R) - (expr86 * Bz_L))) / expr116);

  wave_family->wave1.wave_rho = (expr2 + expr45);
  wave_family->wave1.wave_momx = (expr46 + expr49);
  wave_family->wave1.wave_momy = (expr51 + expr52);
  wave_family->wave1.wave_momz = (expr54 + expr55);
  wave_family->wave1.wave_Bx = (expr57 + expr59);
  wave_family->wave1.wave_By = (expr61 + expr68);
  wave_family->wave1.wave_Bz = (expr70 + expr77);
  wave_family->wave1.wave_energy = (expr79 + expr84);
  wave_family->wave1.wave_psi = (expr85 + expr87);

  wave_family->wave2.wave_rho = (expr2 - expr45);
  wave_family->wave2.wave_momx = (expr46 - expr49);
  wave_family->wave2.wave_momy = (expr51 - expr52);
  wave_family->wave2.wave_momz = (expr54 - expr55);
  wave_family->wave2.wave_Bx = (expr57 - expr59);
  wave_family->wave2.wave_By = (expr61 - expr68);
  wave_family->wave2.wave_Bz = (expr70 - expr77);
  wave_family->wave2.wave_energy = (expr79 - expr84);
  wave_family->wave2.wave_psi = (expr85 - expr87);
}

static inline void
hyperbolic_ideal_mhd_3d_hll_y_wave_family(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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
  double expr6 = (Bz_L * Bz_L);
  double expr7 = (expr4 + expr5 + expr6);
  double expr8 = (sqrt(expr7) / sqrt(rho_L));
  double expr9 = (expr8 * expr8);
  double expr10 = (gas_gamma - 1.0);
  double expr11 = ((momx_L * momx_L) / rho_L);
  double expr12 = ((momy_L * momy_L) / rho_L);
  double expr13 = ((momz_L * momz_L) / rho_L);
  double expr14 = (0.5 * expr7);
  double expr15 = (expr10 * (energy_L - ((0.5 * (expr11 + expr12 + expr13)) + expr14)));
  double expr16 = sqrt(((gas_gamma * expr15) / rho_L));
  double expr17 = (expr16 * expr16);
  double expr18 = (expr9 + expr17);
  double expr19 = (expr18 * expr18);
  double expr20 = sqrt((expr4 / rho_L));
  double expr21 = sqrt((0.5 * (expr9 + expr17 + sqrt((expr19 - (4.0 * expr20 * expr20 * expr16 * expr16))))));
  double expr22 = (momx_R / rho_R);
  double expr23 = (Bx_R * Bx_R);
  double expr24 = (By_R * By_R);
  double expr25 = (Bz_R * Bz_R);
  double expr26 = (expr23 + expr24 + expr25);
  double expr27 = (sqrt(expr26) / sqrt(rho_R));
  double expr28 = (expr27 * expr27);
  double expr29 = ((momx_R * momx_R) / rho_R);
  double expr30 = ((momy_R * momy_R) / rho_R);
  double expr31 = ((momz_R * momz_R) / rho_R);
  double expr32 = (0.5 * expr26);
  double expr33 = (expr10 * (energy_R - ((0.5 * (expr29 + expr30 + expr31)) + expr32)));
  double expr34 = sqrt(((gas_gamma * expr33) / rho_R));
  double expr35 = (expr34 * expr34);
  double expr36 = (expr28 + expr35);
  double expr37 = (expr36 * expr36);
  double expr38 = sqrt((expr23 / rho_R));
  double expr39 = sqrt((0.5 * (expr28 + expr35 + sqrt((expr37 - (4.0 * expr38 * expr38 * expr34 * expr34))))));
  double expr40 = fmin((expr3 - expr21), (expr22 - expr39));
  double expr41 = fmax((expr3 + expr21), (expr22 + expr39));
  double expr42 = (expr40 + expr41);
  double expr43 = (momx_R - momx_L);
  double expr44 = (expr41 - expr40);
  double expr45 = (((0.5 * (expr42 * expr1)) - expr43) / expr44);
  double expr46 = (0.5 * expr43);
  double expr47 = (expr33 + expr32);
  double expr48 = (expr15 + expr14);
  double expr49 = (((0.5 * (expr42 * expr43)) - (((expr29 + expr47) - expr23) - ((expr11 + expr48) - expr4))) / expr44);
  double expr50 = (momy_R - momy_L);
  double expr51 = (0.5 * expr50);
  double expr52 = (((0.5 * (expr42 * expr50)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L * momy_L) /
    rho_L) - (Bx_L * By_L)))) / expr44);
  double expr53 = (momz_R - momz_L);
  double expr54 = (0.5 * expr53);
  double expr55 = (((0.5 * (expr42 * expr53)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L * momz_L) /
    rho_L) - (Bx_L * Bz_L)))) / expr44);
  double expr56 = (Bx_R - Bx_L);
  double expr57 = (0.5 * expr56);
  double expr58 = (psi_R - psi_L);
  double expr59 = (((0.5 * (expr42 * expr56)) - expr58) / expr44);
  double expr60 = (By_R - By_L);
  double expr61 = (0.5 * expr60);
  double expr62 = (By_R * expr22);
  double expr63 = (momy_R / rho_R);
  double expr64 = (Bx_R * expr63);
  double expr65 = (By_L * expr3);
  double expr66 = (momy_L / rho_L);
  double expr67 = (Bx_L * expr66);
  double expr68 = (((0.5 * (expr42 * expr60)) - ((expr62 - expr64) - (expr65 - expr67))) / expr44);
  double expr69 = (Bz_R - Bz_L);
  double expr70 = (0.5 * expr69);
  double expr71 = (Bz_R * expr22);
  double expr72 = (momz_R / rho_R);
  double expr73 = (Bx_R * expr72);
  double expr74 = (Bz_L * expr3);
  double expr75 = (momz_L / rho_L);
  double expr76 = (Bx_L * expr75);
  double expr77 = (((0.5 * (expr42 * expr69)) - ((expr71 - expr73) - (expr74 - expr76))) / expr44);
  double expr78 = (energy_R - energy_L);
  double expr79 = (0.5 * expr78);
  double expr80 = (energy_R + expr47);
  double expr81 = ((Bx_R * expr22) + (By_R * expr63) + (Bz_R * expr72));
  double expr82 = (energy_L + expr48);
  double expr83 = ((Bx_L * expr3) + (By_L * expr66) + (Bz_L * expr75));
  double expr84 = (((0.5 * (expr42 * expr78)) - (((expr80 * expr22) - (Bx_R * expr81)) - ((expr82 * expr3) - (Bx_L *
    expr83)))) / expr44);
  double expr85 = (0.5 * expr58);
  double expr86 = (ch * ch);
  double expr87 = (((0.5 * (expr42 * expr58)) - ((expr86 * Bx_R) - (expr86 * Bx_L))) / expr44);
  double expr88 = sqrt((expr5 / rho_L));
  double expr89 = sqrt((0.5 * (expr9 + expr17 + sqrt((expr19 - (4.0 * expr88 * expr88 * expr16 * expr16))))));
  double expr90 = sqrt((expr24 / rho_R));
  double expr91 = sqrt((0.5 * (expr28 + expr35 + sqrt((expr37 - (4.0 * expr90 * expr90 * expr34 * expr34))))));
  double expr92 = fmin((expr66 - expr89), (expr63 - expr91));
  double expr93 = fmax((expr66 + expr89), (expr63 + expr91));
  double expr94 = (expr92 + expr93);
  double expr95 = (expr93 - expr92);
  double expr96 = (((0.5 * (expr94 * expr1)) - expr50) / expr95);
  double expr97 = (((0.5 * (expr94 * expr43)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L * momx_L) /
    rho_L) - (By_L * Bx_L)))) / expr95);
  double expr98 = (((0.5 * (expr94 * expr50)) - (((expr30 + expr47) - expr24) - ((expr12 + expr48) - expr5))) / expr95);
  double expr99 = (((0.5 * (expr94 * expr53)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L * momz_L) /
    rho_L) - (By_L * Bz_L)))) / expr95);
  double expr100 = (((0.5 * (expr94 * expr56)) - ((expr64 - expr62) - (expr67 - expr65))) / expr95);
  double expr101 = (((0.5 * (expr94 * expr60)) - expr58) / expr95);
  double expr102 = (Bz_R * expr63);
  double expr103 = (By_R * expr72);
  double expr104 = (Bz_L * expr66);
  double expr105 = (By_L * expr75);
  double expr106 = (((0.5 * (expr94 * expr69)) - ((expr102 - expr103) - (expr104 - expr105))) / expr95);
  double expr107 = (((0.5 * (expr94 * expr78)) - (((expr80 * expr63) - (By_R * expr81)) - ((expr82 * expr66) - (By_L *
    expr83)))) / expr95);
  double expr108 = (((0.5 * (expr94 * expr58)) - ((expr86 * By_R) - (expr86 * By_L))) / expr95);
  double expr109 = sqrt((expr6 / rho_L));
  double expr110 = sqrt((0.5 * (expr9 + expr17 + sqrt((expr19 - (4.0 * expr109 * expr109 * expr16 * expr16))))));
  double expr111 = sqrt((expr25 / rho_R));
  double expr112 = sqrt((0.5 * (expr28 + expr35 + sqrt((expr37 - (4.0 * expr111 * expr111 * expr34 * expr34))))));
  double expr113 = fmin((expr75 - expr110), (expr72 - expr112));
  double expr114 = fmax((expr75 + expr110), (expr72 + expr112));
  double expr115 = (expr113 + expr114);
  double expr116 = (expr114 - expr113);
  double expr117 = (((0.5 * (expr115 * expr1)) - expr53) / expr116);
  double expr118 = (((0.5 * (expr115 * expr43)) - ((((momz_R * momx_R) / rho_R) - (Bz_R * Bx_R)) - (((momz_L * momx_L) /
    rho_L) - (Bz_L * Bx_L)))) / expr116);
  double expr119 = (((0.5 * (expr115 * expr50)) - ((((momz_R * momy_R) / rho_R) - (Bz_R * By_R)) - (((momz_L * momy_L) /
    rho_L) - (Bz_L * By_L)))) / expr116);
  double expr120 = (((0.5 * (expr115 * expr53)) - (((expr31 + expr47) - expr25) - ((expr13 + expr48) - expr6))) /
    expr116);
  double expr121 = (((0.5 * (expr115 * expr56)) - ((expr73 - expr71) - (expr76 - expr74))) / expr116);
  double expr122 = (((0.5 * (expr115 * expr60)) - ((expr103 - expr102) - (expr105 - expr104))) / expr116);
  double expr123 = (((0.5 * (expr115 * expr69)) - expr58) / expr116);
  double expr124 = (((0.5 * (expr115 * expr78)) - (((expr80 * expr72) - (Bz_R * expr81)) - ((expr82 * expr75) - (Bz_L *
    expr83)))) / expr116);
  double expr125 = (((0.5 * (expr115 * expr58)) - ((expr86 * Bz_R) - (expr86 * Bz_L))) / expr116);

  wave_family->wave1.wave_rho = (expr2 + expr96);
  wave_family->wave1.wave_momx = (expr46 + expr97);
  wave_family->wave1.wave_momy = (expr51 + expr98);
  wave_family->wave1.wave_momz = (expr54 + expr99);
  wave_family->wave1.wave_Bx = (expr57 + expr100);
  wave_family->wave1.wave_By = (expr61 + expr101);
  wave_family->wave1.wave_Bz = (expr70 + expr106);
  wave_family->wave1.wave_energy = (expr79 + expr107);
  wave_family->wave1.wave_psi = (expr85 + expr108);

  wave_family->wave2.wave_rho = (expr2 - expr96);
  wave_family->wave2.wave_momx = (expr46 - expr97);
  wave_family->wave2.wave_momy = (expr51 - expr98);
  wave_family->wave2.wave_momz = (expr54 - expr99);
  wave_family->wave2.wave_Bx = (expr57 - expr100);
  wave_family->wave2.wave_By = (expr61 - expr101);
  wave_family->wave2.wave_Bz = (expr70 - expr106);
  wave_family->wave2.wave_energy = (expr79 - expr107);
  wave_family->wave2.wave_psi = (expr85 - expr108);
}

static inline void
hyperbolic_ideal_mhd_3d_hll_z_wave_family(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_wave_family *wave_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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
  double expr6 = (Bz_L * Bz_L);
  double expr7 = (expr4 + expr5 + expr6);
  double expr8 = (sqrt(expr7) / sqrt(rho_L));
  double expr9 = (expr8 * expr8);
  double expr10 = (gas_gamma - 1.0);
  double expr11 = ((momx_L * momx_L) / rho_L);
  double expr12 = ((momy_L * momy_L) / rho_L);
  double expr13 = ((momz_L * momz_L) / rho_L);
  double expr14 = (0.5 * expr7);
  double expr15 = (expr10 * (energy_L - ((0.5 * (expr11 + expr12 + expr13)) + expr14)));
  double expr16 = sqrt(((gas_gamma * expr15) / rho_L));
  double expr17 = (expr16 * expr16);
  double expr18 = (expr9 + expr17);
  double expr19 = (expr18 * expr18);
  double expr20 = sqrt((expr4 / rho_L));
  double expr21 = sqrt((0.5 * (expr9 + expr17 + sqrt((expr19 - (4.0 * expr20 * expr20 * expr16 * expr16))))));
  double expr22 = (momx_R / rho_R);
  double expr23 = (Bx_R * Bx_R);
  double expr24 = (By_R * By_R);
  double expr25 = (Bz_R * Bz_R);
  double expr26 = (expr23 + expr24 + expr25);
  double expr27 = (sqrt(expr26) / sqrt(rho_R));
  double expr28 = (expr27 * expr27);
  double expr29 = ((momx_R * momx_R) / rho_R);
  double expr30 = ((momy_R * momy_R) / rho_R);
  double expr31 = ((momz_R * momz_R) / rho_R);
  double expr32 = (0.5 * expr26);
  double expr33 = (expr10 * (energy_R - ((0.5 * (expr29 + expr30 + expr31)) + expr32)));
  double expr34 = sqrt(((gas_gamma * expr33) / rho_R));
  double expr35 = (expr34 * expr34);
  double expr36 = (expr28 + expr35);
  double expr37 = (expr36 * expr36);
  double expr38 = sqrt((expr23 / rho_R));
  double expr39 = sqrt((0.5 * (expr28 + expr35 + sqrt((expr37 - (4.0 * expr38 * expr38 * expr34 * expr34))))));
  double expr40 = fmin((expr3 - expr21), (expr22 - expr39));
  double expr41 = fmax((expr3 + expr21), (expr22 + expr39));
  double expr42 = (expr40 + expr41);
  double expr43 = (momx_R - momx_L);
  double expr44 = (expr41 - expr40);
  double expr45 = (((0.5 * (expr42 * expr1)) - expr43) / expr44);
  double expr46 = (0.5 * expr43);
  double expr47 = (expr33 + expr32);
  double expr48 = (expr15 + expr14);
  double expr49 = (((0.5 * (expr42 * expr43)) - (((expr29 + expr47) - expr23) - ((expr11 + expr48) - expr4))) / expr44);
  double expr50 = (momy_R - momy_L);
  double expr51 = (0.5 * expr50);
  double expr52 = (((0.5 * (expr42 * expr50)) - ((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L * momy_L) /
    rho_L) - (Bx_L * By_L)))) / expr44);
  double expr53 = (momz_R - momz_L);
  double expr54 = (0.5 * expr53);
  double expr55 = (((0.5 * (expr42 * expr53)) - ((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L * momz_L) /
    rho_L) - (Bx_L * Bz_L)))) / expr44);
  double expr56 = (Bx_R - Bx_L);
  double expr57 = (0.5 * expr56);
  double expr58 = (psi_R - psi_L);
  double expr59 = (((0.5 * (expr42 * expr56)) - expr58) / expr44);
  double expr60 = (By_R - By_L);
  double expr61 = (0.5 * expr60);
  double expr62 = (By_R * expr22);
  double expr63 = (momy_R / rho_R);
  double expr64 = (Bx_R * expr63);
  double expr65 = (By_L * expr3);
  double expr66 = (momy_L / rho_L);
  double expr67 = (Bx_L * expr66);
  double expr68 = (((0.5 * (expr42 * expr60)) - ((expr62 - expr64) - (expr65 - expr67))) / expr44);
  double expr69 = (Bz_R - Bz_L);
  double expr70 = (0.5 * expr69);
  double expr71 = (Bz_R * expr22);
  double expr72 = (momz_R / rho_R);
  double expr73 = (Bx_R * expr72);
  double expr74 = (Bz_L * expr3);
  double expr75 = (momz_L / rho_L);
  double expr76 = (Bx_L * expr75);
  double expr77 = (((0.5 * (expr42 * expr69)) - ((expr71 - expr73) - (expr74 - expr76))) / expr44);
  double expr78 = (energy_R - energy_L);
  double expr79 = (0.5 * expr78);
  double expr80 = (energy_R + expr47);
  double expr81 = ((Bx_R * expr22) + (By_R * expr63) + (Bz_R * expr72));
  double expr82 = (energy_L + expr48);
  double expr83 = ((Bx_L * expr3) + (By_L * expr66) + (Bz_L * expr75));
  double expr84 = (((0.5 * (expr42 * expr78)) - (((expr80 * expr22) - (Bx_R * expr81)) - ((expr82 * expr3) - (Bx_L *
    expr83)))) / expr44);
  double expr85 = (0.5 * expr58);
  double expr86 = (ch * ch);
  double expr87 = (((0.5 * (expr42 * expr58)) - ((expr86 * Bx_R) - (expr86 * Bx_L))) / expr44);
  double expr88 = sqrt((expr5 / rho_L));
  double expr89 = sqrt((0.5 * (expr9 + expr17 + sqrt((expr19 - (4.0 * expr88 * expr88 * expr16 * expr16))))));
  double expr90 = sqrt((expr24 / rho_R));
  double expr91 = sqrt((0.5 * (expr28 + expr35 + sqrt((expr37 - (4.0 * expr90 * expr90 * expr34 * expr34))))));
  double expr92 = fmin((expr66 - expr89), (expr63 - expr91));
  double expr93 = fmax((expr66 + expr89), (expr63 + expr91));
  double expr94 = (expr92 + expr93);
  double expr95 = (expr93 - expr92);
  double expr96 = (((0.5 * (expr94 * expr1)) - expr50) / expr95);
  double expr97 = (((0.5 * (expr94 * expr43)) - ((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L * momx_L) /
    rho_L) - (By_L * Bx_L)))) / expr95);
  double expr98 = (((0.5 * (expr94 * expr50)) - (((expr30 + expr47) - expr24) - ((expr12 + expr48) - expr5))) / expr95);
  double expr99 = (((0.5 * (expr94 * expr53)) - ((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L * momz_L) /
    rho_L) - (By_L * Bz_L)))) / expr95);
  double expr100 = (((0.5 * (expr94 * expr56)) - ((expr64 - expr62) - (expr67 - expr65))) / expr95);
  double expr101 = (((0.5 * (expr94 * expr60)) - expr58) / expr95);
  double expr102 = (Bz_R * expr63);
  double expr103 = (By_R * expr72);
  double expr104 = (Bz_L * expr66);
  double expr105 = (By_L * expr75);
  double expr106 = (((0.5 * (expr94 * expr69)) - ((expr102 - expr103) - (expr104 - expr105))) / expr95);
  double expr107 = (((0.5 * (expr94 * expr78)) - (((expr80 * expr63) - (By_R * expr81)) - ((expr82 * expr66) - (By_L *
    expr83)))) / expr95);
  double expr108 = (((0.5 * (expr94 * expr58)) - ((expr86 * By_R) - (expr86 * By_L))) / expr95);
  double expr109 = sqrt((expr6 / rho_L));
  double expr110 = sqrt((0.5 * (expr9 + expr17 + sqrt((expr19 - (4.0 * expr109 * expr109 * expr16 * expr16))))));
  double expr111 = sqrt((expr25 / rho_R));
  double expr112 = sqrt((0.5 * (expr28 + expr35 + sqrt((expr37 - (4.0 * expr111 * expr111 * expr34 * expr34))))));
  double expr113 = fmin((expr75 - expr110), (expr72 - expr112));
  double expr114 = fmax((expr75 + expr110), (expr72 + expr112));
  double expr115 = (expr113 + expr114);
  double expr116 = (expr114 - expr113);
  double expr117 = (((0.5 * (expr115 * expr1)) - expr53) / expr116);
  double expr118 = (((0.5 * (expr115 * expr43)) - ((((momz_R * momx_R) / rho_R) - (Bz_R * Bx_R)) - (((momz_L * momx_L) /
    rho_L) - (Bz_L * Bx_L)))) / expr116);
  double expr119 = (((0.5 * (expr115 * expr50)) - ((((momz_R * momy_R) / rho_R) - (Bz_R * By_R)) - (((momz_L * momy_L) /
    rho_L) - (Bz_L * By_L)))) / expr116);
  double expr120 = (((0.5 * (expr115 * expr53)) - (((expr31 + expr47) - expr25) - ((expr13 + expr48) - expr6))) /
    expr116);
  double expr121 = (((0.5 * (expr115 * expr56)) - ((expr73 - expr71) - (expr76 - expr74))) / expr116);
  double expr122 = (((0.5 * (expr115 * expr60)) - ((expr103 - expr102) - (expr105 - expr104))) / expr116);
  double expr123 = (((0.5 * (expr115 * expr69)) - expr58) / expr116);
  double expr124 = (((0.5 * (expr115 * expr78)) - (((expr80 * expr72) - (Bz_R * expr81)) - ((expr82 * expr75) - (Bz_L *
    expr83)))) / expr116);
  double expr125 = (((0.5 * (expr115 * expr58)) - ((expr86 * Bz_R) - (expr86 * Bz_L))) / expr116);

  wave_family->wave1.wave_rho = (expr2 + expr117);
  wave_family->wave1.wave_momx = (expr46 + expr118);
  wave_family->wave1.wave_momy = (expr51 + expr119);
  wave_family->wave1.wave_momz = (expr54 + expr120);
  wave_family->wave1.wave_Bx = (expr57 + expr121);
  wave_family->wave1.wave_By = (expr61 + expr122);
  wave_family->wave1.wave_Bz = (expr70 + expr123);
  wave_family->wave1.wave_energy = (expr79 + expr124);
  wave_family->wave1.wave_psi = (expr85 + expr125);

  wave_family->wave2.wave_rho = (expr2 - expr117);
  wave_family->wave2.wave_momx = (expr46 - expr118);
  wave_family->wave2.wave_momy = (expr51 - expr119);
  wave_family->wave2.wave_momz = (expr54 - expr120);
  wave_family->wave2.wave_Bx = (expr57 - expr121);
  wave_family->wave2.wave_By = (expr61 - expr122);
  wave_family->wave2.wave_Bz = (expr70 - expr123);
  wave_family->wave2.wave_energy = (expr79 - expr124);
  wave_family->wave2.wave_psi = (expr85 - expr125);
}

static inline hyperbolic_ideal_mhd_3d_hll_waves_3D
create_waves()
{
  hyperbolic_ideal_mhd_3d_hll_waves_3D waves;

  waves.x_wave_family = hyperbolic_ideal_mhd_3d_hll_x_wave_family;
  waves.y_wave_family = hyperbolic_ideal_mhd_3d_hll_y_wave_family;
  waves.z_wave_family = hyperbolic_ideal_mhd_3d_hll_z_wave_family;
  
  return waves;
}

static inline bool
hyperbolic_ideal_mhd_3d_hll_x_waves_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_hll_x_wave_family(C, C, U, U, P, &wave_family);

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
hyperbolic_ideal_mhd_3d_hll_y_waves_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_hll_y_wave_family(C, C, U, U, P, &wave_family);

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
hyperbolic_ideal_mhd_3d_hll_z_waves_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_hll_z_wave_family(C, C, U, U, P, &wave_family);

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
hyperbolic_ideal_mhd_3d_hll_x_waves_valid(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R, const hyperbolic_ideal_mhd_3d_parameters *P)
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

  hyperbolic_ideal_mhd_3d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
hyperbolic_ideal_mhd_3d_hll_y_waves_valid(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R, const hyperbolic_ideal_mhd_3d_parameters *P)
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

  hyperbolic_ideal_mhd_3d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
hyperbolic_ideal_mhd_3d_hll_z_waves_valid(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R, const hyperbolic_ideal_mhd_3d_parameters *P)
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

  hyperbolic_ideal_mhd_3d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_hll_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
} hyperbolic_ideal_mhd_3d_hll_speed_family;

typedef struct {
  void (*x_speed_family)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_speed_family *speed_family);
  void (*y_speed_family)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_speed_family *speed_family);
  void (*z_speed_family)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_speed_family *speed_family);
} hyperbolic_ideal_mhd_3d_hll_speeds_3D;

static inline void
hyperbolic_ideal_mhd_3d_hll_x_speed_family(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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
  double expr4 = (Bz_L * Bz_L);
  double expr5 = (expr2 + expr3 + expr4);
  double expr6 = (sqrt(expr5) / sqrt(rho_L));
  double expr7 = (expr6 * expr6);
  double expr8 = (gas_gamma - 1.0);
  double expr9 = sqrt(((gas_gamma * (expr8 * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * expr5))))) / rho_L));
  double expr10 = (expr9 * expr9);
  double expr11 = (expr7 + expr10);
  double expr12 = (expr11 * expr11);
  double expr13 = sqrt((expr2 / rho_L));
  double expr14 = sqrt((0.5 * (expr7 + expr10 + sqrt((expr12 - (4.0 * expr13 * expr13 * expr9 * expr9))))));
  double expr15 = (momx_R / rho_R);
  double expr16 = (Bx_R * Bx_R);
  double expr17 = (By_R * By_R);
  double expr18 = (Bz_R * Bz_R);
  double expr19 = (expr16 + expr17 + expr18);
  double expr20 = (sqrt(expr19) / sqrt(rho_R));
  double expr21 = (expr20 * expr20);
  double expr22 = sqrt(((gas_gamma * (expr8 * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * expr19))))) / rho_R));
  double expr23 = (expr22 * expr22);
  double expr24 = (expr21 + expr23);
  double expr25 = (expr24 * expr24);
  double expr26 = sqrt((expr16 / rho_R));
  double expr27 = sqrt((0.5 * (expr21 + expr23 + sqrt((expr25 - (4.0 * expr26 * expr26 * expr22 * expr22))))));
  double expr28 = (momy_L / rho_L);
  double expr29 = sqrt((expr3 / rho_L));
  double expr30 = sqrt((0.5 * (expr7 + expr10 + sqrt((expr12 - (4.0 * expr29 * expr29 * expr9 * expr9))))));
  double expr31 = (momy_R / rho_R);
  double expr32 = sqrt((expr17 / rho_R));
  double expr33 = sqrt((0.5 * (expr21 + expr23 + sqrt((expr25 - (4.0 * expr32 * expr32 * expr22 * expr22))))));
  double expr34 = (momz_L / rho_L);
  double expr35 = sqrt((expr4 / rho_L));
  double expr36 = sqrt((0.5 * (expr7 + expr10 + sqrt((expr12 - (4.0 * expr35 * expr35 * expr9 * expr9))))));
  double expr37 = (momz_R / rho_R);
  double expr38 = sqrt((expr18 / rho_R));
  double expr39 = sqrt((0.5 * (expr21 + expr23 + sqrt((expr25 - (4.0 * expr38 * expr38 * expr22 * expr22))))));

  speed_family->speed1 = fmin((expr1 - expr14), (expr15 - expr27));
  speed_family->speed2 = fmax((expr1 + expr14), (expr15 + expr27));
}

static inline void
hyperbolic_ideal_mhd_3d_hll_y_speed_family(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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
  double expr4 = (Bz_L * Bz_L);
  double expr5 = (expr2 + expr3 + expr4);
  double expr6 = (sqrt(expr5) / sqrt(rho_L));
  double expr7 = (expr6 * expr6);
  double expr8 = (gas_gamma - 1.0);
  double expr9 = sqrt(((gas_gamma * (expr8 * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * expr5))))) / rho_L));
  double expr10 = (expr9 * expr9);
  double expr11 = (expr7 + expr10);
  double expr12 = (expr11 * expr11);
  double expr13 = sqrt((expr2 / rho_L));
  double expr14 = sqrt((0.5 * (expr7 + expr10 + sqrt((expr12 - (4.0 * expr13 * expr13 * expr9 * expr9))))));
  double expr15 = (momx_R / rho_R);
  double expr16 = (Bx_R * Bx_R);
  double expr17 = (By_R * By_R);
  double expr18 = (Bz_R * Bz_R);
  double expr19 = (expr16 + expr17 + expr18);
  double expr20 = (sqrt(expr19) / sqrt(rho_R));
  double expr21 = (expr20 * expr20);
  double expr22 = sqrt(((gas_gamma * (expr8 * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * expr19))))) / rho_R));
  double expr23 = (expr22 * expr22);
  double expr24 = (expr21 + expr23);
  double expr25 = (expr24 * expr24);
  double expr26 = sqrt((expr16 / rho_R));
  double expr27 = sqrt((0.5 * (expr21 + expr23 + sqrt((expr25 - (4.0 * expr26 * expr26 * expr22 * expr22))))));
  double expr28 = (momy_L / rho_L);
  double expr29 = sqrt((expr3 / rho_L));
  double expr30 = sqrt((0.5 * (expr7 + expr10 + sqrt((expr12 - (4.0 * expr29 * expr29 * expr9 * expr9))))));
  double expr31 = (momy_R / rho_R);
  double expr32 = sqrt((expr17 / rho_R));
  double expr33 = sqrt((0.5 * (expr21 + expr23 + sqrt((expr25 - (4.0 * expr32 * expr32 * expr22 * expr22))))));
  double expr34 = (momz_L / rho_L);
  double expr35 = sqrt((expr4 / rho_L));
  double expr36 = sqrt((0.5 * (expr7 + expr10 + sqrt((expr12 - (4.0 * expr35 * expr35 * expr9 * expr9))))));
  double expr37 = (momz_R / rho_R);
  double expr38 = sqrt((expr18 / rho_R));
  double expr39 = sqrt((0.5 * (expr21 + expr23 + sqrt((expr25 - (4.0 * expr38 * expr38 * expr22 * expr22))))));

  speed_family->speed1 = fmin((expr28 - expr30), (expr31 - expr33));
  speed_family->speed2 = fmax((expr28 + expr30), (expr31 + expr33));
}

static inline void
hyperbolic_ideal_mhd_3d_hll_z_speed_family(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_speed_family *speed_family)
{
  double x_L = C_L->x;
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z_R = C_R->z;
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
  double expr4 = (Bz_L * Bz_L);
  double expr5 = (expr2 + expr3 + expr4);
  double expr6 = (sqrt(expr5) / sqrt(rho_L));
  double expr7 = (expr6 * expr6);
  double expr8 = (gas_gamma - 1.0);
  double expr9 = sqrt(((gas_gamma * (expr8 * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * expr5))))) / rho_L));
  double expr10 = (expr9 * expr9);
  double expr11 = (expr7 + expr10);
  double expr12 = (expr11 * expr11);
  double expr13 = sqrt((expr2 / rho_L));
  double expr14 = sqrt((0.5 * (expr7 + expr10 + sqrt((expr12 - (4.0 * expr13 * expr13 * expr9 * expr9))))));
  double expr15 = (momx_R / rho_R);
  double expr16 = (Bx_R * Bx_R);
  double expr17 = (By_R * By_R);
  double expr18 = (Bz_R * Bz_R);
  double expr19 = (expr16 + expr17 + expr18);
  double expr20 = (sqrt(expr19) / sqrt(rho_R));
  double expr21 = (expr20 * expr20);
  double expr22 = sqrt(((gas_gamma * (expr8 * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * expr19))))) / rho_R));
  double expr23 = (expr22 * expr22);
  double expr24 = (expr21 + expr23);
  double expr25 = (expr24 * expr24);
  double expr26 = sqrt((expr16 / rho_R));
  double expr27 = sqrt((0.5 * (expr21 + expr23 + sqrt((expr25 - (4.0 * expr26 * expr26 * expr22 * expr22))))));
  double expr28 = (momy_L / rho_L);
  double expr29 = sqrt((expr3 / rho_L));
  double expr30 = sqrt((0.5 * (expr7 + expr10 + sqrt((expr12 - (4.0 * expr29 * expr29 * expr9 * expr9))))));
  double expr31 = (momy_R / rho_R);
  double expr32 = sqrt((expr17 / rho_R));
  double expr33 = sqrt((0.5 * (expr21 + expr23 + sqrt((expr25 - (4.0 * expr32 * expr32 * expr22 * expr22))))));
  double expr34 = (momz_L / rho_L);
  double expr35 = sqrt((expr4 / rho_L));
  double expr36 = sqrt((0.5 * (expr7 + expr10 + sqrt((expr12 - (4.0 * expr35 * expr35 * expr9 * expr9))))));
  double expr37 = (momz_R / rho_R);
  double expr38 = sqrt((expr18 / rho_R));
  double expr39 = sqrt((0.5 * (expr21 + expr23 + sqrt((expr25 - (4.0 * expr38 * expr38 * expr22 * expr22))))));

  speed_family->speed1 = fmin((expr34 - expr36), (expr37 - expr39));
  speed_family->speed2 = fmax((expr34 + expr36), (expr37 + expr39));
}

static inline hyperbolic_ideal_mhd_3d_hll_speeds_3D
create_speeds()
{
  hyperbolic_ideal_mhd_3d_hll_speeds_3D speeds;

  speeds.x_speed_family = hyperbolic_ideal_mhd_3d_hll_x_speed_family;
  speeds.y_speed_family = hyperbolic_ideal_mhd_3d_hll_y_speed_family;
  speeds.z_speed_family = hyperbolic_ideal_mhd_3d_hll_z_speed_family;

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
} hyperbolic_ideal_mhd_3d_hll_fluctuation;

typedef struct {
  void (*x_fluctuation)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_fluctuation *fluctuation);
  void (*y_fluctuation)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_fluctuation *fluctuation);
  void (*z_fluctuation)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_fluctuation *fluctuation);
} hyperbolic_ideal_mhd_3d_hll_fluctuations_3D;

static inline void
hyperbolic_ideal_mhd_3d_hll_x_left_fluctuation(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_fluctuation *left_fluctuation)
{
  hyperbolic_ideal_mhd_3d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_3d_hll_speed_family speed_family;
  hyperbolic_ideal_mhd_3d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_3d_hll_y_left_fluctuation(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_fluctuation *left_fluctuation)
{
  hyperbolic_ideal_mhd_3d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_3d_hll_speed_family speed_family;
  hyperbolic_ideal_mhd_3d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_3d_hll_z_left_fluctuation(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_fluctuation *left_fluctuation)
{
  hyperbolic_ideal_mhd_3d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_hll_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_3d_hll_speed_family speed_family;
  hyperbolic_ideal_mhd_3d_hll_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_3d_hll_x_right_fluctuation(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_fluctuation *right_fluctuation)
{
  hyperbolic_ideal_mhd_3d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_hll_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_3d_hll_speed_family speed_family;
  hyperbolic_ideal_mhd_3d_hll_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_3d_hll_y_right_fluctuation(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_fluctuation *right_fluctuation)
{
  hyperbolic_ideal_mhd_3d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_hll_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_3d_hll_speed_family speed_family;
  hyperbolic_ideal_mhd_3d_hll_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_3d_hll_z_right_fluctuation(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_hll_fluctuation *right_fluctuation)
{
  hyperbolic_ideal_mhd_3d_hll_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_hll_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_3d_hll_speed_family speed_family;
  hyperbolic_ideal_mhd_3d_hll_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

static inline hyperbolic_ideal_mhd_3d_hll_fluctuations_3D
create_left_fluctuations()
{
  hyperbolic_ideal_mhd_3d_hll_fluctuations_3D left_fluctuations;

  left_fluctuations.x_fluctuation = hyperbolic_ideal_mhd_3d_hll_x_left_fluctuation;
  left_fluctuations.y_fluctuation = hyperbolic_ideal_mhd_3d_hll_y_left_fluctuation;
  left_fluctuations.z_fluctuation = hyperbolic_ideal_mhd_3d_hll_z_left_fluctuation;

  return left_fluctuations;
}

static inline hyperbolic_ideal_mhd_3d_hll_fluctuations_3D
create_right_fluctuations()
{
  hyperbolic_ideal_mhd_3d_hll_fluctuations_3D right_fluctuations;

  right_fluctuations.x_fluctuation = hyperbolic_ideal_mhd_3d_hll_x_right_fluctuation;
  right_fluctuations.y_fluctuation = hyperbolic_ideal_mhd_3d_hll_y_right_fluctuation;
  right_fluctuations.z_fluctuation = hyperbolic_ideal_mhd_3d_hll_z_right_fluctuation;

  return right_fluctuations;
}

static inline bool
hyperbolic_ideal_mhd_3d_hll_x_left_fluctuations_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_hll_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_3d_hll_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
hyperbolic_ideal_mhd_3d_hll_y_left_fluctuations_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_hll_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_3d_hll_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
hyperbolic_ideal_mhd_3d_hll_z_left_fluctuations_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_hll_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_3d_hll_z_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
hyperbolic_ideal_mhd_3d_hll_x_right_fluctuations_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_hll_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_3d_hll_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_3d_hll_y_right_fluctuations_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_hll_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_3d_hll_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_3d_hll_z_right_fluctuations_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_hll_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_3d_hll_z_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_3d_hll_x_fluctuations_valid(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R, const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_flux left_flux;
  hyperbolic_ideal_mhd_3d_x_flux(C_L, P, U_L, &left_flux);

  hyperbolic_ideal_mhd_3d_flux right_flux;
  hyperbolic_ideal_mhd_3d_x_flux(C_R, P, U_R, &right_flux);

  double rho_flux_jump = right_flux.flux_rho - left_flux.flux_rho;
  double momx_flux_jump = right_flux.flux_momx - left_flux.flux_momx;
  double momy_flux_jump = right_flux.flux_momy - left_flux.flux_momy;
  double momz_flux_jump = right_flux.flux_momz - left_flux.flux_momz;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double energy_flux_jump = right_flux.flux_energy - left_flux.flux_energy;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;

  hyperbolic_ideal_mhd_3d_hll_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_3d_hll_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_ideal_mhd_3d_hll_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_3d_hll_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_3d_hll_y_fluctuations_valid(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R, const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_flux left_flux;
  hyperbolic_ideal_mhd_3d_y_flux(C_L, P, U_L, &left_flux);

  hyperbolic_ideal_mhd_3d_flux right_flux;
  hyperbolic_ideal_mhd_3d_y_flux(C_R, P, U_R, &right_flux);

  double rho_flux_jump = right_flux.flux_rho - left_flux.flux_rho;
  double momx_flux_jump = right_flux.flux_momx - left_flux.flux_momx;
  double momy_flux_jump = right_flux.flux_momy - left_flux.flux_momy;
  double momz_flux_jump = right_flux.flux_momz - left_flux.flux_momz;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double energy_flux_jump = right_flux.flux_energy - left_flux.flux_energy;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;

  hyperbolic_ideal_mhd_3d_hll_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_3d_hll_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_ideal_mhd_3d_hll_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_3d_hll_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_3d_hll_z_fluctuations_valid(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R, const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_flux left_flux;
  hyperbolic_ideal_mhd_3d_z_flux(C_L, P, U_L, &left_flux);

  hyperbolic_ideal_mhd_3d_flux right_flux;
  hyperbolic_ideal_mhd_3d_z_flux(C_R, P, U_R, &right_flux);

  double rho_flux_jump = right_flux.flux_rho - left_flux.flux_rho;
  double momx_flux_jump = right_flux.flux_momx - left_flux.flux_momx;
  double momy_flux_jump = right_flux.flux_momy - left_flux.flux_momy;
  double momz_flux_jump = right_flux.flux_momz - left_flux.flux_momz;
  double Bx_flux_jump = right_flux.flux_Bx - left_flux.flux_Bx;
  double By_flux_jump = right_flux.flux_By - left_flux.flux_By;
  double Bz_flux_jump = right_flux.flux_Bz - left_flux.flux_Bz;
  double energy_flux_jump = right_flux.flux_energy - left_flux.flux_energy;
  double psi_flux_jump = right_flux.flux_psi - left_flux.flux_psi;

  hyperbolic_ideal_mhd_3d_hll_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_3d_hll_z_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_ideal_mhd_3d_hll_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_3d_hll_z_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
  double reconstruction_rho;
  double reconstruction_momx;
  double reconstruction_momy;
  double reconstruction_momz;
  double reconstruction_Bx;
  double reconstruction_By;
  double reconstruction_Bz;
  double reconstruction_energy;
  double reconstruction_psi;
} hyperbolic_ideal_mhd_3d_minmod_reconstruction;

typedef struct {
  void (*x_reconstruction)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_minmod_reconstruction *reconstruction);
  void (*y_reconstruction)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_minmod_reconstruction *reconstruction);
  void (*z_reconstruction)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_minmod_reconstruction *reconstruction);
} hyperbolic_ideal_mhd_3d_minmod_reconstruction_3D;

static inline void
hyperbolic_ideal_mhd_3d_minmod_x_left_reconstruction(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C,
  const hyperbolic_ideal_mhd_3d_coordinates *C_R, const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double rho_L = U_L->rho;
  double rho = U->rho;
  double rho_R = U_R->rho;
  double momx_L = U_L->momx;
  double momx = U->momx;
  double momx_R = U_R->momx;
  double momy_L = U_L->momy;
  double momy = U->momy;
  double momy_R = U_R->momy;
  double momz_L = U_L->momz;
  double momz = U->momz;
  double momz_R = U_R->momz;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double energy_L = U_L->energy;
  double energy = U->energy;
  double energy_R = U_R->energy;
  double psi_L = U_L->psi;
  double psi = U->psi;
  double psi_R = U_R->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

  left_reconstruction->reconstruction_rho = (rho - (0.5 * (fmax(0.0, fmin((rho - rho_L), (rho_R - rho))) + fmin(0.0,
    fmax((rho - rho_L), (rho_R - rho))))));
  left_reconstruction->reconstruction_momx = (momx - (0.5 * (fmax(0.0, fmin((momx - momx_L), (momx_R - momx))) +
    fmin(0.0, fmax((momx - momx_L), (momx_R - momx))))));
  left_reconstruction->reconstruction_momy = (momy - (0.5 * (fmax(0.0, fmin((momy - momy_L), (momy_R - momy))) +
    fmin(0.0, fmax((momy - momy_L), (momy_R - momy))))));
  left_reconstruction->reconstruction_momz = (momz - (0.5 * (fmax(0.0, fmin((momz - momz_L), (momz_R - momz))) +
    fmin(0.0, fmax((momz - momz_L), (momz_R - momz))))));
  left_reconstruction->reconstruction_Bx = (Bx - (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  left_reconstruction->reconstruction_By = (By - (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  left_reconstruction->reconstruction_Bz = (Bz - (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  left_reconstruction->reconstruction_energy = (energy - (0.5 * (fmax(0.0, fmin((energy - energy_L), (energy_R -
    energy))) + fmin(0.0, fmax((energy - energy_L), (energy_R - energy))))));
  left_reconstruction->reconstruction_psi = (psi - (0.5 * (fmax(0.0, fmin((psi - psi_L), (psi_R - psi))) + fmin(0.0,
    fmax((psi - psi_L), (psi_R - psi))))));
}

static inline void
hyperbolic_ideal_mhd_3d_minmod_y_left_reconstruction(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C,
  const hyperbolic_ideal_mhd_3d_coordinates *C_R, const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double rho_L = U_L->rho;
  double rho = U->rho;
  double rho_R = U_R->rho;
  double momx_L = U_L->momx;
  double momx = U->momx;
  double momx_R = U_R->momx;
  double momy_L = U_L->momy;
  double momy = U->momy;
  double momy_R = U_R->momy;
  double momz_L = U_L->momz;
  double momz = U->momz;
  double momz_R = U_R->momz;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double energy_L = U_L->energy;
  double energy = U->energy;
  double energy_R = U_R->energy;
  double psi_L = U_L->psi;
  double psi = U->psi;
  double psi_R = U_R->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

  left_reconstruction->reconstruction_rho = (rho - (0.5 * (fmax(0.0, fmin((rho - rho_L), (rho_R - rho))) + fmin(0.0,
    fmax((rho - rho_L), (rho_R - rho))))));
  left_reconstruction->reconstruction_momx = (momx - (0.5 * (fmax(0.0, fmin((momx - momx_L), (momx_R - momx))) +
    fmin(0.0, fmax((momx - momx_L), (momx_R - momx))))));
  left_reconstruction->reconstruction_momy = (momy - (0.5 * (fmax(0.0, fmin((momy - momy_L), (momy_R - momy))) +
    fmin(0.0, fmax((momy - momy_L), (momy_R - momy))))));
  left_reconstruction->reconstruction_momz = (momz - (0.5 * (fmax(0.0, fmin((momz - momz_L), (momz_R - momz))) +
    fmin(0.0, fmax((momz - momz_L), (momz_R - momz))))));
  left_reconstruction->reconstruction_Bx = (Bx - (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  left_reconstruction->reconstruction_By = (By - (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  left_reconstruction->reconstruction_Bz = (Bz - (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  left_reconstruction->reconstruction_energy = (energy - (0.5 * (fmax(0.0, fmin((energy - energy_L), (energy_R -
    energy))) + fmin(0.0, fmax((energy - energy_L), (energy_R - energy))))));
  left_reconstruction->reconstruction_psi = (psi - (0.5 * (fmax(0.0, fmin((psi - psi_L), (psi_R - psi))) + fmin(0.0,
    fmax((psi - psi_L), (psi_R - psi))))));
}

static inline void
hyperbolic_ideal_mhd_3d_minmod_z_left_reconstruction(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C,
  const hyperbolic_ideal_mhd_3d_coordinates *C_R, const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_minmod_reconstruction *left_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double rho_L = U_L->rho;
  double rho = U->rho;
  double rho_R = U_R->rho;
  double momx_L = U_L->momx;
  double momx = U->momx;
  double momx_R = U_R->momx;
  double momy_L = U_L->momy;
  double momy = U->momy;
  double momy_R = U_R->momy;
  double momz_L = U_L->momz;
  double momz = U->momz;
  double momz_R = U_R->momz;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double energy_L = U_L->energy;
  double energy = U->energy;
  double energy_R = U_R->energy;
  double psi_L = U_L->psi;
  double psi = U->psi;
  double psi_R = U_R->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

  left_reconstruction->reconstruction_rho = (rho - (0.5 * (fmax(0.0, fmin((rho - rho_L), (rho_R - rho))) + fmin(0.0,
    fmax((rho - rho_L), (rho_R - rho))))));
  left_reconstruction->reconstruction_momx = (momx - (0.5 * (fmax(0.0, fmin((momx - momx_L), (momx_R - momx))) +
    fmin(0.0, fmax((momx - momx_L), (momx_R - momx))))));
  left_reconstruction->reconstruction_momy = (momy - (0.5 * (fmax(0.0, fmin((momy - momy_L), (momy_R - momy))) +
    fmin(0.0, fmax((momy - momy_L), (momy_R - momy))))));
  left_reconstruction->reconstruction_momz = (momz - (0.5 * (fmax(0.0, fmin((momz - momz_L), (momz_R - momz))) +
    fmin(0.0, fmax((momz - momz_L), (momz_R - momz))))));
  left_reconstruction->reconstruction_Bx = (Bx - (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  left_reconstruction->reconstruction_By = (By - (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  left_reconstruction->reconstruction_Bz = (Bz - (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  left_reconstruction->reconstruction_energy = (energy - (0.5 * (fmax(0.0, fmin((energy - energy_L), (energy_R -
    energy))) + fmin(0.0, fmax((energy - energy_L), (energy_R - energy))))));
  left_reconstruction->reconstruction_psi = (psi - (0.5 * (fmax(0.0, fmin((psi - psi_L), (psi_R - psi))) + fmin(0.0,
    fmax((psi - psi_L), (psi_R - psi))))));
}

static inline void
hyperbolic_ideal_mhd_3d_minmod_x_right_reconstruction(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C,
  const hyperbolic_ideal_mhd_3d_coordinates *C_R, const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double rho_L = U_L->rho;
  double rho = U->rho;
  double rho_R = U_R->rho;
  double momx_L = U_L->momx;
  double momx = U->momx;
  double momx_R = U_R->momx;
  double momy_L = U_L->momy;
  double momy = U->momy;
  double momy_R = U_R->momy;
  double momz_L = U_L->momz;
  double momz = U->momz;
  double momz_R = U_R->momz;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double energy_L = U_L->energy;
  double energy = U->energy;
  double energy_R = U_R->energy;
  double psi_L = U_L->psi;
  double psi = U->psi;
  double psi_R = U_R->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

  right_reconstruction->reconstruction_rho = (rho + (0.5 * (fmax(0.0, fmin((rho - rho_L), (rho_R - rho))) + fmin(0.0,
    fmax((rho - rho_L), (rho_R - rho))))));
  right_reconstruction->reconstruction_momx = (momx + (0.5 * (fmax(0.0, fmin((momx - momx_L), (momx_R - momx))) +
    fmin(0.0, fmax((momx - momx_L), (momx_R - momx))))));
  right_reconstruction->reconstruction_momy = (momy + (0.5 * (fmax(0.0, fmin((momy - momy_L), (momy_R - momy))) +
    fmin(0.0, fmax((momy - momy_L), (momy_R - momy))))));
  right_reconstruction->reconstruction_momz = (momz + (0.5 * (fmax(0.0, fmin((momz - momz_L), (momz_R - momz))) +
    fmin(0.0, fmax((momz - momz_L), (momz_R - momz))))));
  right_reconstruction->reconstruction_Bx = (Bx + (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  right_reconstruction->reconstruction_By = (By + (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  right_reconstruction->reconstruction_Bz = (Bz + (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  right_reconstruction->reconstruction_energy = (energy + (0.5 * (fmax(0.0, fmin((energy - energy_L), (energy_R -
    energy))) + fmin(0.0, fmax((energy - energy_L), (energy_R - energy))))));
  right_reconstruction->reconstruction_psi = (psi + (0.5 * (fmax(0.0, fmin((psi - psi_L), (psi_R - psi))) + fmin(0.0,
    fmax((psi - psi_L), (psi_R - psi))))));
}

static inline void
hyperbolic_ideal_mhd_3d_minmod_y_right_reconstruction(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C,
  const hyperbolic_ideal_mhd_3d_coordinates *C_R, const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double rho_L = U_L->rho;
  double rho = U->rho;
  double rho_R = U_R->rho;
  double momx_L = U_L->momx;
  double momx = U->momx;
  double momx_R = U_R->momx;
  double momy_L = U_L->momy;
  double momy = U->momy;
  double momy_R = U_R->momy;
  double momz_L = U_L->momz;
  double momz = U->momz;
  double momz_R = U_R->momz;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double energy_L = U_L->energy;
  double energy = U->energy;
  double energy_R = U_R->energy;
  double psi_L = U_L->psi;
  double psi = U->psi;
  double psi_R = U_R->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

  right_reconstruction->reconstruction_rho = (rho + (0.5 * (fmax(0.0, fmin((rho - rho_L), (rho_R - rho))) + fmin(0.0,
    fmax((rho - rho_L), (rho_R - rho))))));
  right_reconstruction->reconstruction_momx = (momx + (0.5 * (fmax(0.0, fmin((momx - momx_L), (momx_R - momx))) +
    fmin(0.0, fmax((momx - momx_L), (momx_R - momx))))));
  right_reconstruction->reconstruction_momy = (momy + (0.5 * (fmax(0.0, fmin((momy - momy_L), (momy_R - momy))) +
    fmin(0.0, fmax((momy - momy_L), (momy_R - momy))))));
  right_reconstruction->reconstruction_momz = (momz + (0.5 * (fmax(0.0, fmin((momz - momz_L), (momz_R - momz))) +
    fmin(0.0, fmax((momz - momz_L), (momz_R - momz))))));
  right_reconstruction->reconstruction_Bx = (Bx + (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  right_reconstruction->reconstruction_By = (By + (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  right_reconstruction->reconstruction_Bz = (Bz + (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  right_reconstruction->reconstruction_energy = (energy + (0.5 * (fmax(0.0, fmin((energy - energy_L), (energy_R -
    energy))) + fmin(0.0, fmax((energy - energy_L), (energy_R - energy))))));
  right_reconstruction->reconstruction_psi = (psi + (0.5 * (fmax(0.0, fmin((psi - psi_L), (psi_R - psi))) + fmin(0.0,
    fmax((psi - psi_L), (psi_R - psi))))));
}

static inline void
hyperbolic_ideal_mhd_3d_minmod_z_right_reconstruction(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C,
  const hyperbolic_ideal_mhd_3d_coordinates *C_R, const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_minmod_reconstruction *right_reconstruction)
{
  double x_L = C_L->x;
  double x = C->x; 
  double x_R = C_R->x;
  double y_L = C_L->y;
  double y = C->y; 
  double y_R = C_R->y;
  double z_L = C_L->z;
  double z = C->z; 
  double z_R = C_R->z;
  double rho_L = U_L->rho;
  double rho = U->rho;
  double rho_R = U_R->rho;
  double momx_L = U_L->momx;
  double momx = U->momx;
  double momx_R = U_R->momx;
  double momy_L = U_L->momy;
  double momy = U->momy;
  double momy_R = U_R->momy;
  double momz_L = U_L->momz;
  double momz = U->momz;
  double momz_R = U_R->momz;
  double Bx_L = U_L->Bx;
  double Bx = U->Bx;
  double Bx_R = U_R->Bx;
  double By_L = U_L->By;
  double By = U->By;
  double By_R = U_R->By;
  double Bz_L = U_L->Bz;
  double Bz = U->Bz;
  double Bz_R = U_R->Bz;
  double energy_L = U_L->energy;
  double energy = U->energy;
  double energy_R = U_R->energy;
  double psi_L = U_L->psi;
  double psi = U->psi;
  double psi_R = U_R->psi;
  double gas_gamma = P->gas_gamma;
  double ch = P->ch;
  double cp = P->cp;

  right_reconstruction->reconstruction_rho = (rho + (0.5 * (fmax(0.0, fmin((rho - rho_L), (rho_R - rho))) + fmin(0.0,
    fmax((rho - rho_L), (rho_R - rho))))));
  right_reconstruction->reconstruction_momx = (momx + (0.5 * (fmax(0.0, fmin((momx - momx_L), (momx_R - momx))) +
    fmin(0.0, fmax((momx - momx_L), (momx_R - momx))))));
  right_reconstruction->reconstruction_momy = (momy + (0.5 * (fmax(0.0, fmin((momy - momy_L), (momy_R - momy))) +
    fmin(0.0, fmax((momy - momy_L), (momy_R - momy))))));
  right_reconstruction->reconstruction_momz = (momz + (0.5 * (fmax(0.0, fmin((momz - momz_L), (momz_R - momz))) +
    fmin(0.0, fmax((momz - momz_L), (momz_R - momz))))));
  right_reconstruction->reconstruction_Bx = (Bx + (0.5 * (fmax(0.0, fmin((Bx - Bx_L), (Bx_R - Bx))) + fmin(0.0, fmax((Bx
    - Bx_L), (Bx_R - Bx))))));
  right_reconstruction->reconstruction_By = (By + (0.5 * (fmax(0.0, fmin((By - By_L), (By_R - By))) + fmin(0.0, fmax((By
    - By_L), (By_R - By))))));
  right_reconstruction->reconstruction_Bz = (Bz + (0.5 * (fmax(0.0, fmin((Bz - Bz_L), (Bz_R - Bz))) + fmin(0.0, fmax((Bz
    - Bz_L), (Bz_R - Bz))))));
  right_reconstruction->reconstruction_energy = (energy + (0.5 * (fmax(0.0, fmin((energy - energy_L), (energy_R -
    energy))) + fmin(0.0, fmax((energy - energy_L), (energy_R - energy))))));
  right_reconstruction->reconstruction_psi = (psi + (0.5 * (fmax(0.0, fmin((psi - psi_L), (psi_R - psi))) + fmin(0.0,
    fmax((psi - psi_L), (psi_R - psi))))));
}

static inline hyperbolic_ideal_mhd_3d_minmod_reconstruction_3D
create_left_reconstruction()
{
  hyperbolic_ideal_mhd_3d_minmod_reconstruction_3D left_reconstruction;

  left_reconstruction.x_reconstruction = hyperbolic_ideal_mhd_3d_minmod_x_left_reconstruction;
  left_reconstruction.y_reconstruction = hyperbolic_ideal_mhd_3d_minmod_y_left_reconstruction;
  left_reconstruction.z_reconstruction = hyperbolic_ideal_mhd_3d_minmod_z_left_reconstruction;

  return left_reconstruction;
}

static inline hyperbolic_ideal_mhd_3d_minmod_reconstruction_3D
create_right_reconstruction()
{
  hyperbolic_ideal_mhd_3d_minmod_reconstruction_3D right_reconstruction;

  right_reconstruction.x_reconstruction = hyperbolic_ideal_mhd_3d_minmod_x_right_reconstruction;
  right_reconstruction.y_reconstruction = hyperbolic_ideal_mhd_3d_minmod_y_right_reconstruction;
  right_reconstruction.z_reconstruction = hyperbolic_ideal_mhd_3d_minmod_z_right_reconstruction;

  return right_reconstruction;
}

static inline bool
hyperbolic_ideal_mhd_3d_minmod_x_left_reconstruction_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_minmod_reconstruction left_reconstruction;
  hyperbolic_ideal_mhd_3d_minmod_x_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double rho_left_reconstruction = left_reconstruction.reconstruction_rho;
  double rho = U->rho;
  double momx_left_reconstruction = left_reconstruction.reconstruction_momx;
  double momx = U->momx;
  double momy_left_reconstruction = left_reconstruction.reconstruction_momy;
  double momy = U->momy;
  double momz_left_reconstruction = left_reconstruction.reconstruction_momz;
  double momz = U->momz;
  double Bx_left_reconstruction = left_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_left_reconstruction = left_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_left_reconstruction = left_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double energy_left_reconstruction = left_reconstruction.reconstruction_energy;
  double energy = U->energy;
  double psi_left_reconstruction = left_reconstruction.reconstruction_psi;
  double psi = U->psi;

  return ((fabs(rho_left_reconstruction - rho) < 1.0e-8) && (fabs(momx_left_reconstruction - momx) < 1.0e-8) &&
    (fabs(momy_left_reconstruction - momy) < 1.0e-8) && (fabs(momz_left_reconstruction - momz) < 1.0e-8) &&
    (fabs(Bx_left_reconstruction - Bx) < 1.0e-8) && (fabs(By_left_reconstruction - By) < 1.0e-8) &&
    (fabs(Bz_left_reconstruction - Bz) < 1.0e-8) && (fabs(energy_left_reconstruction - energy) < 1.0e-8) &&
    (fabs(psi_left_reconstruction - psi) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_3d_minmod_y_left_reconstruction_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_minmod_reconstruction left_reconstruction;
  hyperbolic_ideal_mhd_3d_minmod_y_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double rho_left_reconstruction = left_reconstruction.reconstruction_rho;
  double rho = U->rho;
  double momx_left_reconstruction = left_reconstruction.reconstruction_momx;
  double momx = U->momx;
  double momy_left_reconstruction = left_reconstruction.reconstruction_momy;
  double momy = U->momy;
  double momz_left_reconstruction = left_reconstruction.reconstruction_momz;
  double momz = U->momz;
  double Bx_left_reconstruction = left_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_left_reconstruction = left_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_left_reconstruction = left_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double energy_left_reconstruction = left_reconstruction.reconstruction_energy;
  double energy = U->energy;
  double psi_left_reconstruction = left_reconstruction.reconstruction_psi;
  double psi = U->psi;

  return ((fabs(rho_left_reconstruction - rho) < 1.0e-8) && (fabs(momx_left_reconstruction - momx) < 1.0e-8) &&
    (fabs(momy_left_reconstruction - momy) < 1.0e-8) && (fabs(momz_left_reconstruction - momz) < 1.0e-8) &&
    (fabs(Bx_left_reconstruction - Bx) < 1.0e-8) && (fabs(By_left_reconstruction - By) < 1.0e-8) &&
    (fabs(Bz_left_reconstruction - Bz) < 1.0e-8) && (fabs(energy_left_reconstruction - energy) < 1.0e-8) &&
    (fabs(psi_left_reconstruction - psi) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_3d_minmod_z_left_reconstruction_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_minmod_reconstruction left_reconstruction;
  hyperbolic_ideal_mhd_3d_minmod_z_left_reconstruction(C, C, C, U, U, U, P, &left_reconstruction);

  double rho_left_reconstruction = left_reconstruction.reconstruction_rho;
  double rho = U->rho;
  double momx_left_reconstruction = left_reconstruction.reconstruction_momx;
  double momx = U->momx;
  double momy_left_reconstruction = left_reconstruction.reconstruction_momy;
  double momy = U->momy;
  double momz_left_reconstruction = left_reconstruction.reconstruction_momz;
  double momz = U->momz;
  double Bx_left_reconstruction = left_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_left_reconstruction = left_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_left_reconstruction = left_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double energy_left_reconstruction = left_reconstruction.reconstruction_energy;
  double energy = U->energy;
  double psi_left_reconstruction = left_reconstruction.reconstruction_psi;
  double psi = U->psi;

  return ((fabs(rho_left_reconstruction - rho) < 1.0e-8) && (fabs(momx_left_reconstruction - momx) < 1.0e-8) &&
    (fabs(momy_left_reconstruction - momy) < 1.0e-8) && (fabs(momz_left_reconstruction - momz) < 1.0e-8) &&
    (fabs(Bx_left_reconstruction - Bx) < 1.0e-8) && (fabs(By_left_reconstruction - By) < 1.0e-8) &&
    (fabs(Bz_left_reconstruction - Bz) < 1.0e-8) && (fabs(energy_left_reconstruction - energy) < 1.0e-8) &&
    (fabs(psi_left_reconstruction - psi) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_3d_minmod_x_right_reconstruction_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_minmod_reconstruction right_reconstruction;
  hyperbolic_ideal_mhd_3d_minmod_x_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double rho_right_reconstruction = right_reconstruction.reconstruction_rho;
  double rho = U->rho;
  double momx_right_reconstruction = right_reconstruction.reconstruction_momx;
  double momx = U->momx;
  double momy_right_reconstruction = right_reconstruction.reconstruction_momy;
  double momy = U->momy;
  double momz_right_reconstruction = right_reconstruction.reconstruction_momz;
  double momz = U->momz;
  double Bx_right_reconstruction = right_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_right_reconstruction = right_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_right_reconstruction = right_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double energy_right_reconstruction = right_reconstruction.reconstruction_energy;
  double energy = U->energy;
  double psi_right_reconstruction = right_reconstruction.reconstruction_psi;
  double psi = U->psi;

  return ((fabs(rho_right_reconstruction - rho) < 1.0e-8) && (fabs(momx_right_reconstruction - momx) < 1.0e-8) &&
    (fabs(momy_right_reconstruction - momy) < 1.0e-8) && (fabs(momz_right_reconstruction - momz) < 1.0e-8) &&
    (fabs(Bx_right_reconstruction - Bx) < 1.0e-8) && (fabs(By_right_reconstruction - By) < 1.0e-8) &&
    (fabs(Bz_right_reconstruction - Bz) < 1.0e-8) && (fabs(energy_right_reconstruction - energy) < 1.0e-8) &&
    (fabs(psi_right_reconstruction - psi) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_3d_minmod_y_right_reconstruction_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_minmod_reconstruction right_reconstruction;
  hyperbolic_ideal_mhd_3d_minmod_y_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double rho_right_reconstruction = right_reconstruction.reconstruction_rho;
  double rho = U->rho;
  double momx_right_reconstruction = right_reconstruction.reconstruction_momx;
  double momx = U->momx;
  double momy_right_reconstruction = right_reconstruction.reconstruction_momy;
  double momy = U->momy;
  double momz_right_reconstruction = right_reconstruction.reconstruction_momz;
  double momz = U->momz;
  double Bx_right_reconstruction = right_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_right_reconstruction = right_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_right_reconstruction = right_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double energy_right_reconstruction = right_reconstruction.reconstruction_energy;
  double energy = U->energy;
  double psi_right_reconstruction = right_reconstruction.reconstruction_psi;
  double psi = U->psi;

  return ((fabs(rho_right_reconstruction - rho) < 1.0e-8) && (fabs(momx_right_reconstruction - momx) < 1.0e-8) &&
    (fabs(momy_right_reconstruction - momy) < 1.0e-8) && (fabs(momz_right_reconstruction - momz) < 1.0e-8) &&
    (fabs(Bx_right_reconstruction - Bx) < 1.0e-8) && (fabs(By_right_reconstruction - By) < 1.0e-8) &&
    (fabs(Bz_right_reconstruction - Bz) < 1.0e-8) && (fabs(energy_right_reconstruction - energy) < 1.0e-8) &&
    (fabs(psi_right_reconstruction - psi) < 1.0e-8));
}

static inline bool
hyperbolic_ideal_mhd_3d_minmod_z_right_reconstruction_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_minmod_reconstruction right_reconstruction;
  hyperbolic_ideal_mhd_3d_minmod_z_right_reconstruction(C, C, C, U, U, U, P, &right_reconstruction);

  double rho_right_reconstruction = right_reconstruction.reconstruction_rho;
  double rho = U->rho;
  double momx_right_reconstruction = right_reconstruction.reconstruction_momx;
  double momx = U->momx;
  double momy_right_reconstruction = right_reconstruction.reconstruction_momy;
  double momy = U->momy;
  double momz_right_reconstruction = right_reconstruction.reconstruction_momz;
  double momz = U->momz;
  double Bx_right_reconstruction = right_reconstruction.reconstruction_Bx;
  double Bx = U->Bx;
  double By_right_reconstruction = right_reconstruction.reconstruction_By;
  double By = U->By;
  double Bz_right_reconstruction = right_reconstruction.reconstruction_Bz;
  double Bz = U->Bz;
  double energy_right_reconstruction = right_reconstruction.reconstruction_energy;
  double energy = U->energy;
  double psi_right_reconstruction = right_reconstruction.reconstruction_psi;
  double psi = U->psi;

  return ((fabs(rho_right_reconstruction - rho) < 1.0e-8) && (fabs(momx_right_reconstruction - momx) < 1.0e-8) &&
    (fabs(momy_right_reconstruction - momy) < 1.0e-8) && (fabs(momz_right_reconstruction - momz) < 1.0e-8) &&
    (fabs(Bx_right_reconstruction - Bx) < 1.0e-8) && (fabs(By_right_reconstruction - By) < 1.0e-8) &&
    (fabs(Bz_right_reconstruction - Bz) < 1.0e-8) && (fabs(energy_right_reconstruction - energy) < 1.0e-8) &&
    (fabs(psi_right_reconstruction - psi) < 1.0e-8));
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
} hyperbolic_ideal_mhd_3d_ssp_rk3_stage;

typedef struct {
  hyperbolic_ideal_mhd_3d_ssp_rk3_stage stage1;
  hyperbolic_ideal_mhd_3d_ssp_rk3_stage stage2;
  hyperbolic_ideal_mhd_3d_ssp_rk3_stage stage3;
} hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family;

typedef struct {
  void (*x_stage_family)(const hyperbolic_ideal_mhd_3d_coordinates *C0, const hyperbolic_ideal_mhd_3d_coordinates *C1,
    const hyperbolic_ideal_mhd_3d_coordinates *C2, const hyperbolic_ideal_mhd_3d_state *U0, const hyperbolic_ideal_mhd_3d_state *U1,
    const hyperbolic_ideal_mhd_3d_state *U2, const hyperbolic_ideal_mhd_3d_state *U0_RHS, const hyperbolic_ideal_mhd_3d_state *U1_RHS,
    const hyperbolic_ideal_mhd_3d_state *U2_RHS, const hyperbolic_ideal_mhd_3d_parameters *P, const double dt,
    hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family *stage_family);
  void (*y_stage_family)(const hyperbolic_ideal_mhd_3d_coordinates *C0, const hyperbolic_ideal_mhd_3d_coordinates *C1,
    const hyperbolic_ideal_mhd_3d_coordinates *C2, const hyperbolic_ideal_mhd_3d_state *U0, const hyperbolic_ideal_mhd_3d_state *U1,
    const hyperbolic_ideal_mhd_3d_state *U2, const hyperbolic_ideal_mhd_3d_state *U0_RHS, const hyperbolic_ideal_mhd_3d_state *U1_RHS,
    const hyperbolic_ideal_mhd_3d_state *U2_RHS, const hyperbolic_ideal_mhd_3d_parameters *P, const double dt,
    hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family *stage_family);
  void (*z_stage_family)(const hyperbolic_ideal_mhd_3d_coordinates *C0, const hyperbolic_ideal_mhd_3d_coordinates *C1,
    const hyperbolic_ideal_mhd_3d_coordinates *C2, const hyperbolic_ideal_mhd_3d_state *U0, const hyperbolic_ideal_mhd_3d_state *U1,
    const hyperbolic_ideal_mhd_3d_state *U2, const hyperbolic_ideal_mhd_3d_state *U0_RHS, const hyperbolic_ideal_mhd_3d_state *U1_RHS,
    const hyperbolic_ideal_mhd_3d_state *U2_RHS, const hyperbolic_ideal_mhd_3d_parameters *P, const double dt,
    hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family *stage_family);
  void (*source_stage_family)(const hyperbolic_ideal_mhd_3d_coordinates *C0, const hyperbolic_ideal_mhd_3d_coordinates *C1,
    const hyperbolic_ideal_mhd_3d_coordinates *C2, const hyperbolic_ideal_mhd_3d_state *U0, const hyperbolic_ideal_mhd_3d_state *U1,
    const hyperbolic_ideal_mhd_3d_state *U2, const hyperbolic_ideal_mhd_3d_state *U0_RHS, const hyperbolic_ideal_mhd_3d_state *U1_RHS,
    const hyperbolic_ideal_mhd_3d_state *U2_RHS, const hyperbolic_ideal_mhd_3d_parameters *P, const double dt,
    hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family *stage_family);
} hyperbolic_ideal_mhd_3d_ssp_rk3_stages_3D;

static inline void
hyperbolic_ideal_mhd_3d_ssp_rk3_x_stage_family(const hyperbolic_ideal_mhd_3d_coordinates *C0, const hyperbolic_ideal_mhd_3d_coordinates *C1,
  const hyperbolic_ideal_mhd_3d_coordinates *C2, const hyperbolic_ideal_mhd_3d_state *U0, const hyperbolic_ideal_mhd_3d_state *U1,
  const hyperbolic_ideal_mhd_3d_state *U2, const hyperbolic_ideal_mhd_3d_state *U0_RHS, const hyperbolic_ideal_mhd_3d_state *U1_RHS,
  const hyperbolic_ideal_mhd_3d_state *U2_RHS, const hyperbolic_ideal_mhd_3d_parameters *P, const double dt,
  hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double z0 = C0->z;
  double z1 = C1->z;
  double z2 = C2->z;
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
hyperbolic_ideal_mhd_3d_ssp_rk3_y_stage_family(const hyperbolic_ideal_mhd_3d_coordinates *C0, const hyperbolic_ideal_mhd_3d_coordinates *C1,
  const hyperbolic_ideal_mhd_3d_coordinates *C2, const hyperbolic_ideal_mhd_3d_state *U0, const hyperbolic_ideal_mhd_3d_state *U1,
  const hyperbolic_ideal_mhd_3d_state *U2, const hyperbolic_ideal_mhd_3d_state *U0_RHS, const hyperbolic_ideal_mhd_3d_state *U1_RHS,
  const hyperbolic_ideal_mhd_3d_state *U2_RHS, const hyperbolic_ideal_mhd_3d_parameters *P, const double dt,
  hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double z0 = C0->z;
  double z1 = C1->z;
  double z2 = C2->z;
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
hyperbolic_ideal_mhd_3d_ssp_rk3_z_stage_family(const hyperbolic_ideal_mhd_3d_coordinates *C0, const hyperbolic_ideal_mhd_3d_coordinates *C1,
  const hyperbolic_ideal_mhd_3d_coordinates *C2, const hyperbolic_ideal_mhd_3d_state *U0, const hyperbolic_ideal_mhd_3d_state *U1,
  const hyperbolic_ideal_mhd_3d_state *U2, const hyperbolic_ideal_mhd_3d_state *U0_RHS, const hyperbolic_ideal_mhd_3d_state *U1_RHS,
  const hyperbolic_ideal_mhd_3d_state *U2_RHS, const hyperbolic_ideal_mhd_3d_parameters *P, const double dt,
  hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double z0 = C0->z;
  double z1 = C1->z;
  double z2 = C2->z;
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
hyperbolic_ideal_mhd_3d_ssp_rk3_source_stage_family(const hyperbolic_ideal_mhd_3d_coordinates *C0, const hyperbolic_ideal_mhd_3d_coordinates *C1,
  const hyperbolic_ideal_mhd_3d_coordinates *C2, const hyperbolic_ideal_mhd_3d_state *U0, const hyperbolic_ideal_mhd_3d_state *U1,
  const hyperbolic_ideal_mhd_3d_state *U2, const hyperbolic_ideal_mhd_3d_state *U0_RHS, const hyperbolic_ideal_mhd_3d_state *U1_RHS,
  const hyperbolic_ideal_mhd_3d_state *U2_RHS, const hyperbolic_ideal_mhd_3d_parameters *P, const double dt,
  hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family *stage_family)
{
  double x0 = C0->x;
  double x1 = C1->x;
  double x2 = C2->x;
  double y0 = C0->y;
  double y1 = C1->y;
  double y2 = C2->y;
  double z0 = C0->z;
  double z1 = C1->z;
  double z2 = C2->z;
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

static inline hyperbolic_ideal_mhd_3d_ssp_rk3_stages_3D
create_stages()
{
  hyperbolic_ideal_mhd_3d_ssp_rk3_stages_3D stages;

  stages.x_stage_family = hyperbolic_ideal_mhd_3d_ssp_rk3_x_stage_family;
  stages.y_stage_family = hyperbolic_ideal_mhd_3d_ssp_rk3_y_stage_family;
  stages.z_stage_family = hyperbolic_ideal_mhd_3d_ssp_rk3_z_stage_family;
  stages.source_stage_family = hyperbolic_ideal_mhd_3d_ssp_rk3_source_stage_family;
  
  return stages;
}

static inline bool
hyperbolic_ideal_mhd_3d_ssp_rk3_x_stages_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_state *U_RHS, const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family stage_family;
  hyperbolic_ideal_mhd_3d_ssp_rk3_x_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
hyperbolic_ideal_mhd_3d_ssp_rk3_y_stages_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_state *U_RHS, const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family stage_family;
  hyperbolic_ideal_mhd_3d_ssp_rk3_y_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
hyperbolic_ideal_mhd_3d_ssp_rk3_z_stages_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_state *U_RHS, const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family stage_family;
  hyperbolic_ideal_mhd_3d_ssp_rk3_z_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
hyperbolic_ideal_mhd_3d_ssp_rk3_source_stages_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_state *U_RHS, const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_ssp_rk3_stage_family stage_family;
  hyperbolic_ideal_mhd_3d_ssp_rk3_source_stage_family(C, C, C, U, U, U, U_RHS, U_RHS, U_RHS, P, 0.0, &stage_family);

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
                    