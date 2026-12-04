' okun_argentina.prg - Estimacion completa Ley de Okun Argentina (2004Q1-2023Q4) en EViews 12
' Replicacion exacta del flujo en R (Fleisman 2025 + Magarinos 2018)

mode quiet
logmode +all
cd @runpath

' 1. Crear workfile trimestral e importar datos oficiales limpios
wfcreate(wf=okun_argentina_2004_2023, page=trimestral) q 2004q1 2023q4
import "okun_argentina_eviews.csv" @id obs

' 2. Transformaciones exactas
smpl @all
series ln_pib_real = log(pib_real)
series ln_pib_desest = log(pib_desest)
series g_pib = 100 * (pib_real / pib_real(-1) - 1)
series g_pib_desest = 100 * (pib_desest / pib_desest(-1) - 1)
series g_pib_ia = 100 * (pib_real / pib_real(-4) - 1)
series delta_u = desempleo - desempleo(-1)
series delta_u_imp = desempleo_imp - desempleo_imp(-1)

smpl 2004q2 2023q4
series g_pos_desest = @recode(g_pib_desest > 0, g_pib_desest, 0)
series g_neg_desest = @recode(g_pib_desest < 0, g_pib_desest, 0)
series g_pos = @recode(g_pib > 0, g_pib, 0)
series g_neg = @recode(g_pib < 0, g_pib, 0)
smpl @all

' 3. Pruebas de raiz unitaria (ADF) por segmentos contiguos
smpl 2004q1 2023q4
freeze(tab_adf_lnpib) ln_pib_desest.uroot(adf, trend, info=sic, maxlag=4)
smpl 2004q2 2023q4
freeze(tab_adf_gpib_d) g_pib_desest.uroot(adf, const, info=sic, maxlag=4)
smpl 2004q2 2015q3
freeze(tab_adf_du_sega) delta_u.uroot(adf, none, info=sic, maxlag=4)
smpl 2016q3 2023q4
freeze(tab_adf_du_segb) delta_u.uroot(adf, none, info=sic, maxlag=4)

' 4. Estimaciones principales sobre muestra observada (N=76)
smpl 2004q2 2023q4

equation eq_m1_ols.ls delta_u c g_pib
equation eq_m1_hac.ls(cov=hac, covkern=bartlett, covbw=4) delta_u c g_pib

equation eq_m2a_ols.ls delta_u c g_pib d_t2 d_t3 d_t4
equation eq_m2a_hac.ls(cov=hac, covkern=bartlett, covbw=4) delta_u c g_pib d_t2 d_t3 d_t4

equation eq_m2b_hc1.ls(cov=white) delta_u c g_pib d_t2 d_t3 d_t4 d_covid
equation eq_m2b_hac.ls(cov=hac, covkern=bartlett, covbw=4) delta_u c g_pib d_t2 d_t3 d_t4 d_covid

equation eq_m2b_desest_ols.ls delta_u c g_pib_desest d_t2 d_t3 d_t4 d_covid
equation eq_m2b_desest_hc1.ls(cov=white) delta_u c g_pib_desest d_t2 d_t3 d_t4 d_covid
equation eq_m2b_desest_hac.ls(cov=hac, covkern=bartlett, covbw=4) delta_u c g_pib_desest d_t2 d_t3 d_t4 d_covid

equation eq_m3_asym_hac.ls(cov=hac, covkern=bartlett, covbw=4) delta_u c g_pos_desest g_neg_desest d_t2 d_t3 d_t4 d_covid
freeze(tab_wald_asym) eq_m3_asym_hac.wald c(2)=c(3)

' 5. Diagnosticos sobre modelo principal M2b_desest
freeze(tab_diag_bg1) eq_m2b_desest_ols.auto(1)
freeze(tab_diag_bg4) eq_m2b_desest_ols.auto(4)
freeze(tab_diag_bp) eq_m2b_desest_ols.hettest(type=bpg) c g_pib_desest d_t2 d_t3 d_t4 d_covid
freeze(tab_diag_jb) eq_m2b_desest_ols.hist
freeze(tab_diag_reset) eq_m2b_desest_ols.reset(2)
freeze(tab_diag_vif) eq_m2b_desest_ols.varinf

