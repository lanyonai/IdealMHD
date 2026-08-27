
#lang racket

(define hyperbolic-ideal-mhd-3d
  (hash
   'name "hyperbolic-ideal-mhd-3d"
   'coordinates (list `x `y `z)
   'state (list `rho `momx `momy `momz `Bx `By `Bz `energy `psi)
   'state-assumptions (list `(> rho 0.0) `(> energy 0.0))
   'parameters (list `gas_gamma `chi)
   'parameters-assumptions (list `(> gas_gamma 1.0) `(>= chi 0.0) `(<= chi 1.0))
   'fluxes (let ([p `(* (- gas_gamma 1.0) (- energy (+ (* 0.5 (+ (/ (* momx momx) rho) (/ (* momy momy) rho) (/ (* momz momz) rho)))
                                                       (* 0.5 (+ (* Bx Bx) (* By By) (* Bz Bz))))))])
             (let ([pstar `(+ ,p (* 0.5 (+ (* Bx Bx) (* By By) (* Bz Bz))))])
                 (list
                  (list `momx
                        `(- (+ (/ (* momx momx) rho) ,pstar) (* Bx Bx))
                        `(- (/ (* momx momy) rho) (* Bx By))
                        `(- (/ (* momx momz) rho) (* Bx Bz))
                        `psi
                        `(- (* By (/ momx rho)) (* Bx (/ momy rho)))
                        `(- (* Bz (/ momx rho)) (* Bx (/ momz rho)))
                        `(- (* (+ energy ,pstar) (/ momx rho)) (* Bx (+ (* Bx (/ momx rho)) (* By (/ momy rho)) (* Bz (/ momz rho)))))
                        `(* (* chi chi) Bx))
                  (list `momy
                        `(- (/ (* momy momx) rho) (* By Bx))
                        `(- (+ (/ (* momy momy) rho) ,pstar) (* By By))
                        `(- (/ (* momy momz) rho) (* By Bz))
                        `(- (* Bx (/ momy rho)) (* By (/ momx rho)))
                        `psi
                        `(- (* Bz (/ momy rho)) (* By (/ momz rho)))
                        `(- (* (+ energy ,pstar) (/ momy rho)) (* By (+ (* Bx (/ momx rho)) (* By (/ momy rho)) (* Bz (/ momz rho)))))
                        `(* (* chi chi) By))
                  (list `momz
                        `(- (/ (* momz momx) rho) (* Bz Bx))
                        `(- (/ (* momz momy) rho) (* Bz By))
                        `(- (+ (/ (* momz momz) rho) ,pstar) (* Bz Bz))
                        `(- (* Bx (/ momz rho)) (* Bz (/ momx rho)))
                        `(- (* By (/ momz rho)) (* Bz (/ momy rho)))
                        `psi
                        `(- (* (+ energy ,pstar) (/ momz rho)) (* Bz (+ (* Bx (/ momx rho)) (* By (/ momy rho)) (* Bz (/ momz rho)))))
                        `(* (* chi chi) Bz)))
               )
             )
   'wavespeeds (let ([p `(* (- gas_gamma 1.0) (- energy (+ (* 0.5 (+ (/ (* momx momx) rho) (/ (* momy momy) rho) (/ (* momz momz) rho)))
                                                           (* 0.5 (+ (* Bx Bx) (* By By) (* Bz Bz))))))]
                     [vAx `(- (/ momx rho) (/ (sqrt (+ (* Bx Bx) (* By By) (* Bz Bz))) (sqrt rho)))]
                     [vAy `(- (/ momy rho) (/ (sqrt (+ (* Bx Bx) (* By By) (* Bz Bz))) (sqrt rho)))]
                     [vAz `(- (/ momz rho) (/ (sqrt (+ (* Bx Bx) (* By By) (* Bz Bz))) (sqrt rho)))])
                 (let ([cs `(sqrt (/ (* gas_gamma ,p) rho))])
                   (list
                    (list `(- chi)
                          `(- (/ momx rho) (sqrt (* 0.5 (+ (* ,vAx ,vAx) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vAx ,vAx) (* ,cs ,cs)) (+ (* ,vAx ,vAx) (* ,cs ,cs))) (* 4.0 ,vAx ,vAx ,cs ,cs)))))))
                          `(- (/ momx rho) (sqrt (* 0.5 (- (+ (* ,vAx ,vAx) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vAx ,vAx) (* ,cs ,cs)) (+ (* ,vAx ,vAx) (* ,cs ,cs))) (* 4.0 ,vAx ,vAx ,cs ,cs)))))))
                          `(- (/ momx rho) ,vAx)
                          `(/ momx rho)
                          `(+ (/ momx rho) ,vAx)
                          `(+ (/ momx rho) (sqrt (* 0.5 (- (+ (* ,vAx ,vAx) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vAx ,vAx) (* ,cs ,cs)) (+ (* ,vAx ,vAx) (* ,cs ,cs))) (* 4.0 ,vAx ,vAx ,cs ,cs)))))))
                          `(+ (/ momx rho) (sqrt (* 0.5 (+ (* ,vAx ,vAx) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vAx ,vAx) (* ,cs ,cs)) (+ (* ,vAx ,vAx) (* ,cs ,cs))) (* 4.0 ,vAx ,vAx ,cs ,cs)))))))
                          `chi)
                    (list `(- chi)
                          `(- (/ momy rho) (sqrt (* 0.5 (+ (* ,vAy ,vAy) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vAy ,vAy) (* ,cs ,cs)) (+ (* ,vAy ,vAy) (* ,cs ,cs))) (* 4.0 ,vAy ,vAy ,cs ,cs)))))))
                          `(- (/ momy rho) (sqrt (* 0.5 (- (+ (* ,vAy ,vAy) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vAy ,vAy) (* ,cs ,cs)) (+ (* ,vAy ,vAy) (* ,cs ,cs))) (* 4.0 ,vAy ,vAy ,cs ,cs)))))))
                          `(- (/ momy rho) ,vAy)
                          `(/ momy rho)
                          `(+ (/ momy rho) ,vAy)
                          `(+ (/ momy rho) (sqrt (* 0.5 (- (+ (* ,vAy ,vAy) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vAy ,vAy) (* ,cs ,cs)) (+ (* ,vAy ,vAy) (* ,cs ,cs))) (* 4.0 ,vAy ,vAy ,cs ,cs)))))))
                          `(+ (/ momy rho) (sqrt (* 0.5 (+ (* ,vAy ,vAy) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vAy ,vAy) (* ,cs ,cs)) (+ (* ,vAy ,vAy) (* ,cs ,cs))) (* 4.0 ,vAy ,vAy ,cs ,cs)))))))
                          `chi)
                    (list `(- chi)
                          `(- (/ momz rho) (sqrt (* 0.5 (+ (* ,vAz ,vAz) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vAz ,vAz) (* ,cs ,cs)) (+ (* ,vAz ,vAz) (* ,cs ,cs))) (* 4.0 ,vAz ,vAz ,cs ,cs)))))))
                          `(- (/ momz rho) (sqrt (* 0.5 (- (+ (* ,vAz ,vAz) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vAz ,vAz) (* ,cs ,cs)) (+ (* ,vAz ,vAz) (* ,cs ,cs))) (* 4.0 ,vAz ,vAz ,cs ,cs)))))))
                          `(- (/ momz rho) ,vAz)
                          `(/ momz rho)
                          `(+ (/ momz rho) ,vAz)
                          `(+ (/ momz rho) (sqrt (* 0.5 (- (+ (* ,vAz ,vAz) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vAz ,vAz) (* ,cs ,cs)) (+ (* ,vAz ,vAz) (* ,cs ,cs))) (* 4.0 ,vAz ,vAz ,cs ,cs)))))))
                          `(+ (/ momz rho) (sqrt (* 0.5 (+ (* ,vAz ,vAz) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vAz ,vAz) (* ,cs ,cs)) (+ (* ,vAz ,vAz) (* ,cs ,cs))) (* 4.0 ,vAz ,vAz ,cs ,cs)))))))
                          `chi)
                    )
                   )
                 )
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
   )
  )

(define lax-friedrichs-3d
  (hash
   'name "lax-friedrichs"
   'waves (list
           (let ([p_L `(* (- gas_gamma 1.0) (- energy_L (+ (* 0.5 (+ (/ (* momx_L momx_L) rho_L) (/ (* momy_L momy_L) rho_L) (/ (* momz_L momz_L) rho_L)))
                                                           (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))))]
                 [p_R `(* (- gas_gamma 1.0) (- energy_R (+ (* 0.5 (+ (/ (* momx_R momx_R) rho_R) (/ (* momy_R momy_R) rho_R) (/ (* momz_R momz_R) rho_R)))
                                                           (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))))]
                 [vA_L `(- (/ momx_L rho_L) (/ (sqrt (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))) (sqrt rho_L)))]
                 [vA_R `(- (/ momx_R rho_R) (/ (sqrt (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))) (sqrt rho_R)))])
             (let ([pstar_L `(+ ,p_L (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))]
                   [pstar_R `(+ ,p_R (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))]
                   [cs_L `(sqrt (/ (* gas_gamma ,p_L) rho_L))]
                   [cs_R `(sqrt (/ (* gas_gamma ,p_R) rho_R))])
               (let ([flux_rho_L `momx_L]
                     [flux_rho_R `momx_R]
                     [flux_momx_L `(- (+ (/ (* momx_L momx_L) rho_L) ,pstar_L) (* Bx_L Bx_L))]
                     [flux_momx_R `(- (+ (/ (* momx_R momx_R) rho_R) ,pstar_R) (* Bx_R Bx_R))]
                     [flux_momy_L `(- (/ (* momx_L momy_L) rho_L) (* Bx_L By_L))]
                     [flux_momy_R `(- (/ (* momx_R momy_R) rho_R) (* Bx_R By_R))]
                     [flux_momz_L `(- (/ (* momx_L momz_L) rho_L) (* Bx_L Bz_L))]
                     [flux_momz_R `(- (/ (* momx_R momz_R) rho_R) (* Bx_R Bz_R))]
                     [flux_Bx_L `psi_L]
                     [flux_Bx_R `psi_R]
                     [flux_By_L `(- (* By_L (/ momx_L rho_L)) (* Bx_L (/ momy_L rho_L)))]
                     [flux_By_R `(- (* By_R (/ momx_R rho_R)) (* Bx_R (/ momy_R rho_R)))]
                     [flux_Bz_L `(- (* Bz_L (/ momx_L rho_L)) (* Bx_L (/ momz_L rho_L)))]
                     [flux_Bz_R `(- (* Bz_R (/ momx_R rho_R)) (* Bx_R (/ momz_R rho_R)))]
                     [flux_energy_L `(- (* (+ energy_L ,pstar_L) (/ momx_L rho_L)) (* Bx_L (+ (* Bx_L (/ momx_L rho_L)) (* By_L (/ momy_L rho_L)) (* Bz_L (/ momz_L rho_L)))))]
                     [flux_energy_R `(- (* (+ energy_R ,pstar_R) (/ momx_R rho_R)) (* Bx_R (+ (* Bx_R (/ momx_R rho_R)) (* By_R (/ momy_R rho_R)) (* Bz_R (/ momz_R rho_R)))))]
                     [flux_psi_L `(* (* chi chi) Bx_L)]
                     [flux_psi_R `(* (* chi chi) Bx_R)]
                     [amax `(max (max (abs (- (/ momx_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                               (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                           (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vA_L ,vA_L ,cs_L ,cs_L))))))))
                                      (abs (+ (/ momx_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                               (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                           (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vA_L ,vA_L ,cs_L ,cs_L)))))))))
                                 (max (abs (- (/ momx_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                               (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                           (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vA_R ,vA_R ,cs_R ,cs_R))))))))
                                      (abs (+ (/ momx_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                               (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                           (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vA_R ,vA_R ,cs_R ,cs_R))))))))))]
                     )
                 (list
                  (list `(* 0.5 (- (- rho_R rho_L) (/ (- ,flux_rho_R ,flux_rho_L) ,amax)))
                        `(* 0.5 (- (- momx_R momx_L) (/ (- ,flux_momx_R ,flux_momx_L) ,amax)))
                        `(* 0.5 (- (- momy_R momy_L) (/ (- ,flux_momy_R ,flux_momy_L) ,amax)))
                        `(* 0.5 (- (- momz_R momz_L) (/ (- ,flux_momz_R ,flux_momz_L) ,amax)))
                        `(* 0.5 (- (- Bx_R Bx_L) (/ (- ,flux_Bx_R ,flux_Bx_L) ,amax)))
                        `(* 0.5 (- (- By_R By_L) (/ (- ,flux_By_R ,flux_By_L) ,amax)))
                        `(* 0.5 (- (- Bz_R Bz_L) (/ (- ,flux_Bz_R ,flux_Bz_L) ,amax)))
                        `(* 0.5 (- (- energy_R energy_L) (/ (- ,flux_energy_R ,flux_energy_L) ,amax)))
                        `(* 0.5 (- (- psi_R psi_L) (/ (- ,flux_psi_R ,flux_psi_L) ,amax))))
                  (list `(* 0.5 (+ (- rho_R rho_L) (/ (- ,flux_rho_R ,flux_rho_L) ,amax)))
                        `(* 0.5 (+ (- momx_R momx_L) (/ (- ,flux_momx_R ,flux_momx_L) ,amax)))
                        `(* 0.5 (+ (- momy_R momy_L) (/ (- ,flux_momy_R ,flux_momy_L) ,amax)))
                        `(* 0.5 (+ (- momz_R momz_L) (/ (- ,flux_momz_R ,flux_momz_L) ,amax)))
                        `(* 0.5 (+ (- Bx_R Bx_L) (/ (- ,flux_Bx_R ,flux_Bx_L) ,amax)))
                        `(* 0.5 (+ (- By_R By_L) (/ (- ,flux_By_R ,flux_By_L) ,amax)))
                        `(* 0.5 (+ (- Bz_R Bz_L) (/ (- ,flux_Bz_R ,flux_Bz_L) ,amax)))
                        `(* 0.5 (+ (- energy_R energy_L) (/ (- ,flux_energy_R ,flux_energy_L) ,amax)))
                        `(* 0.5 (+ (- psi_R psi_L) (/ (- ,flux_psi_R ,flux_psi_L) ,amax))))
                  )
                 )
               )
             )
           (let ([p_L `(* (- gas_gamma 1.0) (- energy_L (+ (* 0.5 (+ (/ (* momx_L momx_L) rho_L) (/ (* momy_L momy_L) rho_L) (/ (* momz_L momz_L) rho_L)))
                                                           (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))))]
                 [p_R `(* (- gas_gamma 1.0) (- energy_R (+ (* 0.5 (+ (/ (* momx_R momx_R) rho_R) (/ (* momy_R momy_R) rho_R) (/ (* momz_R momz_R) rho_R)))
                                                           (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))))]
                 [vA_L `(- (/ momy_L rho_L) (/ (sqrt (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))) (sqrt rho_L)))]
                 [vA_R `(- (/ momy_R rho_R) (/ (sqrt (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))) (sqrt rho_R)))])
             (let ([pstar_L `(+ ,p_L (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))]
                   [pstar_R `(+ ,p_R (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))]
                   [cs_L `(sqrt (/ (* gas_gamma ,p_L) rho_L))]
                   [cs_R `(sqrt (/ (* gas_gamma ,p_R) rho_R))])
               (let ([flux_rho_L `momy_L]
                     [flux_rho_R `momy_R]
                     [flux_momx_L `(- (/ (* momy_L momx_L) rho_L) (* By_L Bx_L))]
                     [flux_momx_R `(- (/ (* momy_R momx_R) rho_R) (* By_R Bx_R))]
                     [flux_momy_L `(- (+ (/ (* momy_L momy_L) rho_L) ,pstar_L) (* By_L By_L))]
                     [flux_momy_R `(- (+ (/ (* momy_R momy_R) rho_R) ,pstar_R) (* By_R By_R))]
                     [flux_momz_L `(- (/ (* momy_L momz_L) rho_L) (* By_L Bz_L))]
                     [flux_momz_R `(- (/ (* momy_R momz_R) rho_R) (* By_R Bz_R))]
                     [flux_Bx_L `(- (* Bx_L (/ momy_L rho_L)) (* By_L (/ momx_L rho_L)))]
                     [flux_Bx_R `(- (* Bx_R (/ momy_R rho_R)) (* By_R (/ momx_R rho_R)))]
                     [flux_By_L `psi_L]
                     [flux_By_R `psi_R]
                     [flux_Bz_L `(- (* Bz_L (/ momy_L rho_L)) (* By_L (/ momz_L rho_L)))]
                     [flux_Bz_R `(- (* Bz_R (/ momy_R rho_R)) (* By_R (/ momz_R rho_R)))]
                     [flux_energy_L `(- (* (+ energy_L ,pstar_L) (/ momy_L rho_L)) (* By_L (+ (* Bx_L (/ momx_L rho_L)) (* By_L (/ momy_L rho_L)) (* Bz_L (/ momz_L rho_L)))))]
                     [flux_energy_R `(- (* (+ energy_R ,pstar_R) (/ momy_R rho_R)) (* By_R (+ (* Bx_R (/ momx_R rho_R)) (* By_R (/ momy_R rho_R)) (* Bz_R (/ momz_R rho_R)))))]
                     [flux_psi_L `(* (* chi chi) By_L)]
                     [flux_psi_R `(* (* chi chi) By_R)]
                     [amax `(max (max (abs (- (/ momy_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                               (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                           (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vA_L ,vA_L ,cs_L ,cs_L))))))))
                                      (abs (+ (/ momy_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                               (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                           (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vA_L ,vA_L ,cs_L ,cs_L)))))))))
                                 (max (abs (- (/ momy_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                               (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                           (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vA_R ,vA_R ,cs_R ,cs_R))))))))
                                      (abs (+ (/ momy_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                               (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                           (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vA_R ,vA_R ,cs_R ,cs_R))))))))))]
                     )
                 (list
                  (list `(* 0.5 (- (- rho_R rho_L) (/ (- ,flux_rho_R ,flux_rho_L) ,amax)))
                        `(* 0.5 (- (- momx_R momx_L) (/ (- ,flux_momx_R ,flux_momx_L) ,amax)))
                        `(* 0.5 (- (- momy_R momy_L) (/ (- ,flux_momy_R ,flux_momy_L) ,amax)))
                        `(* 0.5 (- (- momz_R momz_L) (/ (- ,flux_momz_R ,flux_momz_L) ,amax)))
                        `(* 0.5 (- (- Bx_R Bx_L) (/ (- ,flux_Bx_R ,flux_Bx_L) ,amax)))
                        `(* 0.5 (- (- By_R By_L) (/ (- ,flux_By_R ,flux_By_L) ,amax)))
                        `(* 0.5 (- (- Bz_R Bz_L) (/ (- ,flux_Bz_R ,flux_Bz_L) ,amax)))
                        `(* 0.5 (- (- energy_R energy_L) (/ (- ,flux_energy_R ,flux_energy_L) ,amax)))
                        `(* 0.5 (- (- psi_R psi_L) (/ (- ,flux_psi_R ,flux_psi_L) ,amax))))
                  (list `(* 0.5 (+ (- rho_R rho_L) (/ (- ,flux_rho_R ,flux_rho_L) ,amax)))
                        `(* 0.5 (+ (- momx_R momx_L) (/ (- ,flux_momx_R ,flux_momx_L) ,amax)))
                        `(* 0.5 (+ (- momy_R momy_L) (/ (- ,flux_momy_R ,flux_momy_L) ,amax)))
                        `(* 0.5 (+ (- momz_R momz_L) (/ (- ,flux_momz_R ,flux_momz_L) ,amax)))
                        `(* 0.5 (+ (- Bx_R Bx_L) (/ (- ,flux_Bx_R ,flux_Bx_L) ,amax)))
                        `(* 0.5 (+ (- By_R By_L) (/ (- ,flux_By_R ,flux_By_L) ,amax)))
                        `(* 0.5 (+ (- Bz_R Bz_L) (/ (- ,flux_Bz_R ,flux_Bz_L) ,amax)))
                        `(* 0.5 (+ (- energy_R energy_L) (/ (- ,flux_energy_R ,flux_energy_L) ,amax)))
                        `(* 0.5 (+ (- psi_R psi_L) (/ (- ,flux_psi_R ,flux_psi_L) ,amax))))
                  )
                 )
               )
             )
           (let ([p_L `(* (- gas_gamma 1.0) (- energy_L (+ (* 0.5 (+ (/ (* momx_L momx_L) rho_L) (/ (* momy_L momy_L) rho_L) (/ (* momz_L momz_L) rho_L)))
                                                           (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))))]
                 [p_R `(* (- gas_gamma 1.0) (- energy_R (+ (* 0.5 (+ (/ (* momx_R momx_R) rho_R) (/ (* momy_R momy_R) rho_R) (/ (* momz_R momz_R) rho_R)))
                                                           (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))))]
                 [vA_L `(- (/ momz_L rho_L) (/ (sqrt (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))) (sqrt rho_L)))]
                 [vA_R `(- (/ momz_R rho_R) (/ (sqrt (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))) (sqrt rho_R)))])
             (let ([pstar_L `(+ ,p_L (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))]
                   [pstar_R `(+ ,p_R (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))]
                   [cs_L `(sqrt (/ (* gas_gamma ,p_L) rho_L))]
                   [cs_R `(sqrt (/ (* gas_gamma ,p_R) rho_R))])
               (let ([flux_rho_L `momz_L]
                     [flux_rho_R `momz_R]
                     [flux_momx_L `(- (/ (* momz_L momx_L) rho_L) (* Bz_L Bx_L))]
                     [flux_momx_R `(- (/ (* momz_R momx_R) rho_R) (* Bz_R Bx_R))]
                     [flux_momy_L `(- (/ (* momz_L momy_L) rho_L) (* Bz_L By_L))]
                     [flux_momy_R `(- (/ (* momz_R momy_R) rho_R) (* Bz_R By_R))]
                     [flux_momz_L `(- (+ (/ (* momz_L momz_L) rho_L) ,pstar_L) (* Bz_L Bz_L))]
                     [flux_momz_R `(- (+ (/ (* momz_R momz_R) rho_R) ,pstar_R) (* Bz_R Bz_R))]
                     [flux_Bx_L `(- (* Bx_L (/ momz_L rho_L)) (* Bz_L (/ momx_L rho_L)))]
                     [flux_Bx_R `(- (* Bx_R (/ momz_R rho_R)) (* Bz_R (/ momx_R rho_R)))]
                     [flux_By_L `(- (* By_L (/ momz_L rho_L)) (* Bz_L (/ momy_L rho_L)))]
                     [flux_By_R `(- (* By_R (/ momz_R rho_R)) (* Bz_R (/ momy_R rho_R)))]
                     [flux_Bz_L `psi_L]
                     [flux_Bz_R `psi_R]
                     [flux_energy_L `(- (* (+ energy_L ,pstar_L) (/ momz_L rho_L)) (* Bz_L (+ (* Bx_L (/ momx_L rho_L)) (* By_L (/ momy_L rho_L)) (* Bz_L (/ momz_L rho_L)))))]
                     [flux_energy_R `(- (* (+ energy_R ,pstar_R) (/ momz_R rho_R)) (* Bz_R (+ (* Bx_R (/ momx_R rho_R)) (* By_R (/ momy_R rho_R)) (* Bz_R (/ momz_R rho_R)))))]
                     [flux_psi_L `(* (* chi chi) Bz_L)]
                     [flux_psi_R `(* (* chi chi) Bz_R)]
                     [amax `(max (max (abs (- (/ momz_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                               (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                           (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vA_L ,vA_L ,cs_L ,cs_L))))))))
                                      (abs (+ (/ momz_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                               (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                           (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vA_L ,vA_L ,cs_L ,cs_L)))))))))
                                 (max (abs (- (/ momz_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                               (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                           (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vA_R ,vA_R ,cs_R ,cs_R))))))))
                                      (abs (+ (/ momz_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                               (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                           (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vA_R ,vA_R ,cs_R ,cs_R))))))))))]
                     )
                 (list
                  (list `(* 0.5 (- (- rho_R rho_L) (/ (- ,flux_rho_R ,flux_rho_L) ,amax)))
                        `(* 0.5 (- (- momx_R momx_L) (/ (- ,flux_momx_R ,flux_momx_L) ,amax)))
                        `(* 0.5 (- (- momy_R momy_L) (/ (- ,flux_momy_R ,flux_momy_L) ,amax)))
                        `(* 0.5 (- (- momz_R momz_L) (/ (- ,flux_momz_R ,flux_momz_L) ,amax)))
                        `(* 0.5 (- (- Bx_R Bx_L) (/ (- ,flux_Bx_R ,flux_Bx_L) ,amax)))
                        `(* 0.5 (- (- By_R By_L) (/ (- ,flux_By_R ,flux_By_L) ,amax)))
                        `(* 0.5 (- (- Bz_R Bz_L) (/ (- ,flux_Bz_R ,flux_Bz_L) ,amax)))
                        `(* 0.5 (- (- energy_R energy_L) (/ (- ,flux_energy_R ,flux_energy_L) ,amax)))
                        `(* 0.5 (- (- psi_R psi_L) (/ (- ,flux_psi_R ,flux_psi_L) ,amax))))
                  (list `(* 0.5 (+ (- rho_R rho_L) (/ (- ,flux_rho_R ,flux_rho_L) ,amax)))
                        `(* 0.5 (+ (- momx_R momx_L) (/ (- ,flux_momx_R ,flux_momx_L) ,amax)))
                        `(* 0.5 (+ (- momy_R momy_L) (/ (- ,flux_momy_R ,flux_momy_L) ,amax)))
                        `(* 0.5 (+ (- momz_R momz_L) (/ (- ,flux_momz_R ,flux_momz_L) ,amax)))
                        `(* 0.5 (+ (- Bx_R Bx_L) (/ (- ,flux_Bx_R ,flux_Bx_L) ,amax)))
                        `(* 0.5 (+ (- By_R By_L) (/ (- ,flux_By_R ,flux_By_L) ,amax)))
                        `(* 0.5 (+ (- Bz_R Bz_L) (/ (- ,flux_Bz_R ,flux_Bz_L) ,amax)))
                        `(* 0.5 (+ (- energy_R energy_L) (/ (- ,flux_energy_R ,flux_energy_L) ,amax)))
                        `(* 0.5 (+ (- psi_R psi_L) (/ (- ,flux_psi_R ,flux_psi_L) ,amax))))
                  )
                 )
               )
             )
           )
   'speeds (list
            (let ([p_L `(* (- gas_gamma 1.0) (- energy_L (+ (* 0.5 (+ (/ (* momx_L momx_L) rho_L) (/ (* momy_L momy_L) rho_L) (/ (* momz_L momz_L) rho_L)))
                                                            (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))))]
                  [p_R `(* (- gas_gamma 1.0) (- energy_R (+ (* 0.5 (+ (/ (* momx_R momx_R) rho_R) (/ (* momy_R momy_R) rho_R) (/ (* momz_R momz_R) rho_R)))
                                                            (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))))]
                  [vA_L `(- (/ momx_L rho_L) (/ (sqrt (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))) (sqrt rho_L)))]
                  [vA_R `(- (/ momx_R rho_R) (/ (sqrt (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))) (sqrt rho_R)))])
              (let ([cs_L `(sqrt (/ (* gas_gamma ,p_L) rho_L))]
                    [cs_R `(sqrt (/ (* gas_gamma ,p_R) rho_R))])
                (let ([amax `(max (max (abs (- (/ momx_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                                (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                            (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vA_L ,vA_L ,cs_L ,cs_L))))))))
                                       (abs (+ (/ momx_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                                (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                            (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vA_L ,vA_L ,cs_L ,cs_L)))))))))
                                  (max (abs (- (/ momx_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                                (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                            (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vA_R ,vA_R ,cs_R ,cs_R))))))))
                                       (abs (+ (/ momx_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                                (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                            (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vA_R ,vA_R ,cs_R ,cs_R))))))))))])
                  (list `(- ,amax) amax))))
            (let ([p_L `(* (- gas_gamma 1.0) (- energy_L (+ (* 0.5 (+ (/ (* momx_L momx_L) rho_L) (/ (* momy_L momy_L) rho_L) (/ (* momz_L momz_L) rho_L)))
                                                            (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))))]
                  [p_R `(* (- gas_gamma 1.0) (- energy_R (+ (* 0.5 (+ (/ (* momx_R momx_R) rho_R) (/ (* momy_R momy_R) rho_R) (/ (* momz_R momz_R) rho_R)))
                                                            (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))))]
                  [vA_L `(- (/ momy_L rho_L) (/ (sqrt (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))) (sqrt rho_L)))]
                  [vA_R `(- (/ momy_R rho_R) (/ (sqrt (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))) (sqrt rho_R)))])
              (let ([cs_L `(sqrt (/ (* gas_gamma ,p_L) rho_L))]
                    [cs_R `(sqrt (/ (* gas_gamma ,p_R) rho_R))])
                (let ([amax `(max (max (abs (- (/ momy_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                                (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                            (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vA_L ,vA_L ,cs_L ,cs_L))))))))
                                       (abs (+ (/ momy_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                                (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                            (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vA_L ,vA_L ,cs_L ,cs_L)))))))))
                                  (max (abs (- (/ momy_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                                (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                            (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vA_R ,vA_R ,cs_R ,cs_R))))))))
                                       (abs (+ (/ momy_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                                (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                            (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vA_R ,vA_R ,cs_R ,cs_R))))))))))])
                  (list `(- ,amax) amax))))
            (let ([p_L `(* (- gas_gamma 1.0) (- energy_L (+ (* 0.5 (+ (/ (* momx_L momx_L) rho_L) (/ (* momy_L momy_L) rho_L) (/ (* momz_L momz_L) rho_L)))
                                                            (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))))]
                  [p_R `(* (- gas_gamma 1.0) (- energy_R (+ (* 0.5 (+ (/ (* momx_R momx_R) rho_R) (/ (* momy_R momy_R) rho_R) (/ (* momz_R momz_R) rho_R)))
                                                            (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))))]
                  [vA_L `(- (/ momz_L rho_L) (/ (sqrt (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))) (sqrt rho_L)))]
                  [vA_R `(- (/ momz_R rho_R) (/ (sqrt (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))) (sqrt rho_R)))])
              (let ([cs_L `(sqrt (/ (* gas_gamma ,p_L) rho_L))]
                    [cs_R `(sqrt (/ (* gas_gamma ,p_R) rho_R))])
                (let ([amax `(max (max (abs (- (/ momz_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                                (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                            (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vA_L ,vA_L ,cs_L ,cs_L))))))))
                                       (abs (+ (/ momz_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                                (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                            (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vA_L ,vA_L ,cs_L ,cs_L)))))))))
                                  (max (abs (- (/ momz_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                                (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                            (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vA_R ,vA_R ,cs_R ,cs_R))))))))
                                       (abs (+ (/ momz_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                                (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                            (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vA_R ,vA_R ,cs_R ,cs_R))))))))))])
                  (list `(- ,amax) amax))))
            )
   )
  )

