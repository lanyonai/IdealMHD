
#lang racket

(define ideal-mhd-2d
  (hash
   'name "ideal-mhd-2d"
   'coordinates (list `x `y)
   'state (list `rho `momx `momy `momz `Bx `By `Bz `energy)
   'state-assumptions (list `(> rho 0.0) `(> energy 0.0))
   'parameters (list `gas_gamma)
   'parameters-assumptions (list `(> gas_gamma 1.0))
   'fluxes (let ([p `(* (- gas_gamma 1.0) (- energy (+ (* 0.5 (+ (/ (* momx momx) rho) (/ (* momy momy) rho) (/ (* momz momz) rho)))
                                                       (* 0.5 (+ (* Bx Bx) (* By By) (* Bz Bz))))))])
             (let ([pstar `(+ ,p (* 0.5 (+ (* Bx Bx) (* By By) (* Bz Bz))))])
               (list
                (list `momx
                      `(- (+ (/ (* momx momx) rho) ,pstar) (* Bx Bx))
                      `(- (/ (* momx momy) rho) (* Bx By))
                      `(- (/ (* momx momz) rho) (* Bx Bz))
                      0.0
                      `(- (* By (/ momx rho)) (* Bx (/ momy rho)))
                      `(- (* Bz (/ momx rho)) (* Bx (/ momz rho)))
                      `(- (* (+ energy ,pstar) (/ momx rho)) (* Bx (+ (* Bx (/ momx rho)) (* By (/ momy rho)) (* Bz (/ momz rho))))))
                (list `momy
                      `(- (/ (* momy momx) rho) (* By Bx))
                      `(- (+ (/ (* momy momy) rho) ,pstar) (* By By))
                      `(- (/ (* momy momz) rho) (* By Bz))
                      `(- (* Bx (/ momy rho)) (* By (/ momx rho)))
                      0.0
                      `(- (* Bz (/ momy rho)) (* By (/ momz rho)))
                      `(- (* (+ energy ,pstar) (/ momy rho)) (* By (+ (* Bx (/ momx rho)) (* By (/ momy rho)) (* Bz (/ momz rho)))))))
               )
             )
   'wavespeeds (let ([p `(* (- gas_gamma 1.0) (- energy (+ (* 0.5 (+ (/ (* momx momx) rho) (/ (* momy momy) rho) (/ (* momz momz) rho)))
                                                           (* 0.5 (+ (* Bx Bx) (* By By) (* Bz Bz))))))]
                     [vA `(/ (sqrt (+ (* Bx Bx) (* By By) (* Bz Bz))) (sqrt rho))]
                     [vAx `(sqrt (/ (* Bx Bx) rho))]
                     [vAy `(sqrt (/ (* By By) rho))])
                 (let ([cs `(sqrt (/ (* gas_gamma ,p) rho))])
                   (list
                    (list `(- (/ momx rho) (sqrt (* 0.5 (+ (* ,vA ,vA) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAx ,vAx ,cs ,cs)))))))
                          `(- (/ momx rho) (sqrt (* 0.5 (- (+ (* ,vA ,vA) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAx ,vAx ,cs ,cs)))))))
                          `(- (/ momx rho) ,vAx)
                          `(/ momx rho)
                          `(/ momx rho)
                          `(+ (/ momx rho) ,vAx)
                          `(+ (/ momx rho) (sqrt (* 0.5 (- (+ (* ,vA ,vA) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAx ,vAx ,cs ,cs)))))))
                          `(+ (/ momx rho) (sqrt (* 0.5 (+ (* ,vA ,vA) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAx ,vAx ,cs ,cs))))))))
                    (list `(- (/ momy rho) (sqrt (* 0.5 (+ (* ,vA ,vA) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAy ,vAy ,cs ,cs)))))))
                          `(- (/ momy rho) (sqrt (* 0.5 (- (+ (* ,vA ,vA) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAy ,vAy ,cs ,cs)))))))
                          `(- (/ momy rho) ,vAy)
                          `(/ momy rho)
                          `(/ momy rho)
                          `(+ (/ momy rho) ,vAy)
                          `(+ (/ momy rho) (sqrt (* 0.5 (- (+ (* ,vA ,vA) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAy ,vAy ,cs ,cs)))))))
                          `(+ (/ momy rho) (sqrt (* 0.5 (+ (* ,vA ,vA) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAy ,vAy ,cs ,cs))))))))
                    )
                   )
                 )
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   'source-speeds (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
   )
  )

