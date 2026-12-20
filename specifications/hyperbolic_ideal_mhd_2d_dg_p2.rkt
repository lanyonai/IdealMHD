
#lang racket

(define hyperbolic-ideal-mhd-2d
  (hash
   'name "hyperbolic-ideal-mhd-2d"
   'coordinates (list `x `y)
   'state (list `rho `momx `momy `momz `Bx `By `Bz `energy `psi)
   'state-assumptions (list `(> rho 0.0) `(> energy 0.0))
   'parameters (list `gas_gamma `ch `cp)
   'parameters-assumptions (list `(> gas_gamma 1.0) `(>= ch 0.0) `(<= ch 1.0) `(> cp 0.0))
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
                      `(* (* ch ch) Bx))
                (list `momy
                      `(- (/ (* momy momx) rho) (* By Bx))
                      `(- (+ (/ (* momy momy) rho) ,pstar) (* By By))
                      `(- (/ (* momy momz) rho) (* By Bz))
                      `(- (* Bx (/ momy rho)) (* By (/ momx rho)))
                      `psi
                      `(- (* Bz (/ momy rho)) (* By (/ momz rho)))
                      `(- (* (+ energy ,pstar) (/ momy rho)) (* By (+ (* Bx (/ momx rho)) (* By (/ momy rho)) (* Bz (/ momz rho)))))
                      `(* (* ch ch) By)))
               )
             )
   'wavespeeds (let ([p `(* (- gas_gamma 1.0) (- energy (+ (* 0.5 (+ (/ (* momx momx) rho) (/ (* momy momy) rho) (/ (* momz momz) rho)))
                                                           (* 0.5 (+ (* Bx Bx) (* By By) (* Bz Bz))))))]
                     [vA `(/ (sqrt (+ (* Bx Bx) (* By By) (* Bz Bz))) (sqrt rho))]
                     [vAx `(sqrt (/ (* Bx Bx) rho))]
                     [vAy `(sqrt (/ (* By By) rho))])
                 (let ([cs `(sqrt (/ (* gas_gamma ,p) rho))])
                   (list
                    (list `(- ch)
                          `(- (/ momx rho) (sqrt (* 0.5 (+ (* ,vA ,vA) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAx ,vAx ,cs ,cs)))))))
                          `(- (/ momx rho) (sqrt (* 0.5 (- (+ (* ,vA ,vA) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAx ,vAx ,cs ,cs)))))))
                          `(- (/ momx rho) ,vAx)
                          `(/ momx rho)
                          `(+ (/ momx rho) ,vAx)
                          `(+ (/ momx rho) (sqrt (* 0.5 (- (+ (* ,vA ,vA) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAx ,vAx ,cs ,cs)))))))
                          `(+ (/ momx rho) (sqrt (* 0.5 (+ (* ,vA ,vA) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAx ,vAx ,cs ,cs)))))))
                          `ch)
                    (list `(- ch)
                          `(- (/ momy rho) (sqrt (* 0.5 (+ (* ,vA ,vA) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAy ,vAy ,cs ,cs)))))))
                          `(- (/ momy rho) (sqrt (* 0.5 (- (+ (* ,vA ,vA) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAy ,vAy ,cs ,cs)))))))
                          `(- (/ momy rho) ,vAy)
                          `(/ momy rho)
                          `(+ (/ momy rho) ,vAy)
                          `(+ (/ momy rho) (sqrt (* 0.5 (- (+ (* ,vA ,vA) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAy ,vAy ,cs ,cs)))))))
                          `(+ (/ momy rho) (sqrt (* 0.5 (+ (* ,vA ,vA) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAy ,vAy ,cs ,cs)))))))
                          `ch)
                    )
                   )
                 )
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 `(- (* (/ (* ch ch) (* cp cp)) psi)))
   'source-speeds (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 `(- (/ (* ch ch) (* cp cp))))
   )
  )

