
#lang racket

(define hyperbolic-ideal-mhd-1d
  (hash
   'name "hyperbolic-ideal-mhd-1d"
   'coordinates (list `x)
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
                      `(* (* ch ch) Bx)))
               )
             )
   'wavespeeds (let ([p `(* (- gas_gamma 1.0) (- energy (+ (* 0.5 (+ (/ (* momx momx) rho) (/ (* momy momy) rho) (/ (* momz momz) rho)))
                                                           (* 0.5 (+ (* Bx Bx) (* By By) (* Bz Bz))))))]
                     [vA `(/ (sqrt (+ (* Bx Bx) (* By By) (* Bz Bz))) (sqrt rho))]
                     [vAx `(sqrt (/ (* Bx Bx) rho))])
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
                    )
                   )
                 )
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 `(- (* (/ (* ch ch) (* cp cp)) psi)))
   'source-speeds (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 `(- (/ (* ch ch) (* cp cp))))
   )
  )

(define hll-1d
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
            )
   )
  )

(define p2-modal-dg-hyperbolic-ideal-mhd-1d
  (hash
   'name "p2-modal-dg-hyperbolic-ideal-mhd-1d"
   'order 3
   'basis (list
           (list
            1.0
            `xi
            `(* 0.5 (- (* 3.0 xi xi) 1.0))))
   'left-reconstruction (list
                         (list
                          `(+ (- rho_0 rho_1) rho_2)
                          `(+ (- momx_0 momx_1) momx_2)
                          `(+ (- momy_0 momy_1) momy_2)
                          `(+ (- momz_0 momz_1) momz_2)
                          `(+ (- Bx_0 Bx_1) Bx_2)
                          `(+ (- By_0 By_1) By_2)
                          `(+ (- Bz_0 Bz_1) Bz_2)
                          `(+ (- energy_0 energy_1) energy_2)
                          `(+ (- psi_0 psi_1) psi_2)))
   'right-reconstruction (list
                          (list
                           `(+ (+ rho_0 rho_1) rho_2)
                           `(+ (+ momx_0 momx_1) momx_2)
                           `(+ (+ momy_0 momy_1) momy_2)
                           `(+ (+ momz_0 momz_1) momz_2)
                           `(+ (+ Bx_0 Bx_1) Bx_2)
                           `(+ (+ By_0 By_1) By_2)
                           `(+ (+ Bz_0 Bz_1) Bz_2)
                           `(+ (+ energy_0 energy_1) energy_2)
                           `(+ (+ psi_0 psi_1) psi_2)))
   'volume-integrals
   (let ([rho_minus `(+ (- rho_0 (* (sqrt (/ 3.0 5.0)) rho_1)) (* 0.4 rho_2))]
         [rho_center `(- rho_0 (* 0.5 rho_2))]
         [rho_plus `(+ (+ rho_0 (* (sqrt (/ 3.0 5.0)) rho_1)) (* 0.4 rho_2))]
         [momx_minus `(+ (- momx_0 (* (sqrt (/ 3.0 5.0)) momx_1)) (* 0.4 momx_2))]
         [momx_center `(- momx_0 (* 0.5 momx_2))]
         [momx_plus `(+ (+ momx_0 (* (sqrt (/ 3.0 5.0)) momx_1)) (* 0.4 momx_2))]
         [momy_minus `(+ (- momy_0 (* (sqrt (/ 3.0 5.0)) momy_1)) (* 0.4 momy_2))]
         [momy_center `(- momy_0 (* 0.5 momy_2))]
         [momy_plus `(+ (+ momy_0 (* (sqrt (/ 3.0 5.0)) momy_1)) (* 0.4 momy_2))]
         [momz_minus `(+ (- momz_0 (* (sqrt (/ 3.0 5.0)) momz_1)) (* 0.4 momz_2))]
         [momz_center `(- momz_0 (* 0.5 momz_2))]
         [momz_plus `(+ (+ momz_0 (* (sqrt (/ 3.0 5.0)) momz_1)) (* 0.4 momz_2))]
         [Bx_minus `(+ (- Bx_0 (* (sqrt (/ 3.0 5.0)) Bx_1)) (* 0.4 Bx_2))]
         [Bx_center `(- Bx_0 (* 0.5 Bx_2))]
         [Bx_plus `(+ (+ Bx_0 (* (sqrt (/ 3.0 5.0)) Bx_1)) (* 0.4 Bx_2))]
         [By_minus `(+ (- By_0 (* (sqrt (/ 3.0 5.0)) By_1)) (* 0.4 By_2))]
         [By_center `(- By_0 (* 0.5 By_2))]
         [By_plus `(+ (+ By_0 (* (sqrt (/ 3.0 5.0)) By_1)) (* 0.4 By_2))]
         [Bz_minus `(+ (- Bz_0 (* (sqrt (/ 3.0 5.0)) Bz_1)) (* 0.4 Bz_2))]
         [Bz_center `(- Bz_0 (* 0.5 Bz_2))]
         [Bz_plus `(+ (+ Bz_0 (* (sqrt (/ 3.0 5.0)) Bz_1)) (* 0.4 Bz_2))]
         [energy_minus `(+ (- energy_0 (* (sqrt (/ 3.0 5.0)) energy_1)) (* 0.4 energy_2))]
         [energy_center `(- energy_0 (* 0.5 energy_2))]
         [energy_plus `(+ (+ energy_0 (* (sqrt (/ 3.0 5.0)) energy_1)) (* 0.4 energy_2))]
         [psi_minus `(+ (- psi_0 (* (sqrt (/ 3.0 5.0)) psi_1)) (* 0.4 psi_2))]
         [psi_center `(- psi_0 (* 0.5 psi_2))]
         [psi_plus `(+ (+ psi_0 (* (sqrt (/ 3.0 5.0)) psi_1)) (* 0.4 psi_2))])
     (let ([p_minus `(* (- gas_gamma 1.0)
                        (- ,energy_minus
                           (+ (* 0.5
                                 (+ (/ (* ,momx_minus ,momx_minus) ,rho_minus)
                                    (/ (* ,momy_minus ,momy_minus) ,rho_minus)
                                    (/ (* ,momz_minus ,momz_minus) ,rho_minus)))
                              (* 0.5
                                 (+ (* ,Bx_minus ,Bx_minus)
                                    (* ,By_minus ,By_minus)
                                    (* ,Bz_minus ,Bz_minus))))))]
           [p_center `(* (- gas_gamma 1.0)
                         (- ,energy_center
                            (+ (* 0.5
                                  (+ (/ (* ,momx_center ,momx_center) ,rho_center)
                                     (/ (* ,momy_center ,momy_center) ,rho_center)
                                     (/ (* ,momz_center ,momz_center) ,rho_center)))
                               (* 0.5
                                  (+ (* ,Bx_center ,Bx_center)
                                     (* ,By_center ,By_center)
                                     (* ,Bz_center ,Bz_center))))))]
           [p_plus `(* (- gas_gamma 1.0)
                       (- ,energy_plus
                          (+ (* 0.5
                                (+ (/ (* ,momx_plus ,momx_plus) ,rho_plus)
                                   (/ (* ,momy_plus ,momy_plus) ,rho_plus)
                                   (/ (* ,momz_plus ,momz_plus) ,rho_plus)))
                             (* 0.5
                                (+ (* ,Bx_plus ,Bx_plus)
                                   (* ,By_plus ,By_plus)
                                   (* ,Bz_plus ,Bz_plus))))))])
       (let ([pstar_minus `(+ ,p_minus
                              (* 0.5
                                 (+ (* ,Bx_minus ,Bx_minus)
                                    (* ,By_minus ,By_minus)
                                    (* ,Bz_minus ,Bz_minus))))]
             [pstar_center `(+ ,p_center
                               (* 0.5
                                  (+ (* ,Bx_center ,Bx_center)
                                     (* ,By_center ,By_center)
                                     (* ,Bz_center ,Bz_center))))]
             [pstar_plus `(+ ,p_plus
                             (* 0.5
                                (+ (* ,Bx_plus ,Bx_plus)
                                   (* ,By_plus ,By_plus)
                                   (* ,Bz_plus ,Bz_plus))))])
         (let ([flux_rho_minus `,momx_minus]
               [flux_rho_center `,momx_center]
               [flux_rho_plus `,momx_plus]
               [flux_momx_minus `(- (+ (/ (* ,momx_minus ,momx_minus) ,rho_minus) ,pstar_minus)
                                    (* ,Bx_minus ,Bx_minus))]
               [flux_momx_center `(- (+ (/ (* ,momx_center ,momx_center) ,rho_center) ,pstar_center)
                                     (* ,Bx_center ,Bx_center))]
               [flux_momx_plus `(- (+ (/ (* ,momx_plus ,momx_plus) ,rho_plus) ,pstar_plus)
                                   (* ,Bx_plus ,Bx_plus))]
               [flux_momy_minus `(- (/ (* ,momx_minus ,momy_minus) ,rho_minus)
                                    (* ,Bx_minus ,By_minus))]
               [flux_momy_center `(- (/ (* ,momx_center ,momy_center) ,rho_center)
                                     (* ,Bx_center ,By_center))]
               [flux_momy_plus `(- (/ (* ,momx_plus ,momy_plus) ,rho_plus)
                                   (* ,Bx_plus ,By_plus))]
               [flux_momz_minus `(- (/ (* ,momx_minus ,momz_minus) ,rho_minus)
                                    (* ,Bx_minus ,Bz_minus))]
               [flux_momz_center `(- (/ (* ,momx_center ,momz_center) ,rho_center)
                                     (* ,Bx_center ,Bz_center))]
               [flux_momz_plus `(- (/ (* ,momx_plus ,momz_plus) ,rho_plus)
                                   (* ,Bx_plus ,Bz_plus))]
               [flux_Bx_minus `,psi_minus]
               [flux_Bx_center `,psi_center]
               [flux_Bx_plus `,psi_plus]
               [flux_By_minus `(- (* ,By_minus (/ ,momx_minus ,rho_minus))
                                  (* ,Bx_minus (/ ,momy_minus ,rho_minus)))]
               [flux_By_center `(- (* ,By_center (/ ,momx_center ,rho_center))
                                   (* ,Bx_center (/ ,momy_center ,rho_center)))]
               [flux_By_plus `(- (* ,By_plus (/ ,momx_plus ,rho_plus))
                                 (* ,Bx_plus (/ ,momy_plus ,rho_plus)))]
               [flux_Bz_minus `(- (* ,Bz_minus (/ ,momx_minus ,rho_minus))
                                  (* ,Bx_minus (/ ,momz_minus ,rho_minus)))]
               [flux_Bz_center `(- (* ,Bz_center (/ ,momx_center ,rho_center))
                                   (* ,Bx_center (/ ,momz_center ,rho_center)))]
               [flux_Bz_plus `(- (* ,Bz_plus (/ ,momx_plus ,rho_plus))
                                 (* ,Bx_plus (/ ,momz_plus ,rho_plus)))]
               [flux_energy_minus `(- (* (+ ,energy_minus ,pstar_minus)
                                          (/ ,momx_minus ,rho_minus))
                                       (* ,Bx_minus
                                          (+ (* ,Bx_minus (/ ,momx_minus ,rho_minus))
                                             (* ,By_minus (/ ,momy_minus ,rho_minus))
                                             (* ,Bz_minus (/ ,momz_minus ,rho_minus)))))]
               [flux_energy_center `(- (* (+ ,energy_center ,pstar_center)
                                           (/ ,momx_center ,rho_center))
                                        (* ,Bx_center
                                           (+ (* ,Bx_center (/ ,momx_center ,rho_center))
                                              (* ,By_center (/ ,momy_center ,rho_center))
                                              (* ,Bz_center (/ ,momz_center ,rho_center)))))]
               [flux_energy_plus `(- (* (+ ,energy_plus ,pstar_plus)
                                         (/ ,momx_plus ,rho_plus))
                                      (* ,Bx_plus
                                         (+ (* ,Bx_plus (/ ,momx_plus ,rho_plus))
                                            (* ,By_plus (/ ,momy_plus ,rho_plus))
                                            (* ,Bz_plus (/ ,momz_plus ,rho_plus)))))]
               [flux_psi_minus `(* (* ch ch) ,Bx_minus)]
               [flux_psi_center `(* (* ch ch) ,Bx_center)]
               [flux_psi_plus `(* (* ch ch) ,Bx_plus)])
           (list
            (list
             (list
              `0.0
              `0.0
              `0.0
              `0.0
              `0.0
              `0.0
              `0.0
              `0.0
              `0.0)
             (list
              `(+ (+ (* (/ 5.0 9.0) ,flux_rho_minus) (* (/ 8.0 9.0) ,flux_rho_center)) (* (/ 5.0 9.0) ,flux_rho_plus))
              `(+ (+ (* (/ 5.0 9.0) ,flux_momx_minus) (* (/ 8.0 9.0) ,flux_momx_center)) (* (/ 5.0 9.0) ,flux_momx_plus))
              `(+ (+ (* (/ 5.0 9.0) ,flux_momy_minus) (* (/ 8.0 9.0) ,flux_momy_center)) (* (/ 5.0 9.0) ,flux_momy_plus))
              `(+ (+ (* (/ 5.0 9.0) ,flux_momz_minus) (* (/ 8.0 9.0) ,flux_momz_center)) (* (/ 5.0 9.0) ,flux_momz_plus))
              `(+ (+ (* (/ 5.0 9.0) ,flux_Bx_minus) (* (/ 8.0 9.0) ,flux_Bx_center)) (* (/ 5.0 9.0) ,flux_Bx_plus))
              `(+ (+ (* (/ 5.0 9.0) ,flux_By_minus) (* (/ 8.0 9.0) ,flux_By_center)) (* (/ 5.0 9.0) ,flux_By_plus))
              `(+ (+ (* (/ 5.0 9.0) ,flux_Bz_minus) (* (/ 8.0 9.0) ,flux_Bz_center)) (* (/ 5.0 9.0) ,flux_Bz_plus))
              `(+ (+ (* (/ 5.0 9.0) ,flux_energy_minus) (* (/ 8.0 9.0) ,flux_energy_center)) (* (/ 5.0 9.0) ,flux_energy_plus))
              `(+ (+ (* (/ 5.0 9.0) ,flux_psi_minus) (* (/ 8.0 9.0) ,flux_psi_center)) (* (/ 5.0 9.0) ,flux_psi_plus)))
             (list
              `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_rho_plus ,flux_rho_minus))
              `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_momx_plus ,flux_momx_minus))
              `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_momy_plus ,flux_momy_minus))
              `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_momz_plus ,flux_momz_minus))
              `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_Bx_plus ,flux_Bx_minus))
              `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_By_plus ,flux_By_minus))
              `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_Bz_plus ,flux_Bz_minus))
              `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_energy_plus ,flux_energy_minus))
              `(* (* (/ 5.0 3.0) (sqrt (/ 3.0 5.0))) (- ,flux_psi_plus ,flux_psi_minus)))))))))
   )
  )

(define ssp-rk3-1d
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
                            