(define hll-p1-modal-dg-2d
  (hash
   'name "hll"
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
                     [flux_Bx_L 0.0]
                     [flux_Bx_R 0.0]
                     [flux_By_L `(- (* By_L (/ momx_L rho_L)) (* Bx_L (/ momy_L rho_L)))]
                     [flux_By_R `(- (* By_R (/ momx_R rho_R)) (* Bx_R (/ momy_R rho_R)))]
                     [flux_Bz_L `(- (* Bz_L (/ momx_L rho_L)) (* Bx_L (/ momz_L rho_L)))]
                     [flux_Bz_R `(- (* Bz_R (/ momx_R rho_R)) (* Bx_R (/ momz_R rho_R)))]
                     [flux_energy_L `(- (* (+ energy_L ,pstar_L) (/ momx_L rho_L)) (* Bx_L (+ (* Bx_L (/ momx_L rho_L)) (* By_L (/ momy_L rho_L)) (* Bz_L (/ momz_L rho_L)))))]
                     [flux_energy_R `(- (* (+ energy_R ,pstar_R) (/ momx_R rho_R)) (* Bx_R (+ (* Bx_R (/ momx_R rho_R)) (* By_R (/ momy_R rho_R)) (* Bz_R (/ momz_R rho_R)))))]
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
                                                                               (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))]
                     )
                 (list
                  (list `(+ (* 0.5 (- rho_R rho_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- rho_R rho_L))) (- ,flux_rho_R ,flux_rho_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- momx_R momx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momx_R momx_L))) (- ,flux_momx_R ,flux_momx_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- momy_R momy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momy_R momy_L))) (- ,flux_momy_R ,flux_momy_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- momz_R momz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momz_R momz_L))) (- ,flux_momz_R ,flux_momz_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- energy_R energy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- energy_R energy_L))) (- ,flux_energy_R ,flux_energy_L)) (- ,sr ,sl))))
                  (list `(- (* 0.5 (- rho_R rho_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- rho_R rho_L))) (- ,flux_rho_R ,flux_rho_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- momx_R momx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momx_R momx_L))) (- ,flux_momx_R ,flux_momx_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- momy_R momy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momy_R momy_L))) (- ,flux_momy_R ,flux_momy_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- momz_R momz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momz_R momz_L))) (- ,flux_momz_R ,flux_momz_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- energy_R energy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- energy_R energy_L))) (- ,flux_energy_R ,flux_energy_L)) (- ,sr ,sl))))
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
                     [flux_By_L 0.0]
                     [flux_By_R 0.0]
                     [flux_Bz_L `(- (* Bz_L (/ momy_L rho_L)) (* By_L (/ momz_L rho_L)))]
                     [flux_Bz_R `(- (* Bz_R (/ momy_R rho_R)) (* By_R (/ momz_R rho_R)))]
                     [flux_energy_L `(- (* (+ energy_L ,pstar_L) (/ momy_L rho_L)) (* By_L (+ (* Bx_L (/ momx_L rho_L)) (* By_L (/ momy_L rho_L)) (* Bz_L (/ momz_L rho_L)))))]
                     [flux_energy_R `(- (* (+ energy_R ,pstar_R) (/ momy_R rho_R)) (* By_R (+ (* Bx_R (/ momx_R rho_R)) (* By_R (/ momy_R rho_R)) (* Bz_R (/ momz_R rho_R)))))]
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
                                                                               (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))) (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))]
                     )
                 (list
                  (list `(+ (* 0.5 (- rho_R rho_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- rho_R rho_L))) (- ,flux_rho_R ,flux_rho_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- momx_R momx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momx_R momx_L))) (- ,flux_momx_R ,flux_momx_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- momy_R momy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momy_R momy_L))) (- ,flux_momy_R ,flux_momy_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- momz_R momz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momz_R momz_L))) (- ,flux_momz_R ,flux_momz_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                        `(+ (* 0.5 (- energy_R energy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- energy_R energy_L))) (- ,flux_energy_R ,flux_energy_L)) (- ,sr ,sl))))
                  (list `(- (* 0.5 (- rho_R rho_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- rho_R rho_L))) (- ,flux_rho_R ,flux_rho_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- momx_R momx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momx_R momx_L))) (- ,flux_momx_R ,flux_momx_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- momy_R momy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momy_R momy_L))) (- ,flux_momy_R ,flux_momy_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- momz_R momz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- momz_R momz_L))) (- ,flux_momz_R ,flux_momz_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- Bx_R Bx_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bx_R Bx_L))) (- ,flux_Bx_R ,flux_Bx_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- By_R By_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- By_R By_L))) (- ,flux_By_R ,flux_By_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- Bz_R Bz_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- Bz_R Bz_L))) (- ,flux_Bz_R ,flux_Bz_L)) (- ,sr ,sl)))
                        `(- (* 0.5 (- energy_R energy_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- energy_R energy_L))) (- ,flux_energy_R ,flux_energy_L)) (- ,sr ,sl))))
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