(define minmod-3d
  (hash
   'name "minmod"
   'order 2
   'left-reconstruction (list
                         (let ([minmod_rho `(+ (max 0.0 (min (- rho rho_L) (- rho_R rho))) (min 0.0 (max (- rho rho_L) (- rho_R rho))))]
                               [minmod_momx `(+ (max 0.0 (min (- momx momx_L) (- momx_R momx))) (min 0.0 (max (- momx momx_L) (- momx_R momx))))]
                               [minmod_momy `(+ (max 0.0 (min (- momy momy_L) (- momy_R momy))) (min 0.0 (max (- momy momy_L) (- momy_R momy))))]
                               [minmod_momz `(+ (max 0.0 (min (- momz momz_L) (- momz_R momz))) (min 0.0 (max (- momz momz_L) (- momz_R momz))))]
                               [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                               [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                               [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                               [minmod_energy `(+ (max 0.0 (min (- energy energy_L) (- energy_R energy))) (min 0.0 (max (- energy energy_L) (- energy_R energy))))]
                               [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))])
                           (list `(- rho (* 0.5 ,minmod_rho))
                                 `(- momx (* 0.5 ,minmod_momx))
                                 `(- momy (* 0.5 ,minmod_momy))
                                 `(- momz (* 0.5 ,minmod_momz))
                                 `(- Bx (* 0.5 ,minmod_Bx))
                                 `(- By (* 0.5 ,minmod_By))
                                 `(- Bz (* 0.5 ,minmod_Bz))
                                 `(- energy (* 0.5 ,minmod_energy))
                                 `(- psi (* 0.5 ,minmod_psi))))
                         (let ([minmod_rho `(+ (max 0.0 (min (- rho rho_L) (- rho_R rho))) (min 0.0 (max (- rho rho_L) (- rho_R rho))))]
                               [minmod_momx `(+ (max 0.0 (min (- momx momx_L) (- momx_R momx))) (min 0.0 (max (- momx momx_L) (- momx_R momx))))]
                               [minmod_momy `(+ (max 0.0 (min (- momy momy_L) (- momy_R momy))) (min 0.0 (max (- momy momy_L) (- momy_R momy))))]
                               [minmod_momz `(+ (max 0.0 (min (- momz momz_L) (- momz_R momz))) (min 0.0 (max (- momz momz_L) (- momz_R momz))))]
                               [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                               [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                               [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                               [minmod_energy `(+ (max 0.0 (min (- energy energy_L) (- energy_R energy))) (min 0.0 (max (- energy energy_L) (- energy_R energy))))]
                               [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))])
                           (list `(- rho (* 0.5 ,minmod_rho))
                                 `(- momx (* 0.5 ,minmod_momx))
                                 `(- momy (* 0.5 ,minmod_momy))
                                 `(- momz (* 0.5 ,minmod_momz))
                                 `(- Bx (* 0.5 ,minmod_Bx))
                                 `(- By (* 0.5 ,minmod_By))
                                 `(- Bz (* 0.5 ,minmod_Bz))
                                 `(- energy (* 0.5 ,minmod_energy))
                                 `(- psi (* 0.5 ,minmod_psi))))
                         (let ([minmod_rho `(+ (max 0.0 (min (- rho rho_L) (- rho_R rho))) (min 0.0 (max (- rho rho_L) (- rho_R rho))))]
                               [minmod_momx `(+ (max 0.0 (min (- momx momx_L) (- momx_R momx))) (min 0.0 (max (- momx momx_L) (- momx_R momx))))]
                               [minmod_momy `(+ (max 0.0 (min (- momy momy_L) (- momy_R momy))) (min 0.0 (max (- momy momy_L) (- momy_R momy))))]
                               [minmod_momz `(+ (max 0.0 (min (- momz momz_L) (- momz_R momz))) (min 0.0 (max (- momz momz_L) (- momz_R momz))))]
                               [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                               [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                               [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                               [minmod_energy `(+ (max 0.0 (min (- energy energy_L) (- energy_R energy))) (min 0.0 (max (- energy energy_L) (- energy_R energy))))]
                               [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))])
                           (list `(- rho (* 0.5 ,minmod_rho))
                                 `(- momx (* 0.5 ,minmod_momx))
                                 `(- momy (* 0.5 ,minmod_momy))
                                 `(- momz (* 0.5 ,minmod_momz))
                                 `(- Bx (* 0.5 ,minmod_Bx))
                                 `(- By (* 0.5 ,minmod_By))
                                 `(- Bz (* 0.5 ,minmod_Bz))
                                 `(- energy (* 0.5 ,minmod_energy))
                                 `(- psi (* 0.5 ,minmod_psi)))))
   'right-reconstruction (list
                          (let ([minmod_rho `(+ (max 0.0 (min (- rho rho_L) (- rho_R rho))) (min 0.0 (max (- rho rho_L) (- rho_R rho))))]
                                [minmod_momx `(+ (max 0.0 (min (- momx momx_L) (- momx_R momx))) (min 0.0 (max (- momx momx_L) (- momx_R momx))))]
                                [minmod_momy `(+ (max 0.0 (min (- momy momy_L) (- momy_R momy))) (min 0.0 (max (- momy momy_L) (- momy_R momy))))]
                                [minmod_momz `(+ (max 0.0 (min (- momz momz_L) (- momz_R momz))) (min 0.0 (max (- momz momz_L) (- momz_R momz))))]
                                [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                                [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                                [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                                [minmod_energy `(+ (max 0.0 (min (- energy energy_L) (- energy_R energy))) (min 0.0 (max (- energy energy_L) (- energy_R energy))))]
                                [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))])
                            (list `(+ rho (* 0.5 ,minmod_rho))
                                  `(+ momx (* 0.5 ,minmod_momx))
                                  `(+ momy (* 0.5 ,minmod_momy))
                                  `(+ momz (* 0.5 ,minmod_momz))
                                  `(+ Bx (* 0.5 ,minmod_Bx))
                                  `(+ By (* 0.5 ,minmod_By))
                                  `(+ Bz (* 0.5 ,minmod_Bz))
                                  `(+ energy (* 0.5 ,minmod_energy))
                                  `(+ psi (* 0.5 ,minmod_psi))))
                          (let ([minmod_rho `(+ (max 0.0 (min (- rho rho_L) (- rho_R rho))) (min 0.0 (max (- rho rho_L) (- rho_R rho))))]
                                [minmod_momx `(+ (max 0.0 (min (- momx momx_L) (- momx_R momx))) (min 0.0 (max (- momx momx_L) (- momx_R momx))))]
                                [minmod_momy `(+ (max 0.0 (min (- momy momy_L) (- momy_R momy))) (min 0.0 (max (- momy momy_L) (- momy_R momy))))]
                                [minmod_momz `(+ (max 0.0 (min (- momz momz_L) (- momz_R momz))) (min 0.0 (max (- momz momz_L) (- momz_R momz))))]
                                [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                                [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                                [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                                [minmod_energy `(+ (max 0.0 (min (- energy energy_L) (- energy_R energy))) (min 0.0 (max (- energy energy_L) (- energy_R energy))))]
                                [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))])
                            (list `(+ rho (* 0.5 ,minmod_rho))
                                  `(+ momx (* 0.5 ,minmod_momx))
                                  `(+ momy (* 0.5 ,minmod_momy))
                                  `(+ momz (* 0.5 ,minmod_momz))
                                  `(+ Bx (* 0.5 ,minmod_Bx))
                                  `(+ By (* 0.5 ,minmod_By))
                                  `(+ Bz (* 0.5 ,minmod_Bz))
                                  `(+ energy (* 0.5 ,minmod_energy))
                                  `(+ psi (* 0.5 ,minmod_psi))))
                          (let ([minmod_rho `(+ (max 0.0 (min (- rho rho_L) (- rho_R rho))) (min 0.0 (max (- rho rho_L) (- rho_R rho))))]
                                [minmod_momx `(+ (max 0.0 (min (- momx momx_L) (- momx_R momx))) (min 0.0 (max (- momx momx_L) (- momx_R momx))))]
                                [minmod_momy `(+ (max 0.0 (min (- momy momy_L) (- momy_R momy))) (min 0.0 (max (- momy momy_L) (- momy_R momy))))]
                                [minmod_momz `(+ (max 0.0 (min (- momz momz_L) (- momz_R momz))) (min 0.0 (max (- momz momz_L) (- momz_R momz))))]
                                [minmod_Bx `(+ (max 0.0 (min (- Bx Bx_L) (- Bx_R Bx))) (min 0.0 (max (- Bx Bx_L) (- Bx_R Bx))))]
                                [minmod_By `(+ (max 0.0 (min (- By By_L) (- By_R By))) (min 0.0 (max (- By By_L) (- By_R By))))]
                                [minmod_Bz `(+ (max 0.0 (min (- Bz Bz_L) (- Bz_R Bz))) (min 0.0 (max (- Bz Bz_L) (- Bz_R Bz))))]
                                [minmod_energy `(+ (max 0.0 (min (- energy energy_L) (- energy_R energy))) (min 0.0 (max (- energy energy_L) (- energy_R energy))))]
                                [minmod_psi `(+ (max 0.0 (min (- psi psi_L) (- psi_R psi))) (min 0.0 (max (- psi psi_L) (- psi_R psi))))])
                            (list `(+ rho (* 0.5 ,minmod_rho))
                                  `(+ momx (* 0.5 ,minmod_momx))
                                  `(+ momy (* 0.5 ,minmod_momy))
                                  `(+ momz (* 0.5 ,minmod_momz))
                                  `(+ Bx (* 0.5 ,minmod_Bx))
                                  `(+ By (* 0.5 ,minmod_By))
                                  `(+ Bz (* 0.5 ,minmod_Bz))
                                  `(+ energy (* 0.5 ,minmod_energy))
                                  `(+ psi (* 0.5 ,minmod_psi)))))
   )
  )
            