' 6. Sensibilidad, estabilidad, dinamica M4 y replica Fleisman
equation eq_m4_dyn_hac.ls(cov=hac, covkern=bartlett, covbw=4) delta_u c g_pib_desest g_pib_desest(-1) delta_u(-1) d_t2 d_t3 d_t4 d_covid
freeze(tab_wald_m4) eq_m4_dyn_hac.wald c(3)=0, c(4)=0

equation eq_chow_2016t3.ls(cov=hac, covkern=bartlett, covbw=4) delta_u c g_pib_desest d_post16 g_pib_desest*d_post16 d_t2 d_t3 d_t4 d_covid
freeze(tab_wald_chow) eq_chow_2016t3.wald c(3)=0, c(4)=0

smpl 2004q2 2020q1 2020q4 2023q4
equation eq_s1c_sin_covid.ls(cov=hac, covkern=bartlett, covbw=4) delta_u c g_pib_desest d_t2 d_t3 d_t4

smpl 2016q3 2023q4
equation eq_s3b_post2016.ls(cov=hac, covkern=bartlett, covbw=4) delta_u c g_pib_desest d_t2 d_t3 d_t4 d_covid

smpl 2005q1 2021q2
equation eq_replica_fleisman.ls(cov=white) delta_u_imp c g_pib d_t2 d_t3 d_t4

' 7. Graficos dentro del workfile
smpl 2004q1 2023q4
freeze(graf_pib_desest) pib_desest.line
freeze(graf_desempleo) desempleo.line
smpl 2004q2 2023q4
group grp_okun g_pib_desest delta_u
freeze(graf_dispersion_okun) grp_okun.scat(ab=regression)

' 8. Tabla resumen para verificacion cruzada contra R
table tab_comparacion_r
tab_comparacion_r(1,1) = "modelo"
tab_comparacion_r(1,2) = "parametro"
tab_comparacion_r(1,3) = "estimacion"
tab_comparacion_r(1,4) = "se"
tab_comparacion_r(1,5) = "r2"
tab_comparacion_r(1,6) = "r2_adj"
tab_comparacion_r(1,7) = "n"

tab_comparacion_r(2,1) = "M1_OLS"
tab_comparacion_r(2,2) = "g_pib"
tab_comparacion_r(2,3) = eq_m1_ols.@coefs(2)
tab_comparacion_r(2,4) = eq_m1_ols.@stderrs(2)
tab_comparacion_r(2,5) = eq_m1_ols.@r2
tab_comparacion_r(2,6) = eq_m1_ols.@rbar2
tab_comparacion_r(2,7) = eq_m1_ols.@regobs

tab_comparacion_r(3,1) = "M2a_OLS"
tab_comparacion_r(3,2) = "g_pib"
tab_comparacion_r(3,3) = eq_m2a_ols.@coefs(2)
tab_comparacion_r(3,4) = eq_m2a_ols.@stderrs(2)
tab_comparacion_r(3,5) = eq_m2a_ols.@r2
tab_comparacion_r(3,6) = eq_m2a_ols.@rbar2
tab_comparacion_r(3,7) = eq_m2a_ols.@regobs

tab_comparacion_r(4,1) = "M2b_HC1"
tab_comparacion_r(4,2) = "g_pib"
tab_comparacion_r(4,3) = eq_m2b_hc1.@coefs(2)
tab_comparacion_r(4,4) = eq_m2b_hc1.@stderrs(2)
tab_comparacion_r(4,5) = eq_m2b_hc1.@r2
tab_comparacion_r(4,6) = eq_m2b_hc1.@rbar2
tab_comparacion_r(4,7) = eq_m2b_hc1.@regobs

tab_comparacion_r(5,1) = "M2b_desest_HC1"
tab_comparacion_r(5,2) = "g_pib_desest"
tab_comparacion_r(5,3) = eq_m2b_desest_hc1.@coefs(2)
tab_comparacion_r(5,4) = eq_m2b_desest_hc1.@stderrs(2)
tab_comparacion_r(5,5) = eq_m2b_desest_hc1.@r2
tab_comparacion_r(5,6) = eq_m2b_desest_hc1.@rbar2
tab_comparacion_r(5,7) = eq_m2b_desest_hc1.@regobs