(define p1-modal-dg-ideal-mhd-2d
  (hash
   'name "p1-modal-dg"
   'order 2
   'basis (list
           (list
            1.0
            `xi)
           (list
            1.0
            `eta))
   'left-reconstruction (list
                         (list
                          `(+ (- rho_0 rho_1) (* eta (- rho_2 rho_3)))
                          `(+ (- momx_0 momx_1) (* eta (- momx_2 momx_3)))
                          `(+ (- momy_0 momy_1) (* eta (- momy_2 momy_3)))
                          `(+ (- momz_0 momz_1) (* eta (- momz_2 momz_3)))
                          `(+ (- Bx_0 Bx_1) (* eta (- Bx_2 Bx_3)))
                          `(+ (- By_0 By_1) (* eta (- By_2 By_3)))
                          `(+ (- Bz_0 Bz_1) (* eta (- Bz_2 Bz_3)))
                          `(+ (- energy_0 energy_1) (* eta (- energy_2 energy_3))))
                         (list
                          `(+ (- rho_0 rho_2) (* xi (- rho_1 rho_3)))
                          `(+ (- momx_0 momx_2) (* xi (- momx_1 momx_3)))
                          `(+ (- momy_0 momy_2) (* xi (- momy_1 momy_3)))
                          `(+ (- momz_0 momz_2) (* xi (- momz_1 momz_3)))
                          `(+ (- Bx_0 Bx_2) (* xi (- Bx_1 Bx_3)))
                          `(+ (- By_0 By_2) (* xi (- By_1 By_3)))
                          `(+ (- Bz_0 Bz_2) (* xi (- Bz_1 Bz_3)))
                          `(+ (- energy_0 energy_2) (* xi (- energy_1 energy_3)))))
   'right-reconstruction (list
                          (list
                           `(+ (+ rho_0 rho_1) (* eta (+ rho_2 rho_3)))
                           `(+ (+ momx_0 momx_1) (* eta (+ momx_2 momx_3)))
                           `(+ (+ momy_0 momy_1) (* eta (+ momy_2 momy_3)))
                           `(+ (+ momz_0 momz_1) (* eta (+ momz_2 momz_3)))
                           `(+ (+ Bx_0 Bx_1) (* eta (+ Bx_2 Bx_3)))
                           `(+ (+ By_0 By_1) (* eta (+ By_2 By_3)))
                           `(+ (+ Bz_0 Bz_1) (* eta (+ Bz_2 Bz_3)))
                           `(+ (+ energy_0 energy_1) (* eta (+ energy_2 energy_3))))
                          (list
                           `(+ (+ rho_0 rho_2) (* xi (+ rho_1 rho_3)))
                           `(+ (+ momx_0 momx_2) (* xi (+ momx_1 momx_3)))
                           `(+ (+ momy_0 momy_2) (* xi (+ momy_1 momy_3)))
                           `(+ (+ momz_0 momz_2) (* xi (+ momz_1 momz_3)))
                           `(+ (+ Bx_0 Bx_2) (* xi (+ Bx_1 Bx_3)))
                           `(+ (+ By_0 By_2) (* xi (+ By_1 By_3)))
                           `(+ (+ Bz_0 Bz_2) (* xi (+ Bz_1 Bz_3)))
                           `(+ (+ energy_0 energy_2) (* xi (+ energy_1 energy_3)))))
   'volume-integrals
   (let ([q-minus-minus
          (lambda (q_0 q_1 q_2 q_3)
            `(+ (- (- ,q_0 (* (/ 1.0 (sqrt 3.0)) ,q_1))
                      (* (/ 1.0 (sqrt 3.0)) ,q_2))
                (* (/ 1.0 3.0) ,q_3)))]
         [q-plus-minus
          (lambda (q_0 q_1 q_2 q_3)
            `(- (+ (- ,q_0 (* (/ 1.0 (sqrt 3.0)) ,q_2))
                      (* (/ 1.0 (sqrt 3.0)) ,q_1))
                (* (/ 1.0 3.0) ,q_3)))]
         [q-minus-plus
          (lambda (q_0 q_1 q_2 q_3)
            `(- (+ (- ,q_0 (* (/ 1.0 (sqrt 3.0)) ,q_1))
                      (* (/ 1.0 (sqrt 3.0)) ,q_2))
                (* (/ 1.0 3.0) ,q_3)))]
         [q-plus-plus
          (lambda (q_0 q_1 q_2 q_3)
            `(+ (+ (+ ,q_0 (* (/ 1.0 (sqrt 3.0)) ,q_1))
                      (* (/ 1.0 (sqrt 3.0)) ,q_2))
                (* (/ 1.0 3.0) ,q_3)))]
         [flux-x
          (lambda (rho momx momy momz Bx By Bz energy)
            (let ([p `(* (- gas_gamma 1.0)
                         (- ,energy
                            (+ (* 0.5
                                  (+ (/ (* ,momx ,momx) ,rho)
                                     (/ (* ,momy ,momy) ,rho)
                                     (/ (* ,momz ,momz) ,rho)))
                               (* 0.5
                                  (+ (* ,Bx ,Bx)
                                     (* ,By ,By)
                                     (* ,Bz ,Bz))))))])
              (let ([pstar `(+ ,p
                                (* 0.5
                                   (+ (* ,Bx ,Bx)
                                      (* ,By ,By)
                                      (* ,Bz ,Bz))))])
                (list
                 momx
                 `(- (+ (/ (* ,momx ,momx) ,rho) ,pstar)
                     (* ,Bx ,Bx))
                 `(- (/ (* ,momx ,momy) ,rho)
                     (* ,Bx ,By))
                 `(- (/ (* ,momx ,momz) ,rho)
                     (* ,Bx ,Bz))
                 0.0
                 `(- (* ,By (/ ,momx ,rho))
                     (* ,Bx (/ ,momy ,rho)))
                 `(- (* ,Bz (/ ,momx ,rho))
                     (* ,Bx (/ ,momz ,rho)))
                 `(- (* (+ ,energy ,pstar) (/ ,momx ,rho))
                     (* ,Bx
                        (+ (* ,Bx (/ ,momx ,rho))
                           (* ,By (/ ,momy ,rho))
                           (* ,Bz (/ ,momz ,rho)))))))))]
         [flux-y
          (lambda (rho momx momy momz Bx By Bz energy)
            (let ([p `(* (- gas_gamma 1.0)
                         (- ,energy
                            (+ (* 0.5
                                  (+ (/ (* ,momx ,momx) ,rho)
                                     (/ (* ,momy ,momy) ,rho)
                                     (/ (* ,momz ,momz) ,rho)))
                               (* 0.5
                                  (+ (* ,Bx ,Bx)
                                     (* ,By ,By)
                                     (* ,Bz ,Bz))))))])
              (let ([pstar `(+ ,p
                                (* 0.5
                                   (+ (* ,Bx ,Bx)
                                      (* ,By ,By)
                                      (* ,Bz ,Bz))))])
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
                 0.0
                 `(- (* ,Bz (/ ,momy ,rho))
                     (* ,By (/ ,momz ,rho)))
                 `(- (* (+ ,energy ,pstar) (/ ,momy ,rho))
                     (* ,By
                        (+ (* ,Bx (/ ,momx ,rho))
                           (* ,By (/ ,momy ,rho))
                           (* ,Bz (/ ,momz ,rho)))))))))]
         [sum-four
          (lambda (f-minus-minus f-plus-minus f-minus-plus f-plus-plus)
            (map
             (lambda (a b c d)
               `(+ (+ (+ ,a ,b) ,c) ,d))
             f-minus-minus
             f-plus-minus
             f-minus-plus
             f-plus-plus))]
         [x-cross
          (lambda (f-minus-minus f-plus-minus f-minus-plus f-plus-plus)
            (map
             (lambda (a b c d)
               `(* (/ 1.0 (sqrt 3.0))
                   (- (+ ,c ,d) (+ ,a ,b))))
             f-minus-minus
             f-plus-minus
             f-minus-plus
             f-plus-plus))]
         [y-cross
          (lambda (f-minus-minus f-plus-minus f-minus-plus f-plus-plus)
            (map
             (lambda (a b c d)
               `(* (/ 1.0 (sqrt 3.0))
                   (- (+ ,b ,d) (+ ,a ,c))))
             f-minus-minus
             f-plus-minus
             f-minus-plus
             f-plus-plus))])
     (let ([rho-minus-minus
            (q-minus-minus `rho_0 `rho_1 `rho_2 `rho_3)]
           [momx-minus-minus
            (q-minus-minus `momx_0 `momx_1 `momx_2 `momx_3)]
           [momy-minus-minus
            (q-minus-minus `momy_0 `momy_1 `momy_2 `momy_3)]
           [momz-minus-minus
            (q-minus-minus `momz_0 `momz_1 `momz_2 `momz_3)]
           [Bx-minus-minus
            (q-minus-minus `Bx_0 `Bx_1 `Bx_2 `Bx_3)]
           [By-minus-minus
            (q-minus-minus `By_0 `By_1 `By_2 `By_3)]
           [Bz-minus-minus
            (q-minus-minus `Bz_0 `Bz_1 `Bz_2 `Bz_3)]
           [energy-minus-minus
            (q-minus-minus `energy_0 `energy_1 `energy_2 `energy_3)]
           [rho-plus-minus
            (q-plus-minus `rho_0 `rho_1 `rho_2 `rho_3)]
           [momx-plus-minus
            (q-plus-minus `momx_0 `momx_1 `momx_2 `momx_3)]
           [momy-plus-minus
            (q-plus-minus `momy_0 `momy_1 `momy_2 `momy_3)]
           [momz-plus-minus
            (q-plus-minus `momz_0 `momz_1 `momz_2 `momz_3)]
           [Bx-plus-minus
            (q-plus-minus `Bx_0 `Bx_1 `Bx_2 `Bx_3)]
           [By-plus-minus
            (q-plus-minus `By_0 `By_1 `By_2 `By_3)]
           [Bz-plus-minus
            (q-plus-minus `Bz_0 `Bz_1 `Bz_2 `Bz_3)]
           [energy-plus-minus
            (q-plus-minus `energy_0 `energy_1 `energy_2 `energy_3)]
           [rho-minus-plus
            (q-minus-plus `rho_0 `rho_1 `rho_2 `rho_3)]
           [momx-minus-plus
            (q-minus-plus `momx_0 `momx_1 `momx_2 `momx_3)]
           [momy-minus-plus
            (q-minus-plus `momy_0 `momy_1 `momy_2 `momy_3)]
           [momz-minus-plus
            (q-minus-plus `momz_0 `momz_1 `momz_2 `momz_3)]
           [Bx-minus-plus
            (q-minus-plus `Bx_0 `Bx_1 `Bx_2 `Bx_3)]
           [By-minus-plus
            (q-minus-plus `By_0 `By_1 `By_2 `By_3)]
           [Bz-minus-plus
            (q-minus-plus `Bz_0 `Bz_1 `Bz_2 `Bz_3)]
           [energy-minus-plus
            (q-minus-plus `energy_0 `energy_1 `energy_2 `energy_3)]
           [rho-plus-plus
            (q-plus-plus `rho_0 `rho_1 `rho_2 `rho_3)]
           [momx-plus-plus
            (q-plus-plus `momx_0 `momx_1 `momx_2 `momx_3)]
           [momy-plus-plus
            (q-plus-plus `momy_0 `momy_1 `momy_2 `momy_3)]
           [momz-plus-plus
            (q-plus-plus `momz_0 `momz_1 `momz_2 `momz_3)]
           [Bx-plus-plus
            (q-plus-plus `Bx_0 `Bx_1 `Bx_2 `Bx_3)]
           [By-plus-plus
            (q-plus-plus `By_0 `By_1 `By_2 `By_3)]
           [Bz-plus-plus
            (q-plus-plus `Bz_0 `Bz_1 `Bz_2 `Bz_3)]
           [energy-plus-plus
            (q-plus-plus `energy_0 `energy_1 `energy_2 `energy_3)])
       (let ([flux-x-minus-minus
              (flux-x rho-minus-minus
                      momx-minus-minus
                      momy-minus-minus
                      momz-minus-minus
                      Bx-minus-minus
                      By-minus-minus
                      Bz-minus-minus
                      energy-minus-minus)]
             [flux-x-plus-minus
              (flux-x rho-plus-minus
                      momx-plus-minus
                      momy-plus-minus
                      momz-plus-minus
                      Bx-plus-minus
                      By-plus-minus
                      Bz-plus-minus
                      energy-plus-minus)]
             [flux-x-minus-plus
              (flux-x rho-minus-plus
                      momx-minus-plus
                      momy-minus-plus
                      momz-minus-plus
                      Bx-minus-plus
                      By-minus-plus
                      Bz-minus-plus
                      energy-minus-plus)]
             [flux-x-plus-plus
              (flux-x rho-plus-plus
                      momx-plus-plus
                      momy-plus-plus
                      momz-plus-plus
                      Bx-plus-plus
                      By-plus-plus
                      Bz-plus-plus
                      energy-plus-plus)]
             [flux-y-minus-minus
              (flux-y rho-minus-minus
                      momx-minus-minus
                      momy-minus-minus
                      momz-minus-minus
                      Bx-minus-minus
                      By-minus-minus
                      Bz-minus-minus
                      energy-minus-minus)]
             [flux-y-plus-minus
              (flux-y rho-plus-minus
                      momx-plus-minus
                      momy-plus-minus
                      momz-plus-minus
                      Bx-plus-minus
                      By-plus-minus
                      Bz-plus-minus
                      energy-plus-minus)]
             [flux-y-minus-plus
              (flux-y rho-minus-plus
                      momx-minus-plus
                      momy-minus-plus
                      momz-minus-plus
                      Bx-minus-plus
                      By-minus-plus
                      Bz-minus-plus
                      energy-minus-plus)]
             [flux-y-plus-plus
              (flux-y rho-plus-plus
                      momx-plus-plus
                      momy-plus-plus
                      momz-plus-plus
                      Bx-plus-plus
                      By-plus-plus
                      Bz-plus-plus
                      energy-plus-plus)]
             [zero-flux
              (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)])
         (list
          (list
           zero-flux
           (sum-four flux-x-minus-minus
                     flux-x-plus-minus
                     flux-x-minus-plus
                     flux-x-plus-plus)
           zero-flux
           (x-cross flux-x-minus-minus
                    flux-x-plus-minus
                    flux-x-minus-plus
                    flux-x-plus-plus))
          (list
           zero-flux
           zero-flux
           (sum-four flux-y-minus-minus
                     flux-y-plus-minus
                     flux-y-minus-plus
                     flux-y-plus-plus)
           (y-cross flux-y-minus-minus
                    flux-y-plus-minus
                    flux-y-minus-plus
                    flux-y-plus-plus))))))
   )
  )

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
                   `(+ energy0 (* dt energy0_rhs)))
             (list `(+ (* 0.75 rho0) (* 0.25 (+ rho1 (* dt rho1_rhs))))
                   `(+ (* 0.75 momx0) (* 0.25 (+ momx1 (* dt momx1_rhs))))
                   `(+ (* 0.75 momy0) (* 0.25 (+ momy1 (* dt momy1_rhs))))
                   `(+ (* 0.75 momz0) (* 0.25 (+ momz1 (* dt momz1_rhs))))
                   `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                   `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                   `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs))))
                   `(+ (* 0.75 energy0) (* 0.25 (+ energy1 (* dt energy1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) rho0) (* (/ 2.0 3.0) (+ rho2 (* dt rho2_rhs))))
                   `(+ (* (/ 1.0 3.0) momx0) (* (/ 2.0 3.0) (+ momx2 (* dt momx2_rhs))))
                   `(+ (* (/ 1.0 3.0) momy0) (* (/ 2.0 3.0) (+ momy2 (* dt momy2_rhs))))
                   `(+ (* (/ 1.0 3.0) momz0) (* (/ 2.0 3.0) (+ momz2 (* dt momz2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                   `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs))))
                   `(+ (* (/ 1.0 3.0) energy0) (* (/ 2.0 3.0) (+ energy2 (* dt energy2_rhs)))))
             )
            (list
             (list `(+ rho0 (* dt rho0_rhs))
                   `(+ momx0 (* dt momx0_rhs))
                   `(+ momy0 (* dt momy0_rhs))
                   `(+ momz0 (* dt momz0_rhs))
                   `(+ Bx0 (* dt Bx0_rhs))
                   `(+ By0 (* dt By0_rhs))
                   `(+ Bz0 (* dt Bz0_rhs))
                   `(+ energy0 (* dt energy0_rhs)))
             (list `(+ (* 0.75 rho0) (* 0.25 (+ rho1 (* dt rho1_rhs))))
                   `(+ (* 0.75 momx0) (* 0.25 (+ momx1 (* dt momx1_rhs))))
                   `(+ (* 0.75 momy0) (* 0.25 (+ momy1 (* dt momy1_rhs))))
                   `(+ (* 0.75 momz0) (* 0.25 (+ momz1 (* dt momz1_rhs))))
                   `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                   `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                   `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs))))
                   `(+ (* 0.75 energy0) (* 0.25 (+ energy1 (* dt energy1_rhs)))))
             (list `(+ (* (/ 1.0 3.0) rho0) (* (/ 2.0 3.0) (+ rho2 (* dt rho2_rhs))))
                   `(+ (* (/ 1.0 3.0) momx0) (* (/ 2.0 3.0) (+ momx2 (* dt momx2_rhs))))
                   `(+ (* (/ 1.0 3.0) momy0) (* (/ 2.0 3.0) (+ momy2 (* dt momy2_rhs))))
                   `(+ (* (/ 1.0 3.0) momz0) (* (/ 2.0 3.0) (+ momz2 (* dt momz2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                   `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                   `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs))))
                   `(+ (* (/ 1.0 3.0) energy0) (* (/ 2.0 3.0) (+ energy2 (* dt energy2_rhs)))))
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
                         `(+ energy0 (* dt energy0_rhs)))
                   (list `(+ (* 0.75 rho0) (* 0.25 (+ rho1 (* dt rho1_rhs))))
                         `(+ (* 0.75 momx0) (* 0.25 (+ momx1 (* dt momx1_rhs))))
                         `(+ (* 0.75 momy0) (* 0.25 (+ momy1 (* dt momy1_rhs))))
                         `(+ (* 0.75 momz0) (* 0.25 (+ momz1 (* dt momz1_rhs))))
                         `(+ (* 0.75 Bx0) (* 0.25 (+ Bx1 (* dt Bx1_rhs))))
                         `(+ (* 0.75 By0) (* 0.25 (+ By1 (* dt By1_rhs))))
                         `(+ (* 0.75 Bz0) (* 0.25 (+ Bz1 (* dt Bz1_rhs))))
                         `(+ (* 0.75 energy0) (* 0.25 (+ energy1 (* dt energy1_rhs)))))
                   (list `(+ (* (/ 1.0 3.0) rho0) (* (/ 2.0 3.0) (+ rho2 (* dt rho2_rhs))))
                         `(+ (* (/ 1.0 3.0) momx0) (* (/ 2.0 3.0) (+ momx2 (* dt momx2_rhs))))
                         `(+ (* (/ 1.0 3.0) momy0) (* (/ 2.0 3.0) (+ momy2 (* dt momy2_rhs))))
                         `(+ (* (/ 1.0 3.0) momz0) (* (/ 2.0 3.0) (+ momz2 (* dt momz2_rhs))))
                         `(+ (* (/ 1.0 3.0) Bx0) (* (/ 2.0 3.0) (+ Bx2 (* dt Bx2_rhs))))
                         `(+ (* (/ 1.0 3.0) By0) (* (/ 2.0 3.0) (+ By2 (* dt By2_rhs))))
                         `(+ (* (/ 1.0 3.0) Bz0) (* (/ 2.0 3.0) (+ Bz2 (* dt Bz2_rhs))))
                         `(+ (* (/ 1.0 3.0) energy0) (* (/ 2.0 3.0) (+ energy2 (* dt energy2_rhs)))))
                   )
   )
  )
                            