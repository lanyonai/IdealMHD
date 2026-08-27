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
  double chi;
} hyperbolic_ideal_mhd_3d_parameters;

static inline bool
hyperbolic_ideal_mhd_3d_parameters_valid(const hyperbolic_ideal_mhd_3d_parameters *P)
{
  double gas_gamma = P->gas_gamma;
  double chi = P->chi;

  return (gas_gamma > 1.0 && chi >= 0.0 && chi <= 1.0);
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
  double chi = P->chi;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

  flux->flux_rho = momx;
  flux->flux_momx = ((((momx * momx) / rho) + (((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy *
    momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz)))))) + (0.5 * ((Bx * Bx) + (By *
    By) + (Bz * Bz))))) - (Bx * Bx));
  flux->flux_momy = (((momx * momy) / rho) - (Bx * By));
  flux->flux_momz = (((momx * momz) / rho) - (Bx * Bz));
  flux->flux_Bx = psi;
  flux->flux_By = ((By * (momx / rho)) - (Bx * (momy / rho)));
  flux->flux_Bz = ((Bz * (momx / rho)) - (Bx * (momz / rho)));
  flux->flux_energy = (((energy + (((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho)
    + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz)))))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))) * (momx / rho)) - (Bx * ((Bx * (momx / rho)) + (By * (momy / rho)) + (Bz * (momz / rho)))));
  flux->flux_psi = ((chi * chi) * Bx);
}

static inline void
hyperbolic_ideal_mhd_3d_y_flux(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double gas_gamma = P->gas_gamma;
  double chi = P->chi;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

  flux->flux_rho = momy;
  flux->flux_momx = (((momy * momx) / rho) - (By * Bx));
  flux->flux_momy = ((((momy * momy) / rho) + (((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy *
    momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz)))))) + (0.5 * ((Bx * Bx) + (By *
    By) + (Bz * Bz))))) - (By * By));
  flux->flux_momz = (((momy * momz) / rho) - (By * Bz));
  flux->flux_Bx = ((Bx * (momy / rho)) - (By * (momx / rho)));
  flux->flux_By = psi;
  flux->flux_Bz = ((Bz * (momy / rho)) - (By * (momz / rho)));
  flux->flux_energy = (((energy + (((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho)
    + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz)))))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))) * (momy / rho)) - (By * ((Bx * (momx / rho)) + (By * (momy / rho)) + (Bz * (momz / rho)))));
  flux->flux_psi = ((chi * chi) * By);
}

