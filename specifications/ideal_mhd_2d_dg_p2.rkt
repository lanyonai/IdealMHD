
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

(define hll-p2-modal-dg-2d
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

(define p2-modal-dg-2d-ideal-mhd
  (let* ([components (list 'rho 'momx 'momy 'momz 'Bx 'By 'Bz 'energy)]
         [component-indices (list 0 1 2 3 4 5 6 7)]
         [quadrature-indices (list 0 1 2)]
         [mode-indices (list 0 1 2 3 4 5 6 7 8)]
         [quadrature-weights
          (list
           `(/ 5.0 9.0)
           `(/ 8.0 9.0)
           `(/ 5.0 9.0))]
         [basis-values
          (list
           (list 1.0 1.0 1.0)
           (list
            `(- (sqrt (/ 3.0 5.0)))
            0.0
            `(sqrt (/ 3.0 5.0)))
           (list 0.4 -0.5 0.4))]
         [basis-derivatives
          (list
           (list 0.0 0.0 0.0)
           (list 1.0 1.0 1.0)
           (list
            `(* -3.0 (sqrt (/ 3.0 5.0)))
            0.0
            `(* 3.0 (sqrt (/ 3.0 5.0)))))]
         [mode-symbol
          (lambda (component mode)
            (string->symbol
             (string-append
              (symbol->string component)
              "_"
              (number->string mode))))]
         [face-reconstruction
          (lambda (component direction side)
            (let ([f_0 (mode-symbol component 0)]
                  [f_1 (mode-symbol component 1)]
                  [f_2 (mode-symbol component 2)]
                  [f_3 (mode-symbol component 3)]
                  [f_4 (mode-symbol component 4)]
                  [f_5 (mode-symbol component 5)]
                  [f_6 (mode-symbol component 6)]
                  [f_7 (mode-symbol component 7)]
                  [f_8 (mode-symbol component 8)])
              (cond
                [(and (eq? direction 'x) (eq? side 'left))
                 `(+ (+ (- ,f_0 ,f_1) ,f_2)
                     (* eta (+ (- ,f_3 ,f_4) ,f_5))
                     (* (* 0.5 (- (* 3.0 eta eta) 1.0))
                        (+ (- ,f_6 ,f_7) ,f_8)))]
                [(and (eq? direction 'x) (eq? side 'right))
                 `(+ (+ (+ ,f_0 ,f_1) ,f_2)
                     (* eta (+ (+ ,f_3 ,f_4) ,f_5))
                     (* (* 0.5 (- (* 3.0 eta eta) 1.0))
                        (+ (+ ,f_6 ,f_7) ,f_8)))]
                [(and (eq? direction 'y) (eq? side 'left))
                 `(+ (+ (- ,f_0 ,f_3) ,f_6)
                     (* xi (+ (- ,f_1 ,f_4) ,f_7))
                     (* (* 0.5 (- (* 3.0 xi xi) 1.0))
                        (+ (- ,f_2 ,f_5) ,f_8)))]
                [else
                 `(+ (+ (+ ,f_0 ,f_3) ,f_6)
                     (* xi (+ (+ ,f_1 ,f_4) ,f_7))
                     (* (* 0.5 (- (* 3.0 xi xi) 1.0))
                        (+ (+ ,f_2 ,f_5) ,f_8)))])))]
         [quadrature-reconstruction
          (lambda (component x-index y-index)
            (cons
             '+
             (apply
              append
              (map
               (lambda (y-degree)
                 (map
                  (lambda (x-degree)
                    (let ([mode (+ x-degree (* 3 y-degree))])
                      `(* ,(list-ref
                            (list-ref basis-values x-degree)
                            x-index)
                          ,(list-ref
                            (list-ref basis-values y-degree)
                            y-index)
                          ,(mode-symbol component mode))))
                  quadrature-indices))
               quadrature-indices))))]
         [flux-at-state
          (lambda (state)
            (let* ([rho (list-ref state 0)]
                   [momx (list-ref state 1)]
                   [momy (list-ref state 2)]
                   [momz (list-ref state 3)]
                   [Bx (list-ref state 4)]
                   [By (list-ref state 5)]
                   [Bz (list-ref state 6)]
                   [energy (list-ref state 7)]
                   [p `(* (- gas_gamma 1.0)
                          (- ,energy
                             (+ (* 0.5
                                   (+ (/ (* ,momx ,momx) ,rho)
                                      (/ (* ,momy ,momy) ,rho)
                                      (/ (* ,momz ,momz) ,rho)))
                                (* 0.5
                                   (+ (* ,Bx ,Bx)
                                      (* ,By ,By)
                                      (* ,Bz ,Bz))))))]
                   [pstar `(+ ,p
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
                0.0
                `(- (* ,By (/ ,momx ,rho))
                    (* ,Bx (/ ,momy ,rho)))
                `(- (* ,Bz (/ ,momx ,rho))
                    (* ,Bx (/ ,momz ,rho)))
                `(- (* (+ ,energy ,pstar)
                       (/ ,momx ,rho))
                    (* ,Bx
                       (+ (* ,Bx (/ ,momx ,rho))
                          (* ,By (/ ,momy ,rho))
                          (* ,Bz (/ ,momz ,rho))))))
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
                `(- (* (+ ,energy ,pstar)
                       (/ ,momy ,rho))
                    (* ,By
                       (+ (* ,Bx (/ ,momx ,rho))
                          (* ,By (/ ,momy ,rho))
                          (* ,Bz (/ ,momz ,rho)))))))))]
         [quadrature-states
          (apply
           append
           (map
            (lambda (y-index)
              (map
               (lambda (x-index)
                 (map
                  (lambda (component)
                    (quadrature-reconstruction
                     component
                     x-index
                     y-index))
                  components))
               quadrature-indices))
            quadrature-indices))]
         [quadrature-fluxes
          (map flux-at-state quadrature-states)]
         [volume-expression
          (lambda (direction mode component-index)
            (let ([x-degree (remainder mode 3)]
                  [y-degree (quotient mode 3)])
              (if (or (and (eq? direction 'x) (= x-degree 0))
                      (and (eq? direction 'y) (= y-degree 0)))
                  0.0
                  (cons
                   '+
                   (apply
                    append
                    (map
                     (lambda (y-index)
                       (map
                        (lambda (x-index)
                          (let* ([point-index
                                  (+ x-index (* 3 y-index))]
                                 [flux-direction
                                  (if (eq? direction 'x) 0 1)]
                                 [flux
                                  (list-ref
                                   (list-ref
                                    (list-ref
                                     quadrature-fluxes
                                     point-index)
                                    flux-direction)
                                   component-index)]
                                 [x-factor
                                  (if (eq? direction 'x)
                                      (list-ref
                                       (list-ref
                                        basis-derivatives
                                        x-degree)
                                       x-index)
                                      (list-ref
                                       (list-ref
                                        basis-values
                                        x-degree)
                                       x-index))]
                                 [y-factor
                                  (if (eq? direction 'y)
                                      (list-ref
                                       (list-ref
                                        basis-derivatives
                                        y-degree)
                                       y-index)
                                      (list-ref
                                       (list-ref
                                        basis-values
                                        y-degree)
                                       y-index))])
                            `(* ,(list-ref
                                  quadrature-weights
                                  x-index)
                                ,(list-ref
                                  quadrature-weights
                                  y-index)
                                ,x-factor
                                ,y-factor
                                ,flux)))
                        quadrature-indices))
                     quadrature-indices))))))])
    (hash
     'name "p2-modal-dg-ideal-mhd"
     'order 3
     'basis (list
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
      (map
       (lambda (component)
         (face-reconstruction component 'x 'left))
       components)
      (map
       (lambda (component)
         (face-reconstruction component 'y 'left))
       components))
     'right-reconstruction
     (list
      (map
       (lambda (component)
         (face-reconstruction component 'x 'right))
       components)
      (map
       (lambda (component)
         (face-reconstruction component 'y 'right))
       components))
     'volume-integrals
     (list
      (map
       (lambda (mode)
         (map
          (lambda (component-index)
            (volume-expression 'x mode component-index))
          component-indices))
       mode-indices)
      (map
       (lambda (mode)
         (map
          (lambda (component-index)
            (volume-expression 'y mode component-index))
          component-indices))
       mode-indices)))))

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
                            