(define hll-p2-modal-dg-2d
  (hash
   'name "hll-p2-modal-dg-2d"
   'waves (list
           (let ([p_L `(* (- gas_gamma 1.0) (- energy_L (+ (* 0.5 (+ (/ (* momx_L momx_L) rho_L) (/ (* momy_L momy_L) rho_L) (/ (* momz_L momz_L) rho_L)))
                                                           (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))))]
                 [p_R `(* (- gas_gamma 1.0) (- energy_R (+ (* 0.5 (+ (/ (* momx_R momx_R) rho_R) (/ (* momy_R momy_R) rho_R) (/ (* momz_R momz_R) rho_R)))
                                                           (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))))]
                 [vA_L `(/ (sqrt (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))) (sqrt rho_L))]
                 [vAn_L `(sqrt (/ (* Bx_L Bx_L) rho_L))]
                 [vA_R `(/ (sqrt (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))) (sqrt rho_R))]
                 [vAn_R `(sqrt (/ (* Bx_R Bx_R) rho_R))])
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
                     [flux_psi_L `(* (* ch ch) Bx_L)]
                     [flux_psi_R `(* (* ch ch) Bx_R)]
                     [sl `(min (- (/ momx_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                   (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                               (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                               (- (/ momx_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                   (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                               (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))]
                     [sr `(max (+ (/ momx_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                   (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                               (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                               (+ (/ momx_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                   (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                               (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))])
                 (list
                  (list `(+ (* 0.5 (- rho_R rho_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- rho_R rho_L))) (- ,flux_rho_R ,flux_rho_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- momx_R momx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momx_R momx_L))) (- ,flux_momx_R ,flux_momx_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- momy_R momy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momy_R momy_L))) (- ,flux_momy_R ,flux_momy_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- momz_R momz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momz_R momz_L))) (- ,flux_momz_R ,flux_momz_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- energy_R energy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- energy_R energy_L))) (- ,flux_energy_R ,flux_energy_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl))))
                  (list `(- (* 0.5 (- rho_R rho_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- rho_R rho_L))) (- ,flux_rho_R ,flux_rho_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- momx_R momx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momx_R momx_L))) (- ,flux_momx_R ,flux_momx_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- momy_R momy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momy_R momy_L))) (- ,flux_momy_R ,flux_momy_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- momz_R momz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momz_R momz_L))) (- ,flux_momz_R ,flux_momz_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- energy_R energy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- energy_R energy_L))) (- ,flux_energy_R ,flux_energy_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl))))
                  )
                 )
               )
             )
           (let ([p_L `(* (- gas_gamma 1.0) (- energy_L (+ (* 0.5 (+ (/ (* momx_L momx_L) rho_L) (/ (* momy_L momy_L) rho_L) (/ (* momz_L momz_L) rho_L)))
                                                           (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))))]
                 [p_R `(* (- gas_gamma 1.0) (- energy_R (+ (* 0.5 (+ (/ (* momx_R momx_R) rho_R) (/ (* momy_R momy_R) rho_R) (/ (* momz_R momz_R) rho_R)))
                                                           (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))))]
                 [vA_L `(/ (sqrt (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))) (sqrt rho_L))]
                 [vAn_L `(sqrt (/ (* By_L By_L) rho_L))]
                 [vA_R `(/ (sqrt (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))) (sqrt rho_R))]
                 [vAn_R `(sqrt (/ (* By_R By_R) rho_R))])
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
                     [flux_psi_L `(* (* ch ch) By_L)]
                     [flux_psi_R `(* (* ch ch) By_R)]
                     [sl `(min (- (/ momy_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                   (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                               (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                               (- (/ momy_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                   (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                               (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))]
                     [sr `(max (+ (/ momy_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                   (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                               (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                               (+ (/ momy_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                   (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                               (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))])
                 (list
                  (list `(+ (* 0.5 (- rho_R rho_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- rho_R rho_L))) (- ,flux_rho_R ,flux_rho_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- momx_R momx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momx_R momx_L))) (- ,flux_momx_R ,flux_momx_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- momy_R momy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momy_R momy_L))) (- ,flux_momy_R ,flux_momy_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- momz_R momz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momz_R momz_L))) (- ,flux_momz_R ,flux_momz_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- energy_R energy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- energy_R energy_L))) (- ,flux_energy_R ,flux_energy_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl))))
                  (list `(- (* 0.5 (- rho_R rho_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- rho_R rho_L))) (- ,flux_rho_R ,flux_rho_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- momx_R momx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momx_R momx_L))) (- ,flux_momx_R ,flux_momx_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- momy_R momy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momy_R momy_L))) (- ,flux_momy_R ,flux_momy_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- momz_R momz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momz_R momz_L))) (- ,flux_momz_R ,flux_momz_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- energy_R energy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- energy_R energy_L))) (- ,flux_energy_R ,flux_energy_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl))))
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
                  [vA_L `(/ (sqrt (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))) (sqrt rho_L))]
                  [vAn_L `(sqrt (/ (* Bx_L Bx_L) rho_L))]
                  [vA_R `(/ (sqrt (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))) (sqrt rho_R))]
                  [vAn_R `(sqrt (/ (* Bx_R Bx_R) rho_R))])
              (let ([cs_L `(sqrt (/ (* gas_gamma ,p_L) rho_L))]
                    [cs_R `(sqrt (/ (* gas_gamma ,p_R) rho_R))])
                (let ([sl `(min (- (/ momx_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                    (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                                (- (/ momx_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                    (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))]
                      [sr `(max (+ (/ momx_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                    (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                                (+ (/ momx_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                    (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))])
                  (list sl sr))))
            (let ([p_L `(* (- gas_gamma 1.0) (- energy_L (+ (* 0.5 (+ (/ (* momx_L momx_L) rho_L) (/ (* momy_L momy_L) rho_L) (/ (* momz_L momz_L) rho_L)))
                                                            (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))))]
                  [p_R `(* (- gas_gamma 1.0) (- energy_R (+ (* 0.5 (+ (/ (* momx_R momx_R) rho_R) (/ (* momy_R momy_R) rho_R) (/ (* momz_R momz_R) rho_R)))
                                                            (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))))]
                  [vA_L `(/ (sqrt (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))) (sqrt rho_L))]
                  [vAn_L `(sqrt (/ (* By_L By_L) rho_L))]
                  [vA_R `(/ (sqrt (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))) (sqrt rho_R))]
                  [vAn_R `(sqrt (/ (* By_R By_R) rho_R))])
              (let ([cs_L `(sqrt (/ (* gas_gamma ,p_L) rho_L))]
                    [cs_R `(sqrt (/ (* gas_gamma ,p_R) rho_R))])
                (let ([sl `(min (- (/ momy_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                    (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                                (- (/ momy_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                    (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))]
                      [sr `(max (+ (/ momy_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                                    (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                                (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))) (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                                (+ (/ momy_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                                    (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                                (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))])
                  (list sl sr))))
            )
   )
  )

(define p2-modal-dg-hyperbolic-ideal-mhd-2d
  (letrec ([states
            (list `rho `momx `momy `momz `Bx `By `Bz `energy `psi)]
           [modal-symbol
            (lambda (state mode)
              (string->symbol (format "~a_~a" state mode)))]
           [basis-value
            (lambda (degree coordinate)
              (cond
               [(= degree 0)
                1.0]
               [(= degree 1)
                coordinate]
               [else
                `(* 0.5 (- (* 3.0 ,coordinate ,coordinate) 1.0))]))]
           [basis-derivative
            (lambda (degree coordinate)
              (cond
               [(= degree 0)
                0.0]
               [(= degree 1)
                1.0]
               [else
                (if (equal? coordinate 0.0)
                    0.0
                    `(* 3.0 ,coordinate))]))]
           [modal-value
            (lambda (state x-coordinate y-coordinate)
              `(+ ,@(for*/list ([y-degree (in-range 3)]
                                [x-degree (in-range 3)])
                       `(* ,(basis-value x-degree x-coordinate)
                           ,(basis-value y-degree y-coordinate)
                           ,(modal-symbol state (+ x-degree (* 3 y-degree)))))))]
           [state-at
            (lambda (x-coordinate y-coordinate)
              (for/list ([state states])
                (cons state
                      (modal-value state x-coordinate y-coordinate))))]
           [state-ref
            (lambda (state-values state)
              (cdr (assq state state-values)))]
           [fluxes-at
            (lambda (x-coordinate y-coordinate)
              (let* ([state-values
                      (state-at x-coordinate y-coordinate)]
                     [rho
                      (state-ref state-values `rho)]
                     [momx
                      (state-ref state-values `momx)]
                     [momy
                      (state-ref state-values `momy)]
                     [momz
                      (state-ref state-values `momz)]
                     [Bx
                      (state-ref state-values `Bx)]
                     [By
                      (state-ref state-values `By)]
                     [Bz
                      (state-ref state-values `Bz)]
                     [energy
                      (state-ref state-values `energy)]
                     [psi
                      (state-ref state-values `psi)]
                     [p
                      `(* (- gas_gamma 1.0)
                          (- ,energy
                             (+ (* 0.5
                                   (+ (/ (* ,momx ,momx) ,rho)
                                      (/ (* ,momy ,momy) ,rho)
                                      (/ (* ,momz ,momz) ,rho)))
                                (* 0.5
                                   (+ (* ,Bx ,Bx)
                                      (* ,By ,By)
                                      (* ,Bz ,Bz))))))]
                     [pstar
                      `(+ ,p
                          (* 0.5
                             (+ (* ,Bx ,Bx)
                                (* ,By ,By)
                                (* ,Bz ,Bz))))])
                (list
                 (list
                  momx
                  `(- (+ (/ (* ,momx ,momx) ,rho) ,pstar)
                      (* ,Bx ,Bx))
                  `(- (/ (* ,momx ,momy) ,rho)
                      (* ,Bx ,By))
                  `(- (/ (* ,momx ,momz) ,rho)
                      (* ,Bx ,Bz))
                  psi
                  `(- (* ,By (/ ,momx ,rho))
                      (* ,Bx (/ ,momy ,rho)))
                  `(- (* ,Bz (/ ,momx ,rho))
                      (* ,Bx (/ ,momz ,rho)))
                  `(- (* (+ ,energy ,pstar) (/ ,momx ,rho))
                      (* ,Bx
                         (+ (* ,Bx (/ ,momx ,rho))
                            (* ,By (/ ,momy ,rho))
                            (* ,Bz (/ ,momz ,rho)))))
                  `(* (* ch ch) ,Bx))
                 (list
                  momy
                  `(- (/ (* ,momy ,momx) ,rho)
                      (* ,By ,Bx))
                  `(- (+ (/ (* ,momy ,momy) ,rho) ,pstar)
                      (* ,By ,By))
                  `(- (/ (* ,momy ,momz) ,rho)
                      (* ,By ,Bz))
                  `(- (* ,Bx (/ ,momy ,rho))
                      (* ,By (/ ,momx ,rho)))
                  psi
                  `(- (* ,Bz (/ ,momy ,rho))
                      (* ,By (/ ,momz ,rho)))
                  `(- (* (+ ,energy ,pstar) (/ ,momy ,rho))
                      (* ,By
                         (+ (* ,Bx (/ ,momx ,rho))
                            (* ,By (/ ,momy ,rho))
                            (* ,Bz (/ ,momz ,rho)))))
                  `(* (* ch ch) ,By)))))]
           [quadrature
            (list
             (list `(- (sqrt (/ 3.0 5.0))) `(/ 5.0 9.0))
             (list 0.0 `(/ 8.0 9.0))
             (list `(sqrt (/ 3.0 5.0)) `(/ 5.0 9.0)))]
           [volume-integral
            (lambda (direction mode component)
              (let* ([x-degree
                      (remainder mode 3)]
                     [y-degree
                      (quotient mode 3)]
                     [terms
                      (for*/list ([x-quadrature quadrature]
                                  [y-quadrature quadrature]
                                  #:when
                                  (let* ([x-coordinate
                                          (car x-quadrature)]
                                         [y-coordinate
                                          (car y-quadrature)]
                                         [normal-derivative
                                          (if (= direction 0)
                                              (basis-derivative
                                               x-degree
                                               x-coordinate)
                                              (basis-derivative
                                               y-degree
                                               y-coordinate))]
                                         [transverse-basis
                                          (if (= direction 0)
                                              (basis-value
                                               y-degree
                                               y-coordinate)
                                              (basis-value
                                               x-degree
                                               x-coordinate))])
                                    (and
                                     (not
                                      (equal? normal-derivative 0.0))
                                     (not
                                      (equal? transverse-basis 0.0)))))
                         (let* ([x-coordinate
                                 (car x-quadrature)]
                                [x-weight
                                 (cadr x-quadrature)]
                                [y-coordinate
                                 (car y-quadrature)]
                                [y-weight
                                 (cadr y-quadrature)]
                                [normal-derivative
                                 (if (= direction 0)
                                     (basis-derivative
                                      x-degree
                                      x-coordinate)
                                     (basis-derivative
                                      y-degree
                                      y-coordinate))]
                                [transverse-basis
                                 (if (= direction 0)
                                     (basis-value
                                      y-degree
                                      y-coordinate)
                                     (basis-value
                                      x-degree
                                      x-coordinate))]
                                [flux
                                 (list-ref
                                  (list-ref
                                   (fluxes-at
                                    x-coordinate
                                    y-coordinate)
                                   direction)
                                  component)])
                           `(* ,x-weight
                               ,y-weight
                               ,normal-derivative
                               ,transverse-basis
                               ,flux)))])
                (if (null? terms)
                    `0.0
                    `(+ ,@terms))))])
    (hash
     'name "p2-modal-dg-hyperbolic-ideal-mhd-2d"
     'order 3
     'basis
     (list
      (list
       1.0
       `xi
       `(* 0.5 (- (* 3.0 xi xi) 1.0)))
      (list
       1.0
       `eta
       `(* 0.5 (- (* 3.0 eta eta) 1.0))))
     'left-reconstruction
     (list
      (for/list ([state states])
        (modal-value state -1.0 `eta))
      (for/list ([state states])
        (modal-value state `xi -1.0)))
     'right-reconstruction
     (list
      (for/list ([state states])
        (modal-value state 1.0 `eta))
      (for/list ([state states])
        (modal-value state `xi 1.0)))
     'volume-integrals
     (list
      (for/list ([mode (in-range 9)])
        (for/list ([component (in-range 9)])
          (volume-integral 0 mode component)))
      (for/list ([mode (in-range 9)])
        (for/list ([component (in-range 9)])
          (volume-integral 1 mode component)))))))

(define ssp-rk3-2d
  (hash
   'name "ssp-rk3"
   'order 3
   'stages (list
            (list
             (list `(+ rho0 (* dt rho0_rhs))
                   `(+ momx0 (* dt momx0_rhs))
                   `(+ momy0 (* dt momy0_rhs))
                   `(+ momz0 (* dt momz0_rhs))
                   `(+ Bx0 (* dt Bx0_rhs))
                   `(+ By0 (* dt By0_rhs))
                   `(+ Bz0 (* dt Bz0_rhs))
                   `(+ energy0 (* dt energy0_rhs))
                   `(+ psi0 (* dt psi0_rhs)))
             (list `(+ (* 0.75 rho0) (* 0.25 (+ rho1 (* dt rho1_rhs))))
                   `(+ (* 0.75 momx0) (* 0.25 (+ momx1 (* dt momx1_rhs))))
                   `(+ (* 0.75 momy0) (* 0.25 (+ momy1 (* dt momy1_rhs))))
                   `(+ (* 0.75 momz0) (* 0.25 (+ momz1 (* dt momz1_rhs))))
                   `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                   `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                   `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs))))
                   `(+ (* 0.75 energy0) (* 0.25 (+ energy1 (* dt energy1_rhs))))
                   `(+ (* 0.75 psi0) (* 0.25 (+ psi1 (* dt psi1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) rho0) (* (/ 2.0 3.0) (+ rho2 (* dt rho2_rhs))))
                   `(+ (* (/ 1.0 3.0) momx0) (* (/ 2.0 3.0) (+ momx2 (* dt momx2_rhs))))
                   `(+ (* (/ 1.0 3.0) momy0) (* (/ 2.0 3.0) (+ momy2 (* dt momy2_rhs))))
                   `(+ (* (/ 1.0 3.0) momz0) (* (/ 2.0 3.0) (+ momz2 (* dt momz2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                   `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs))))
                   `(+ (* (/ 1.0 3.0) energy0) (* (/ 2.0 3.0) (+ energy2 (* dt energy2_rhs))))
                   `(+ (* (/ 1.0 3.0) psi0) (* (/ 2.0 3.0) (+ psi2 (* dt psi2_rhs)))))
             )
            (list
             (list `(+ rho0 (* dt rho0_rhs))
                   `(+ momx0 (* dt momx0_rhs))
                   `(+ momy0 (* dt momy0_rhs))
                   `(+ momz0 (* dt momz0_rhs))
                   `(+ Bx0 (* dt Bx0_rhs))
                   `(+ By0 (* dt By0_rhs))
                   `(+ Bz0 (* dt Bz0_rhs))
                   `(+ energy0 (* dt energy0_rhs))
                   `(+ psi0 (* dt psi0_rhs)))
             (list `(+ (* 0.75 rho0) (* 0.25 (+ rho1 (* dt rho1_rhs))))
                   `(+ (* 0.75 momx0) (* 0.25 (+ momx1 (* dt momx1_rhs))))
                   `(+ (* 0.75 momy0) (* 0.25 (+ momy1 (* dt momy1_rhs))))
                   `(+ (* 0.75 momz0) (* 0.25 (+ momz1 (* dt momz1_rhs))))
                   `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                   `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                   `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs))))
                   `(+ (* 0.75 energy0) (* 0.25 (+ energy1 (* dt energy1_rhs))))
                   `(+ (* 0.75 psi0) (* 0.25 (+ psi1 (* dt psi1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) rho0) (* (/ 2.0 3.0) (+ rho2 (* dt rho2_rhs))))
                   `(+ (* (/ 1.0 3.0) momx0) (* (/ 2.0 3.0) (+ momx2 (* dt momx2_rhs))))
                   `(+ (* (/ 1.0 3.0) momy0) (* (/ 2.0 3.0) (+ momy2 (* dt momy2_rhs))))
                   `(+ (* (/ 1.0 3.0) momz0) (* (/ 2.0 3.0) (+ momz2 (* dt momz2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                   `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs))))
                   `(+ (* (/ 1.0 3.0) energy0) (* (/ 2.0 3.0) (+ energy2 (* dt energy2_rhs))))
                   `(+ (* (/ 1.0 3.0) psi0) (* (/ 2.0 3.0) (+ psi2 (* dt psi2_rhs)))))
             )
            )
   'source-stages (list
                   (list `(+ rho0 (* dt rho0_rhs))
                         `(+ momx0 (* dt momx0_rhs))
                         `(+ momy0 (* dt momy0_rhs))
                         `(+ momz0 (* dt momz0_rhs))
                         `(+ Bx0 (* dt Bx0_rhs))
                         `(+ By0 (* dt By0_rhs))
                         `(+ Bz0 (* dt Bz0_rhs))
                         `(+ energy0 (* dt energy0_rhs))
                         `(+ psi0 (* dt psi0_rhs)))
                   (list `(+ (* 0.75 rho0) (* 0.25 (+ rho1 (* dt rho1_rhs))))
                         `(+ (* 0.75 momx0) (* 0.25 (+ momx1 (* dt momx1_rhs))))
                         `(+ (* 0.75 momy0) (* 0.25 (+ momy1 (* dt momy1_rhs))))
                         `(+ (* 0.75 momz0) (* 0.25 (+ momz1 (* dt momz1_rhs))))
                         `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                         `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                         `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs))))
                         `(+ (* 0.75 energy0) (* 0.25 (+ energy1 (* dt energy1_rhs))))
                         `(+ (* 0.75 psi0) (* 0.25 (+ psi1 (* dt psi1_rhs)))))
                   (list `(+ (* (/ 1.0 3.0) rho0) (* (/ 2.0 3.0) (+ rho2 (* dt rho2_rhs))))
                         `(+ (* (/ 1.0 3.0) momx0) (* (/ 2.0 3.0) (+ momx2 (* dt momx2_rhs))))
                         `(+ (* (/ 1.0 3.0) momy0) (* (/ 2.0 3.0) (+ momy2 (* dt momy2_rhs))))
                         `(+ (* (/ 1.0 3.0) momz0) (* (/ 2.0 3.0) (+ momz2 (* dt momz2_rhs))))
                         `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                         `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                         `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs))))
                         `(+ (* (/ 1.0 3.0) energy0) (* (/ 2.0 3.0) (+ energy2 (* dt energy2_rhs))))
                         `(+ (* (/ 1.0 3.0) psi0) (* (/ 2.0 3.0) (+ psi2 (* dt psi2_rhs)))))
                   )
   )
  )
                            