static inline void
hyperbolic_ideal_mhd_3d_z_flux(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_flux *flux)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double gas_gamma = P->gas_gamma;
  double chi = P->chi;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

  flux->flux_rho = momz;
  flux->flux_momx = (((momz * momx) / rho) - (Bz * Bx));
  flux->flux_momy = (((momz * momy) / rho) - (Bz * By));
  flux->flux_momz = ((((momz * momz) / rho) + (((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy *
    momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz)))))) + (0.5 * ((Bx * Bx) + (By *
    By) + (Bz * Bz))))) - (Bz * Bz));
  flux->flux_Bx = ((Bx * (momz / rho)) - (Bz * (momx / rho)));
  flux->flux_By = ((By * (momz / rho)) - (Bz * (momy / rho)));
  flux->flux_Bz = psi;
  flux->flux_energy = (((energy + (((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho)
    + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz)))))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))) * (momz / rho)) - (Bz * ((Bx * (momx / rho)) + (By * (momy / rho)) + (Bz * (momz / rho)))));
  flux->flux_psi = ((chi * chi) * Bz);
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
  double chi = P->chi;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

  wavespeed->mu1 = -(chi);
  wavespeed->mu2 = ((momx / rho) - sqrt((0.5 * ((((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 *
    (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))))) / rho))) + sqrt(((((((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momx /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy
    - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) +
    (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momx /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz
    * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
    momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4.0 * ((momx / rho) - (sqrt(((Bx *
    Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))));
  wavespeed->mu3 = ((momx / rho) - sqrt((0.5 * (((((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 *
    (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))))) / rho)))) - sqrt(((((((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momx /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy
    - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) +
    (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momx /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz
    * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
    momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4.0 * ((momx / rho) - (sqrt(((Bx *
    Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))));
  wavespeed->mu4 = ((momx / rho) - ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))));
  wavespeed->mu5 = (momx / rho);
  wavespeed->mu6 = ((momx / rho) + ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))));
  wavespeed->mu7 = ((momx / rho) + sqrt((0.5 * (((((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 *
    (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))))) / rho)))) - sqrt(((((((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momx /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy
    - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) +
    (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momx /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz
    * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
    momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4.0 * ((momx / rho) - (sqrt(((Bx *
    Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))));
  wavespeed->mu8 = ((momx / rho) + sqrt((0.5 * ((((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 *
    (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))))) / rho))) + sqrt(((((((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momx /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy
    - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) +
    (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momx /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz
    * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
    momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4.0 * ((momx / rho) - (sqrt(((Bx *
    Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momx / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))));
  wavespeed->mu9 = chi;
}

static inline void
hyperbolic_ideal_mhd_3d_y_wavespeed(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double gas_gamma = P->gas_gamma;
  double chi = P->chi;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

  wavespeed->mu1 = -(chi);
  wavespeed->mu2 = ((momy / rho) - sqrt((0.5 * ((((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 *
    (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))))) / rho))) + sqrt(((((((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momy /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy
    - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) +
    (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momy /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz
    * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
    momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4.0 * ((momy / rho) - (sqrt(((Bx *
    Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))));
  wavespeed->mu3 = ((momy / rho) - sqrt((0.5 * (((((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 *
    (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))))) / rho)))) - sqrt(((((((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momy /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy
    - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) +
    (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momy /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz
    * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
    momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4.0 * ((momy / rho) - (sqrt(((Bx *
    Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))));
  wavespeed->mu4 = ((momy / rho) - ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))));
  wavespeed->mu5 = (momy / rho);
  wavespeed->mu6 = ((momy / rho) + ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))));
  wavespeed->mu7 = ((momy / rho) + sqrt((0.5 * (((((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 *
    (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))))) / rho)))) - sqrt(((((((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momy /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy
    - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) +
    (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momy /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz
    * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
    momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4.0 * ((momy / rho) - (sqrt(((Bx *
    Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))));
  wavespeed->mu8 = ((momy / rho) + sqrt((0.5 * ((((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 *
    (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))))) / rho))) + sqrt(((((((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momy /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy
    - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) +
    (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momy /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz
    * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
    momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4.0 * ((momy / rho) - (sqrt(((Bx *
    Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momy / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))));
  wavespeed->mu9 = chi;
}

static inline void
hyperbolic_ideal_mhd_3d_z_wavespeed(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_parameters *P,
  const hyperbolic_ideal_mhd_3d_state *U, hyperbolic_ideal_mhd_3d_wavespeed *wavespeed)
{
  double x = C->x;
  double y = C->y;
  double z = C->z;
  double gas_gamma = P->gas_gamma;
  double chi = P->chi;
  double rho = U->rho;
  double momx = U->momx;
  double momy = U->momy;
  double momz = U->momz;
  double Bx = U->Bx;
  double By = U->By;
  double Bz = U->Bz;
  double energy = U->energy;
  double psi = U->psi;

  wavespeed->mu1 = -(chi);
  wavespeed->mu2 = ((momz / rho) - sqrt((0.5 * ((((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 *
    (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))))) / rho))) + sqrt(((((((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momz /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy
    - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) +
    (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momz /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz
    * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
    momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4.0 * ((momz / rho) - (sqrt(((Bx *
    Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))));
  wavespeed->mu3 = ((momz / rho) - sqrt((0.5 * (((((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 *
    (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))))) / rho)))) - sqrt(((((((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momz /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy
    - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) +
    (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momz /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz
    * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
    momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4.0 * ((momz / rho) - (sqrt(((Bx *
    Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))));
  wavespeed->mu4 = ((momz / rho) - ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))));
  wavespeed->mu5 = (momz / rho);
  wavespeed->mu6 = ((momz / rho) + ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))));
  wavespeed->mu7 = ((momz / rho) + sqrt((0.5 * (((((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 *
    (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))))) / rho)))) - sqrt(((((((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momz /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy
    - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) +
    (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momz /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz
    * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
    momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4.0 * ((momz / rho) - (sqrt(((Bx *
    Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))));
  wavespeed->mu8 = ((momz / rho) + sqrt((0.5 * ((((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 *
    (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz *
    Bz))))))) / rho))) + sqrt(((((((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momz /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy
    - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) +
    (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))) * ((((momz /
    rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz
    * Bz))) / sqrt(rho)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy
    * momy) / rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz *
    momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho))))) - (4.0 * ((momz / rho) - (sqrt(((Bx *
    Bx) + (By * By) + (Bz * Bz))) / sqrt(rho))) * ((momz / rho) - (sqrt(((Bx * Bx) + (By * By) + (Bz * Bz))) /
    sqrt(rho))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) /
    rho) + ((momz * momz) / rho))) + (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)) * sqrt(((gas_gamma *
    ((gas_gamma - 1.0) * (energy - ((0.5 * (((momx * momx) / rho) + ((momy * momy) / rho) + ((momz * momz) / rho))) +
    (0.5 * ((Bx * Bx) + (By * By) + (Bz * Bz))))))) / rho)))))))));
  wavespeed->mu9 = chi;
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
  double chi = P->chi;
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
  double chi = P->chi;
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
  double chi = P->chi;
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
  double wave_rho;
  double wave_momx;
  double wave_momy;
  double wave_momz;
  double wave_Bx;
  double wave_By;
  double wave_Bz;
  double wave_energy;
  double wave_psi;
} hyperbolic_ideal_mhd_3d_lax_friedrichs_wave;

typedef struct {
  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave wave1;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave wave2;
} hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family;

typedef struct {
  void (*x_wave_family)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family *wave_family);
  void (*y_wave_family)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family *wave_family);
  void (*z_wave_family)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family *wave_family);
} hyperbolic_ideal_mhd_3d_lax_friedrichs_waves_3D;

static inline void
hyperbolic_ideal_mhd_3d_lax_friedrichs_x_wave_family(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family *wave_family)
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
  double chi = P->chi;

  wave_family->wave1.wave_rho = (0.5 * ((rho_R - rho_L) - ((momx_R - momx_L) / fmax(fmax(fabs(((momx_L / rho_L) -
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L)))))))))), fabs(((momx_L / rho_L) + sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_momx = (0.5 * ((momx_R - momx_L) - ((((((momx_R * momx_R) / rho_R) + (((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))) - (Bx_R * Bx_R)) - ((((momx_L * momx_L) / rho_L) + (((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L *
    momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L *
    By_L) + (Bz_L * Bz_L)))))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))) - (Bx_L * Bx_L))) /
    fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) + sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_momy = (0.5 * ((momy_R - momy_L) - (((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L
    * momy_L) / rho_L) - (Bx_L * By_L))) / fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) +
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_momz = (0.5 * ((momz_R - momz_L) - (((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L
    * momz_L) / rho_L) - (Bx_L * Bz_L))) / fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) +
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_Bx = (0.5 * ((Bx_R - Bx_L) - ((psi_R - psi_L) / fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L)
    / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) +
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_By = (0.5 * ((By_R - By_L) - ((((By_R * (momx_R / rho_R)) - (Bx_R * (momy_R / rho_R))) -
    ((By_L * (momx_L / rho_L)) - (Bx_L * (momy_L / rho_L)))) / fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L
    * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L -
    ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) +
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_Bz = (0.5 * ((Bz_R - Bz_L) - ((((Bz_R * (momx_R / rho_R)) - (Bx_R * (momz_R / rho_R))) -
    ((Bz_L * (momx_L / rho_L)) - (Bx_L * (momz_L / rho_L)))) / fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L
    * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L -
    ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) +
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_energy = (0.5 * ((energy_R - energy_L) - (((((energy_R + (((gas_gamma - 1.0) * (energy_R -
    ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))) * (momx_R /
    rho_R)) - (Bx_R * ((Bx_R * (momx_R / rho_R)) + (By_R * (momy_R / rho_R)) + (Bz_R * (momz_R / rho_R))))) -
    (((energy_L + (((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
    ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))) * (momx_L / rho_L)) - (Bx_L * ((Bx_L * (momx_L / rho_L)) + (By_L * (momy_L /
    rho_L)) + (Bz_L * (momz_L / rho_L)))))) / fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) +
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_psi = (0.5 * ((psi_R - psi_L) - ((((chi * chi) * Bx_R) - ((chi * chi) * Bx_L)) /
    fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) + sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));

  wave_family->wave2.wave_rho = (0.5 * ((rho_R - rho_L) + ((momx_R - momx_L) / fmax(fmax(fabs(((momx_L / rho_L) -
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L)))))))))), fabs(((momx_L / rho_L) + sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_momx = (0.5 * ((momx_R - momx_L) + ((((((momx_R * momx_R) / rho_R) + (((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))) - (Bx_R * Bx_R)) - ((((momx_L * momx_L) / rho_L) + (((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L *
    momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L *
    By_L) + (Bz_L * Bz_L)))))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))) - (Bx_L * Bx_L))) /
    fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) + sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_momy = (0.5 * ((momy_R - momy_L) + (((((momx_R * momy_R) / rho_R) - (Bx_R * By_R)) - (((momx_L
    * momy_L) / rho_L) - (Bx_L * By_L))) / fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) +
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_momz = (0.5 * ((momz_R - momz_L) + (((((momx_R * momz_R) / rho_R) - (Bx_R * Bz_R)) - (((momx_L
    * momz_L) / rho_L) - (Bx_L * Bz_L))) / fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) +
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_Bx = (0.5 * ((Bx_R - Bx_L) + ((psi_R - psi_L) / fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L)
    / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) +
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_By = (0.5 * ((By_R - By_L) + ((((By_R * (momx_R / rho_R)) - (Bx_R * (momy_R / rho_R))) -
    ((By_L * (momx_L / rho_L)) - (Bx_L * (momy_L / rho_L)))) / fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L
    * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L -
    ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) +
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_Bz = (0.5 * ((Bz_R - Bz_L) + ((((Bz_R * (momx_R / rho_R)) - (Bx_R * (momz_R / rho_R))) -
    ((Bz_L * (momx_L / rho_L)) - (Bx_L * (momz_L / rho_L)))) / fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L
    * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L -
    ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) +
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_energy = (0.5 * ((energy_R - energy_L) + (((((energy_R + (((gas_gamma - 1.0) * (energy_R -
    ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))) * (momx_R /
    rho_R)) - (Bx_R * ((Bx_R * (momx_R / rho_R)) + (By_R * (momy_R / rho_R)) + (Bz_R * (momz_R / rho_R))))) -
    (((energy_L + (((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
    ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))) * (momx_L / rho_L)) - (Bx_L * ((Bx_L * (momx_L / rho_L)) + (By_L * (momy_L /
    rho_L)) + (Bz_L * (momz_L / rho_L)))))) / fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) +
    sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_psi = (0.5 * ((psi_R - psi_L) + ((((chi * chi) * Bx_R) - ((chi * chi) * Bx_L)) /
    fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) + sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
}

static inline void
hyperbolic_ideal_mhd_3d_lax_friedrichs_y_wave_family(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family *wave_family)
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
  double chi = P->chi;

  wave_family->wave1.wave_rho = (0.5 * ((rho_R - rho_L) - ((momy_R - momy_L) / fmax(fmax(fabs(((momy_L / rho_L) -
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L)))))))))), fabs(((momy_L / rho_L) + sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_momx = (0.5 * ((momx_R - momx_L) - (((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L
    * momx_L) / rho_L) - (By_L * Bx_L))) / fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) +
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_momy = (0.5 * ((momy_R - momy_L) - ((((((momy_R * momy_R) / rho_R) + (((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))) - (By_R * By_R)) - ((((momy_L * momy_L) / rho_L) + (((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L *
    momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L *
    By_L) + (Bz_L * Bz_L)))))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))) - (By_L * By_L))) /
    fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) + sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_momz = (0.5 * ((momz_R - momz_L) - (((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L
    * momz_L) / rho_L) - (By_L * Bz_L))) / fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) +
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_Bx = (0.5 * ((Bx_R - Bx_L) - ((((Bx_R * (momy_R / rho_R)) - (By_R * (momx_R / rho_R))) -
    ((Bx_L * (momy_L / rho_L)) - (By_L * (momx_L / rho_L)))) / fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L
    * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L -
    ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) +
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_By = (0.5 * ((By_R - By_L) - ((psi_R - psi_L) / fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L)
    / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) +
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_Bz = (0.5 * ((Bz_R - Bz_L) - ((((Bz_R * (momy_R / rho_R)) - (By_R * (momz_R / rho_R))) -
    ((Bz_L * (momy_L / rho_L)) - (By_L * (momz_L / rho_L)))) / fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L
    * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L -
    ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) +
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_energy = (0.5 * ((energy_R - energy_L) - (((((energy_R + (((gas_gamma - 1.0) * (energy_R -
    ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))) * (momy_R /
    rho_R)) - (By_R * ((Bx_R * (momx_R / rho_R)) + (By_R * (momy_R / rho_R)) + (Bz_R * (momz_R / rho_R))))) -
    (((energy_L + (((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
    ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))) * (momy_L / rho_L)) - (By_L * ((Bx_L * (momx_L / rho_L)) + (By_L * (momy_L /
    rho_L)) + (Bz_L * (momz_L / rho_L)))))) / fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) +
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_psi = (0.5 * ((psi_R - psi_L) - ((((chi * chi) * By_R) - ((chi * chi) * By_L)) /
    fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) + sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));

  wave_family->wave2.wave_rho = (0.5 * ((rho_R - rho_L) + ((momy_R - momy_L) / fmax(fmax(fabs(((momy_L / rho_L) -
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L)))))))))), fabs(((momy_L / rho_L) + sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_momx = (0.5 * ((momx_R - momx_L) + (((((momy_R * momx_R) / rho_R) - (By_R * Bx_R)) - (((momy_L
    * momx_L) / rho_L) - (By_L * Bx_L))) / fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) +
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_momy = (0.5 * ((momy_R - momy_L) + ((((((momy_R * momy_R) / rho_R) + (((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))) - (By_R * By_R)) - ((((momy_L * momy_L) / rho_L) + (((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L *
    momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L *
    By_L) + (Bz_L * Bz_L)))))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))) - (By_L * By_L))) /
    fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) + sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_momz = (0.5 * ((momz_R - momz_L) + (((((momy_R * momz_R) / rho_R) - (By_R * Bz_R)) - (((momy_L
    * momz_L) / rho_L) - (By_L * Bz_L))) / fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) +
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_Bx = (0.5 * ((Bx_R - Bx_L) + ((((Bx_R * (momy_R / rho_R)) - (By_R * (momx_R / rho_R))) -
    ((Bx_L * (momy_L / rho_L)) - (By_L * (momx_L / rho_L)))) / fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L
    * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L -
    ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) +
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_By = (0.5 * ((By_R - By_L) + ((psi_R - psi_L) / fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L)
    / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) +
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_Bz = (0.5 * ((Bz_R - Bz_L) + ((((Bz_R * (momy_R / rho_R)) - (By_R * (momz_R / rho_R))) -
    ((Bz_L * (momy_L / rho_L)) - (By_L * (momz_L / rho_L)))) / fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L
    * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L -
    ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) +
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_energy = (0.5 * ((energy_R - energy_L) + (((((energy_R + (((gas_gamma - 1.0) * (energy_R -
    ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))) * (momy_R /
    rho_R)) - (By_R * ((Bx_R * (momx_R / rho_R)) + (By_R * (momy_R / rho_R)) + (Bz_R * (momz_R / rho_R))))) -
    (((energy_L + (((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
    ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))) * (momy_L / rho_L)) - (By_L * ((Bx_L * (momx_L / rho_L)) + (By_L * (momy_L /
    rho_L)) + (Bz_L * (momz_L / rho_L)))))) / fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) +
    sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_psi = (0.5 * ((psi_R - psi_L) + ((((chi * chi) * By_R) - ((chi * chi) * By_L)) /
    fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) + sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
}

static inline void
hyperbolic_ideal_mhd_3d_lax_friedrichs_z_wave_family(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family *wave_family)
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
  double chi = P->chi;

  wave_family->wave1.wave_rho = (0.5 * ((rho_R - rho_L) - ((momz_R - momz_L) / fmax(fmax(fabs(((momz_L / rho_L) -
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L)))))))))), fabs(((momz_L / rho_L) + sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_momx = (0.5 * ((momx_R - momx_L) - (((((momz_R * momx_R) / rho_R) - (Bz_R * Bx_R)) - (((momz_L
    * momx_L) / rho_L) - (Bz_L * Bx_L))) / fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) +
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_momy = (0.5 * ((momy_R - momy_L) - (((((momz_R * momy_R) / rho_R) - (Bz_R * By_R)) - (((momz_L
    * momy_L) / rho_L) - (Bz_L * By_L))) / fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) +
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_momz = (0.5 * ((momz_R - momz_L) - ((((((momz_R * momz_R) / rho_R) + (((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))) - (Bz_R * Bz_R)) - ((((momz_L * momz_L) / rho_L) + (((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L *
    momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L *
    By_L) + (Bz_L * Bz_L)))))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))) - (Bz_L * Bz_L))) /
    fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) + sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_Bx = (0.5 * ((Bx_R - Bx_L) - ((((Bx_R * (momz_R / rho_R)) - (Bz_R * (momx_R / rho_R))) -
    ((Bx_L * (momz_L / rho_L)) - (Bz_L * (momx_L / rho_L)))) / fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L
    * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L -
    ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) +
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_By = (0.5 * ((By_R - By_L) - ((((By_R * (momz_R / rho_R)) - (Bz_R * (momy_R / rho_R))) -
    ((By_L * (momz_L / rho_L)) - (Bz_L * (momy_L / rho_L)))) / fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L
    * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L -
    ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) +
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_Bz = (0.5 * ((Bz_R - Bz_L) - ((psi_R - psi_L) / fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L)
    / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) +
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_energy = (0.5 * ((energy_R - energy_L) - (((((energy_R + (((gas_gamma - 1.0) * (energy_R -
    ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))) * (momz_R /
    rho_R)) - (Bz_R * ((Bx_R * (momx_R / rho_R)) + (By_R * (momy_R / rho_R)) + (Bz_R * (momz_R / rho_R))))) -
    (((energy_L + (((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
    ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))) * (momz_L / rho_L)) - (Bz_L * ((Bx_L * (momx_L / rho_L)) + (By_L * (momy_L /
    rho_L)) + (Bz_L * (momz_L / rho_L)))))) / fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) +
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave1.wave_psi = (0.5 * ((psi_R - psi_L) - ((((chi * chi) * Bz_R) - ((chi * chi) * Bz_L)) /
    fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) + sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));

  wave_family->wave2.wave_rho = (0.5 * ((rho_R - rho_L) + ((momz_R - momz_L) / fmax(fmax(fabs(((momz_L / rho_L) -
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L)))))))))), fabs(((momz_L / rho_L) + sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_momx = (0.5 * ((momx_R - momx_L) + (((((momz_R * momx_R) / rho_R) - (Bz_R * Bx_R)) - (((momz_L
    * momx_L) / rho_L) - (Bz_L * Bx_L))) / fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) +
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_momy = (0.5 * ((momy_R - momy_L) + (((((momz_R * momy_R) / rho_R) - (Bz_R * By_R)) - (((momz_L
    * momy_L) / rho_L) - (Bz_L * By_L))) / fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) +
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_momz = (0.5 * ((momz_R - momz_L) + ((((((momz_R * momz_R) / rho_R) + (((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))) - (Bz_R * Bz_R)) - ((((momz_L * momz_L) / rho_L) + (((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L *
    momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L *
    By_L) + (Bz_L * Bz_L)))))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))) - (Bz_L * Bz_L))) /
    fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) + sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_Bx = (0.5 * ((Bx_R - Bx_L) + ((((Bx_R * (momz_R / rho_R)) - (Bz_R * (momx_R / rho_R))) -
    ((Bx_L * (momz_L / rho_L)) - (Bz_L * (momx_L / rho_L)))) / fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L
    * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L -
    ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) +
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_By = (0.5 * ((By_R - By_L) + ((((By_R * (momz_R / rho_R)) - (Bz_R * (momy_R / rho_R))) -
    ((By_L * (momz_L / rho_L)) - (Bz_L * (momy_L / rho_L)))) / fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L
    * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L -
    ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) +
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_Bz = (0.5 * ((Bz_R - Bz_L) + ((psi_R - psi_L) / fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L)
    / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) +
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_energy = (0.5 * ((energy_R - energy_L) + (((((energy_R + (((gas_gamma - 1.0) * (energy_R -
    ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))) * (momz_R /
    rho_R)) - (Bz_R * ((Bx_R * (momx_R / rho_R)) + (By_R * (momy_R / rho_R)) + (Bz_R * (momz_R / rho_R))))) -
    (((energy_L + (((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) +
    ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L)))))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))) * (momz_L / rho_L)) - (Bz_L * ((Bx_L * (momx_L / rho_L)) + (By_L * (momy_L /
    rho_L)) + (Bz_L * (momz_L / rho_L)))))) / fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) -
    (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L /
    rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) +
    sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L
    / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma
    - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma -
    1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) /
    rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 *
    (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) /
    rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R *
    By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R)))
    / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
  wave_family->wave2.wave_psi = (0.5 * ((psi_R - psi_L) + ((((chi * chi) * Bz_R) - ((chi * chi) * Bz_L)) /
    fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) + sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))))));
}

static inline hyperbolic_ideal_mhd_3d_lax_friedrichs_waves_3D
create_waves()
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_waves_3D waves;

  waves.x_wave_family = hyperbolic_ideal_mhd_3d_lax_friedrichs_x_wave_family;
  waves.y_wave_family = hyperbolic_ideal_mhd_3d_lax_friedrichs_y_wave_family;
  waves.z_wave_family = hyperbolic_ideal_mhd_3d_lax_friedrichs_z_wave_family;
  
  return waves;
}

static inline bool
hyperbolic_ideal_mhd_3d_lax_friedrichs_x_waves_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_x_wave_family(C, C, U, U, P, &wave_family);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_y_waves_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_y_wave_family(C, C, U, U, P, &wave_family);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_z_waves_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_z_wave_family(C, C, U, U, P, &wave_family);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_x_waves_valid(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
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

  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_y_waves_valid(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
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

  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_z_waves_valid(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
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

  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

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
} hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family;

typedef struct {
  void (*x_speed_family)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family *speed_family);
  void (*y_speed_family)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family *speed_family);
  void (*z_speed_family)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family *speed_family);
} hyperbolic_ideal_mhd_3d_lax_friedrichs_speeds_3D;

static inline void
hyperbolic_ideal_mhd_3d_lax_friedrichs_x_speed_family(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family *speed_family)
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
  double chi = P->chi;

  speed_family->speed1 = -(fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) + sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))));
  speed_family->speed2 = fmax(fmax(fabs(((momx_L / rho_L) - sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momx_L / rho_L) + sqrt((0.5 * ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momx_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momx_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momx_R / rho_R) - sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momx_R / rho_R) + sqrt((0.5 * ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momx_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momx_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))))))))))));
}

static inline void
hyperbolic_ideal_mhd_3d_lax_friedrichs_y_speed_family(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family *speed_family)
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
  double chi = P->chi;

  speed_family->speed1 = -(fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) + sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))));
  speed_family->speed2 = fmax(fmax(fabs(((momy_L / rho_L) - sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momy_L / rho_L) + sqrt((0.5 * ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momy_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momy_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momy_R / rho_R) - sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momy_R / rho_R) + sqrt((0.5 * ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momy_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momy_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))))))))))));
}

static inline void
hyperbolic_ideal_mhd_3d_lax_friedrichs_z_speed_family(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family *speed_family)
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
  double chi = P->chi;

  speed_family->speed1 = -(fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) + sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))))));
  speed_family->speed2 = fmax(fmax(fabs(((momz_L / rho_L) - sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)))))))))), fabs(((momz_L / rho_L) + sqrt((0.5 * ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) +
    (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L)
    + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))) + sqrt(((((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) /
    sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) /
    rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)))) *
    ((((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) -
    (sqrt(((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) +
    (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))))))) / rho_L))))) - (4.0 * ((momz_L / rho_L) - (sqrt(((Bx_L *
    Bx_L) + (By_L * By_L) + (Bz_L * Bz_L))) / sqrt(rho_L))) * ((momz_L / rho_L) - (sqrt(((Bx_L * Bx_L) + (By_L * By_L) +
    (Bz_L * Bz_L))) / sqrt(rho_L))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) /
    rho_L) + ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L
    * Bz_L))))))) / rho_L)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_L - ((0.5 * (((momx_L * momx_L) / rho_L) +
    ((momy_L * momy_L) / rho_L) + ((momz_L * momz_L) / rho_L))) + (0.5 * ((Bx_L * Bx_L) + (By_L * By_L) + (Bz_L *
    Bz_L))))))) / rho_L))))))))))), fmax(fabs(((momz_R / rho_R) - sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R)
    + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)))))))))), fabs(((momz_R / rho_R) + sqrt((0.5 * ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) +
    (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R)
    + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))) + sqrt(((((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) /
    sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) +
    (sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) *
    sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) /
    rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)))) *
    ((((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) -
    (sqrt(((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R)))) + (sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) *
    (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) +
    (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))))))) / rho_R))))) - (4.0 * ((momz_R / rho_R) - (sqrt(((Bx_R *
    Bx_R) + (By_R * By_R) + (Bz_R * Bz_R))) / sqrt(rho_R))) * ((momz_R / rho_R) - (sqrt(((Bx_R * Bx_R) + (By_R * By_R) +
    (Bz_R * Bz_R))) / sqrt(rho_R))) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) /
    rho_R) + ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R
    * Bz_R))))))) / rho_R)) * sqrt(((gas_gamma * ((gas_gamma - 1.0) * (energy_R - ((0.5 * (((momx_R * momx_R) / rho_R) +
    ((momy_R * momy_R) / rho_R) + ((momz_R * momz_R) / rho_R))) + (0.5 * ((Bx_R * Bx_R) + (By_R * By_R) + (Bz_R *
    Bz_R))))))) / rho_R))))))))))));
}

