
#lang racket

(define hyperbolic-ideal-mhd-3d
  (hash
   'name "hyperbolic-ideal-mhd-3d"
   'coordinates (list `x `y `z)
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
                      `(* (* ch ch) By))
                (list `momz
                      `(- (/ (* momz momx) rho) (* Bz Bx))
                      `(- (/ (* momz momy) rho) (* Bz By))
                      `(- (+ (/ (* momz momz) rho) ,pstar) (* Bz Bz))
                      `(- (* Bx (/ momz rho)) (* Bz (/ momx rho)))
                      `(- (* By (/ momz rho)) (* Bz (/ momy rho)))
                      `psi
                      `(- (* (+ energy ,pstar) (/ momz rho)) (* Bz (+ (* Bx (/ momx rho)) (* By (/ momy rho)) (* Bz (/ momz rho)))))
                      `(* (* ch ch) Bz)))
               )
             )
   'wavespeeds (let ([p `(* (- gas_gamma 1.0) (- energy (+ (* 0.5 (+ (/ (* momx momx) rho) (/ (* momy momy) rho) (/ (* momz momz) rho)))
                                                           (* 0.5 (+ (* Bx Bx) (* By By) (* Bz Bz))))))]
                     [vA `(/ (sqrt (+ (* Bx Bx) (* By By) (* Bz Bz))) (sqrt rho))]
                     [vAx `(sqrt (/ (* Bx Bx) rho))]
                     [vAy `(sqrt (/ (* By By) rho))]
                     [vAz `(sqrt (/ (* Bz Bz) rho))])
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
                    (list `(- ch)
                          `(- (/ momz rho) (sqrt (* 0.5 (+ (* ,vA ,vA) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAz ,vAz ,cs ,cs)))))))
                          `(- (/ momz rho) (sqrt (* 0.5 (- (+ (* ,vA ,vA) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAz ,vAz ,cs ,cs)))))))
                          `(- (/ momz rho) ,vAz)
                          `(/ momz rho)
                          `(+ (/ momz rho) ,vAz)
                          `(+ (/ momz rho) (sqrt (* 0.5 (- (+ (* ,vA ,vA) (* ,cs ,cs))
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAz ,vAz ,cs ,cs)))))))
                          `(+ (/ momz rho) (sqrt (* 0.5 (+ (* ,vA ,vA) (* ,cs ,cs)
                                                           (sqrt (- (* (+ (* ,vA ,vA) (* ,cs ,cs)) (+ (* ,vA ,vA) (* ,cs ,cs))) (* 4.0 ,vAz ,vAz ,cs ,cs)))))))
                          `ch)
                    )
                   )
                 )
   'diffusive-fluxes (list
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0)
                      (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0))
   'sources (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 `(- (* (/ (* ch ch) (* cp cp)) psi)))
   'source-speeds (list 0.0 0.0 0.0 0.0 0.0 0.0 0.0 0.0 `(- (/ (* ch ch) (* cp cp))))
   )
  )