tab_comparacion_r(6,1) = "M2b_desest_HAC"
tab_comparacion_r(6,2) = "g_pib_desest"
tab_comparacion_r(6,3) = eq_m2b_desest_hac.@coefs(2)
tab_comparacion_r(6,4) = eq_m2b_desest_hac.@stderrs(2)
tab_comparacion_r(6,5) = eq_m2b_desest_hac.@r2
tab_comparacion_r(6,6) = eq_m2b_desest_hac.@rbar2
tab_comparacion_r(6,7) = eq_m2b_desest_hac.@regobs

tab_comparacion_r(7,1) = "M3_pos_HAC"
tab_comparacion_r(7,2) = "g_pos_desest"
tab_comparacion_r(7,3) = eq_m3_asym_hac.@coefs(2)
tab_comparacion_r(7,4) = eq_m3_asym_hac.@stderrs(2)
tab_comparacion_r(7,5) = eq_m3_asym_hac.@r2
tab_comparacion_r(7,6) = eq_m3_asym_hac.@rbar2
tab_comparacion_r(7,7) = eq_m3_asym_hac.@regobs

tab_comparacion_r(8,1) = "M3_neg_HAC"
tab_comparacion_r(8,2) = "g_neg_desest"
tab_comparacion_r(8,3) = eq_m3_asym_hac.@coefs(3)
tab_comparacion_r(8,4) = eq_m3_asym_hac.@stderrs(3)
tab_comparacion_r(8,5) = eq_m3_asym_hac.@r2
tab_comparacion_r(8,6) = eq_m3_asym_hac.@rbar2
tab_comparacion_r(8,7) = eq_m3_asym_hac.@regobs

tab_comparacion_r(9,1) = "M4_desest_beta0"
tab_comparacion_r(9,2) = "g_pib_desest"
tab_comparacion_r(9,3) = eq_m4_dyn_hac.@coefs(2)
tab_comparacion_r(9,4) = eq_m4_dyn_hac.@stderrs(2)
tab_comparacion_r(9,5) = eq_m4_dyn_hac.@r2
tab_comparacion_r(9,6) = eq_m4_dyn_hac.@rbar2
tab_comparacion_r(9,7) = eq_m4_dyn_hac.@regobs

tab_comparacion_r(10,1) = "S1c_sin_covid"
tab_comparacion_r(10,2) = "g_pib_desest"
tab_comparacion_r(10,3) = eq_s1c_sin_covid.@coefs(2)
tab_comparacion_r(10,4) = eq_s1c_sin_covid.@stderrs(2)
tab_comparacion_r(10,5) = eq_s1c_sin_covid.@r2
tab_comparacion_r(10,6) = eq_s1c_sin_covid.@rbar2
tab_comparacion_r(10,7) = eq_s1c_sin_covid.@regobs

tab_comparacion_r(11,1) = "S3b_post2016"
tab_comparacion_r(11,2) = "g_pib_desest"
tab_comparacion_r(11,3) = eq_s3b_post2016.@coefs(2)
tab_comparacion_r(11,4) = eq_s3b_post2016.@stderrs(2)
tab_comparacion_r(11,5) = eq_s3b_post2016.@r2
tab_comparacion_r(11,6) = eq_s3b_post2016.@rbar2
tab_comparacion_r(11,7) = eq_s3b_post2016.@regobs

tab_comparacion_r(12,1) = "Replica_Fleisman"
tab_comparacion_r(12,2) = "g_pib"
tab_comparacion_r(12,3) = eq_replica_fleisman.@coefs(2)
tab_comparacion_r(12,4) = eq_replica_fleisman.@stderrs(2)
tab_comparacion_r(12,5) = eq_replica_fleisman.@r2
tab_comparacion_r(12,6) = eq_replica_fleisman.@rbar2
tab_comparacion_r(12,7) = eq_replica_fleisman.@regobs

tab_comparacion_r.save(t=csv) "eviews_resultados.csv"
wfsave(2) "okun_argentina_2004_2023.wf1"
logsave "eviews_run.log"
close @all
exit