static inline hyperbolic_ideal_mhd_3d_lax_friedrichs_speeds_3D
create_speeds()
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_speeds_3D speeds;

  speeds.x_speed_family = hyperbolic_ideal_mhd_3d_lax_friedrichs_x_speed_family;
  speeds.y_speed_family = hyperbolic_ideal_mhd_3d_lax_friedrichs_y_speed_family;
  speeds.z_speed_family = hyperbolic_ideal_mhd_3d_lax_friedrichs_z_speed_family;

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
} hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation;

typedef struct {
  void (*x_fluctuation)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation *fluctuation);
  void (*y_fluctuation)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation *fluctuation);
  void (*z_fluctuation)(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
    const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
    const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation *fluctuation);
} hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuations_3D;

static inline void
hyperbolic_ideal_mhd_3d_lax_friedrichs_x_left_fluctuation(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family speed_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_y_left_fluctuation(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family speed_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_z_left_fluctuation(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation *left_fluctuation)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family speed_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_x_right_fluctuation(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_x_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family speed_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_x_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_y_right_fluctuation(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_y_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family speed_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_y_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_z_right_fluctuation(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
  const hyperbolic_ideal_mhd_3d_state *U_L, const hyperbolic_ideal_mhd_3d_state *U_R,
  const hyperbolic_ideal_mhd_3d_parameters *P, hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation *right_fluctuation)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_wave_family wave_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_z_wave_family(C_L, C_R, U_L, U_R, P, &wave_family);

  hyperbolic_ideal_mhd_3d_lax_friedrichs_speed_family speed_family;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_z_speed_family(C_L, C_R, U_L, U_R, P, &speed_family);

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

static inline hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuations_3D
create_left_fluctuations()
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuations_3D left_fluctuations;

  left_fluctuations.x_fluctuation = hyperbolic_ideal_mhd_3d_lax_friedrichs_x_left_fluctuation;
  left_fluctuations.y_fluctuation = hyperbolic_ideal_mhd_3d_lax_friedrichs_y_left_fluctuation;
  left_fluctuations.z_fluctuation = hyperbolic_ideal_mhd_3d_lax_friedrichs_z_left_fluctuation;

  return left_fluctuations;
}

static inline hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuations_3D
create_right_fluctuations()
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuations_3D right_fluctuations;

  right_fluctuations.x_fluctuation = hyperbolic_ideal_mhd_3d_lax_friedrichs_x_right_fluctuation;
  right_fluctuations.y_fluctuation = hyperbolic_ideal_mhd_3d_lax_friedrichs_y_right_fluctuation;
  right_fluctuations.z_fluctuation = hyperbolic_ideal_mhd_3d_lax_friedrichs_z_right_fluctuation;

  return right_fluctuations;
}

static inline bool
hyperbolic_ideal_mhd_3d_lax_friedrichs_x_left_fluctuations_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_x_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_y_left_fluctuations_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_y_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_z_left_fluctuations_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_z_left_fluctuation(C, C, U, U, P, &left_fluctuation);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_x_right_fluctuations_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_x_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_y_right_fluctuations_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_y_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_z_right_fluctuations_consistent(const hyperbolic_ideal_mhd_3d_coordinates *C, const hyperbolic_ideal_mhd_3d_state *U,
  const hyperbolic_ideal_mhd_3d_parameters *P)
{
  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_z_right_fluctuation(C, C, U, U, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_x_fluctuations_valid(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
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

  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_x_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_x_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_y_fluctuations_valid(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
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

  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_y_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_y_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
hyperbolic_ideal_mhd_3d_lax_friedrichs_z_fluctuations_valid(const hyperbolic_ideal_mhd_3d_coordinates *C_L, const hyperbolic_ideal_mhd_3d_coordinates *C_R,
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

  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation left_fluctuation;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_z_left_fluctuation(C_L, C_R, U_L, U_R, P, &left_fluctuation);

  hyperbolic_ideal_mhd_3d_lax_friedrichs_fluctuation right_fluctuation;
  hyperbolic_ideal_mhd_3d_lax_friedrichs_z_right_fluctuation(C_L, C_R, U_L, U_R, P, &right_fluctuation);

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
  double chi = P->chi;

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
  double chi = P->chi;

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
  double chi = P->chi;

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
  double chi = P->chi;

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
  double chi = P->chi;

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
  double chi = P->chi;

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

int
main(int argc, char *argv[])
{
  // Insert simulation drivers here.
  
  return 0;
}
                