(define hll-3d
  (hash
   'name "hll"
   'waves
   (list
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
                                                                        (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)))
                                                                     (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                        (- (/ momx_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                            (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                        (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)))
                                                                     (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))]
              [sr `(max (+ (/ momx_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                            (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                        (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)))
                                                                     (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                        (+ (/ momx_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                            (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                        (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)))
                                                                     (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))])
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
                 `(- (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl))))))))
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
                                                                        (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)))
                                                                     (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                        (- (/ momy_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                            (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                        (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)))
                                                                     (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))]
              [sr `(max (+ (/ momy_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                            (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                        (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)))
                                                                     (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                        (+ (/ momy_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                            (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                        (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)))
                                                                     (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))])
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
                 `(- (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl))))))))
    (let ([p_L `(* (- gas_gamma 1.0) (- energy_L (+ (* 0.5 (+ (/ (* momx_L momx_L) rho_L) (/ (* momy_L momy_L) rho_L) (/ (* momz_L momz_L) rho_L)))
                                                    (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))))]
          [p_R `(* (- gas_gamma 1.0) (- energy_R (+ (* 0.5 (+ (/ (* momx_R momx_R) rho_R) (/ (* momy_R momy_R) rho_R) (/ (* momz_R momz_R) rho_R)))
                                                    (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))))]
          [vA_L `(/ (sqrt (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))) (sqrt rho_L))]
          [vAn_L `(sqrt (/ (* Bz_L Bz_L) rho_L))]
          [vA_R `(/ (sqrt (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))) (sqrt rho_R))]
          [vAn_R `(sqrt (/ (* Bz_R Bz_R) rho_R))])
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
              [flux_psi_L `(* (* ch ch) Bz_L)]
              [flux_psi_R `(* (* ch ch) Bz_R)]
              [sl `(min (- (/ momz_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                            (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                        (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)))
                                                                     (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                        (- (/ momz_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                            (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                        (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)))
                                                                     (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))]
              [sr `(max (+ (/ momz_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                            (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                        (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)))
                                                                     (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                        (+ (/ momz_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                            (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                        (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)))
                                                                     (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))])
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
                 `(- (* 0.5 (- psi_R psi_L)) (/ (- (* 0.5 (* (+ ,sl ,sr) (- psi_R psi_L))) (- ,flux_psi_R ,flux_psi_L)) (- ,sr ,sl)))))))))
   'speeds
   (list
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
                                                                        (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)))
                                                                     (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                        (- (/ momx_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                            (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                        (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)))
                                                                     (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))]
              [sr `(max (+ (/ momx_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                            (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                        (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)))
                                                                     (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                        (+ (/ momx_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                            (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                        (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)))
                                                                     (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))])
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
                                                                        (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)))
                                                                     (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                        (- (/ momy_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                            (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                        (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)))
                                                                     (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))]
              [sr `(max (+ (/ momy_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                            (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                        (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)))
                                                                     (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                        (+ (/ momy_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                            (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                        (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)))
                                                                     (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))])
          (list sl sr))))
    (let ([p_L `(* (- gas_gamma 1.0) (- energy_L (+ (* 0.5 (+ (/ (* momx_L momx_L) rho_L) (/ (* momy_L momy_L) rho_L) (/ (* momz_L momz_L) rho_L)))
                                                    (* 0.5 (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))))))]
          [p_R `(* (- gas_gamma 1.0) (- energy_R (+ (* 0.5 (+ (/ (* momx_R momx_R) rho_R) (/ (* momy_R momy_R) rho_R) (/ (* momz_R momz_R) rho_R)))
                                                    (* 0.5 (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))))))]
          [vA_L `(/ (sqrt (+ (* Bx_L Bx_L) (* By_L By_L) (* Bz_L Bz_L))) (sqrt rho_L))]
          [vAn_L `(sqrt (/ (* Bz_L Bz_L) rho_L))]
          [vA_R `(/ (sqrt (+ (* Bx_R Bx_R) (* By_R By_R) (* Bz_R Bz_R))) (sqrt rho_R))]
          [vAn_R `(sqrt (/ (* Bz_R Bz_R) rho_R))])
      (let ([cs_L `(sqrt (/ (* gas_gamma ,p_L) rho_L))]
            [cs_R `(sqrt (/ (* gas_gamma ,p_R) rho_R))])
        (let ([sl `(min (- (/ momz_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                            (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                        (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)))
                                                                     (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                        (- (/ momz_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                            (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                        (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)))
                                                                     (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))]
              [sr `(max (+ (/ momz_L rho_L) (sqrt (* 0.5 (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)
                                                            (sqrt (- (* (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L))
                                                                        (+ (* ,vA_L ,vA_L) (* ,cs_L ,cs_L)))
                                                                     (* 4.0 ,vAn_L ,vAn_L ,cs_L ,cs_L)))))))
                        (+ (/ momz_R rho_R) (sqrt (* 0.5 (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)
                                                            (sqrt (- (* (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R))
                                                                        (+ (* ,vA_R ,vA_R) (* ,cs_R ,cs_R)))
                                                                     (* 4.0 ,vAn_R ,vAn_R ,cs_R ,cs_R))))))))])
          (list sl sr)))))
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

(define ssp-rk3-3d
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
                            