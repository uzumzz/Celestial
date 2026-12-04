function genshin:wep_col_fischl
scoreboard players add @s genshin_lv_fischl 0
scoreboard players add @s genshin_cons_fischl 0
scoreboard players add @s genshin_eq1_fischl 0
scoreboard players add @s genshin_eq2_fischl 0
scoreboard players add @s genshin_eq3_fischl 0
scoreboard players add @s genshin_eq4_fischl 0
scoreboard players add @s genshin_eq5_fischl 0
scoreboard players set @s genshin_acc1 0
scoreboard players set @s genshin_acc2 0
scoreboard players set @s genshin_acc3 0
scoreboard players set @s genshin_acc4 0
scoreboard players set @s genshin_acc5 0
scoreboard players set @s genshin_acc6 0
scoreboard players set @s genshin_acc7 0
scoreboard players set @s genshin_acc8 0
scoreboard players set @s genshin_acc9 0
scoreboard players set @s genshin_acc10 0
scoreboard players set @s genshin_acc11 0
scoreboard players set @s genshin_acc12 0
scoreboard players set @s genshin_acc13 0
scoreboard players set @s genshin_acc14 0
scoreboard players set @s genshin_acc15 0
scoreboard players set @s genshin_acc16 0
scoreboard players set @s genshin_acc17 0
scoreboard players set @s genshin_acc18 0
scoreboard players set @s genshin_acc19 0
scoreboard players set @s genshin_setc1 0
scoreboard players set @s genshin_setc2 0
scoreboard players set @s genshin_setc3 0
scoreboard players set @s genshin_setc4 0
scoreboard players set @s genshin_setc5 0
execute unless score @s genshin_eq1_fischl matches 0 run function genshin:art_col_fischl_1
execute if score @s genshin_eq1_fischl matches 0 run scoreboard players set @s genshin_eqset1_fischl 0
execute if score @s genshin_eq1_fischl matches 0 run scoreboard players set @s genshin_eqlv1_fischl 0
execute unless score @s genshin_eq2_fischl matches 0 run function genshin:art_col_fischl_2
execute if score @s genshin_eq2_fischl matches 0 run scoreboard players set @s genshin_eqset2_fischl 0
execute if score @s genshin_eq2_fischl matches 0 run scoreboard players set @s genshin_eqlv2_fischl 0
execute unless score @s genshin_eq3_fischl matches 0 run function genshin:art_col_fischl_3
execute if score @s genshin_eq3_fischl matches 0 run scoreboard players set @s genshin_eqset3_fischl 0
execute if score @s genshin_eq3_fischl matches 0 run scoreboard players set @s genshin_eqlv3_fischl 0
execute unless score @s genshin_eq4_fischl matches 0 run function genshin:art_col_fischl_4
execute if score @s genshin_eq4_fischl matches 0 run scoreboard players set @s genshin_eqset4_fischl 0
execute if score @s genshin_eq4_fischl matches 0 run scoreboard players set @s genshin_eqlv4_fischl 0
execute unless score @s genshin_eq5_fischl matches 0 run function genshin:art_col_fischl_5
execute if score @s genshin_eq5_fischl matches 0 run scoreboard players set @s genshin_eqset5_fischl 0
execute if score @s genshin_eq5_fischl matches 0 run scoreboard players set @s genshin_eqlv5_fischl 0
execute if score @s genshin_setc1 matches 2.. run scoreboard players add @s genshin_acc5 180
execute if score @s genshin_setc2 matches 2.. run scoreboard players add @s genshin_acc7 80
execute if score @s genshin_setc3 matches 2.. run scoreboard players add @s genshin_acc12 150
execute if score @s genshin_setc4 matches 2.. run scoreboard players add @s genshin_acc15 150
execute if score @s genshin_setc5 matches 2.. run scoreboard players add @s genshin_acc13 150
scoreboard players set @s genshin_setact_fischl 0
execute if score @s genshin_setc1 matches 2.. run scoreboard players add @s genshin_setact_fischl 1
scoreboard players operation @s genshin_setc1_fischl = @s genshin_setc1
execute if score @s genshin_setc2 matches 2.. run scoreboard players add @s genshin_setact_fischl 1
scoreboard players operation @s genshin_setc2_fischl = @s genshin_setc2
execute if score @s genshin_setc3 matches 2.. run scoreboard players add @s genshin_setact_fischl 1
scoreboard players operation @s genshin_setc3_fischl = @s genshin_setc3
execute if score @s genshin_setc4 matches 2.. run scoreboard players add @s genshin_setact_fischl 1
scoreboard players operation @s genshin_setc4_fischl = @s genshin_setc4
execute if score @s genshin_setc5 matches 2.. run scoreboard players add @s genshin_setact_fischl 1
scoreboard players operation @s genshin_setc5_fischl = @s genshin_setc5
scoreboard players operation @s genshin_ga = @s genshin_lv_fischl
execute if score @s genshin_ga matches ..0 run scoreboard players set @s genshin_ga 1
scoreboard players operation @s genshin_gf = @s genshin_ga
scoreboard players remove @s genshin_gf 1
scoreboard players set #k genshin_const 363
scoreboard players operation @s genshin_gf *= #k genshin_const
scoreboard players set #k genshin_const 39
scoreboard players operation @s genshin_gf /= #k genshin_const
scoreboard players operation @s genshin_gf2 = @s genshin_ga
scoreboard players remove @s genshin_gf2 1
scoreboard players set #k genshin_const 475
scoreboard players operation @s genshin_gf2 *= #k genshin_const
scoreboard players set #k genshin_const 39
scoreboard players operation @s genshin_gf2 /= #k genshin_const
execute if score @s genshin_ga matches 41.. run function genshin:stat_hi_fischl
scoreboard players operation @s genshin_hpb_fischl = @s genshin_gf
scoreboard players set #k genshin_const 8419
scoreboard players operation @s genshin_hpb_fischl *= #k genshin_const
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_hpb_fischl /= #k genshin_const
scoreboard players set #k genshin_const 770
scoreboard players operation @s genshin_hpb_fischl += #k genshin_const
scoreboard players operation @s genshin_atkb_fischl = @s genshin_gf
scoreboard players set #k genshin_const 224
scoreboard players operation @s genshin_atkb_fischl *= #k genshin_const
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_atkb_fischl /= #k genshin_const
scoreboard players set #k genshin_const 20
scoreboard players operation @s genshin_atkb_fischl += #k genshin_const
scoreboard players operation @s genshin_defb_fischl = @s genshin_gf
scoreboard players set #k genshin_const 544
scoreboard players operation @s genshin_defb_fischl *= #k genshin_const
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_defb_fischl /= #k genshin_const
scoreboard players set #k genshin_const 50
scoreboard players operation @s genshin_defb_fischl += #k genshin_const
scoreboard players operation @s genshin_atkb_fischl += @s genshin_gea
scoreboard players operation @s genshin_ahp_fischl = @s genshin_hpb_fischl
scoreboard players operation @s genshin_ahp_fischl *= @s genshin_acc4
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_ahp_fischl /= #k genshin_const
scoreboard players operation @s genshin_ahp_fischl += @s genshin_acc1
scoreboard players operation @s genshin_aatk_fischl = @s genshin_atkb_fischl
scoreboard players operation @s genshin_aatk_fischl *= @s genshin_acc5
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_aatk_fischl /= #k genshin_const
scoreboard players operation @s genshin_aatk_fischl += @s genshin_acc2
scoreboard players operation @s genshin_adef_fischl = @s genshin_defb_fischl
scoreboard players operation @s genshin_adef_fischl *= @s genshin_acc6
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_adef_fischl /= #k genshin_const
scoreboard players operation @s genshin_adef_fischl += @s genshin_acc3
scoreboard players operation @s genshin_aem_fischl = @s genshin_acc7
execute if score @s genshin_gei matches 4 run scoreboard players operation @s genshin_acc4 += @s genshin_ges
execute if score @s genshin_gei matches 5 run scoreboard players operation @s genshin_acc5 += @s genshin_ges
execute if score @s genshin_gei matches 6 run scoreboard players operation @s genshin_acc6 += @s genshin_ges
execute if score @s genshin_gei matches 7 run scoreboard players operation @s genshin_acc7 += @s genshin_ges
execute if score @s genshin_gei matches 8 run scoreboard players operation @s genshin_acc8 += @s genshin_ges
execute if score @s genshin_gei matches 9 run scoreboard players operation @s genshin_acc9 += @s genshin_ges
execute if score @s genshin_gei matches 10 run scoreboard players operation @s genshin_acc10 += @s genshin_ges
execute if score @s genshin_gei matches 19 run scoreboard players operation @s genshin_acc19 += @s genshin_ges
execute if score @s genshin_ga matches 41.. run scoreboard players add @s genshin_acc5 60
execute if score @s genshin_ga matches 51.. run scoreboard players add @s genshin_acc5 60
execute if score @s genshin_ga matches 71.. run scoreboard players add @s genshin_acc5 60
execute if score @s genshin_ga matches 81.. run scoreboard players add @s genshin_acc5 60
execute if score @s genshin_cons_fischl matches 1.. run scoreboard players add @s genshin_acc9 80
execute if score @s genshin_cons_fischl matches 2.. run scoreboard players add @s genshin_acc15 100
execute if score @s genshin_cons_fischl matches 4.. run scoreboard players add @s genshin_acc8 100
execute if score @s genshin_cons_fischl matches 6.. run scoreboard players add @s genshin_acc10 300
scoreboard players operation @s genshin_gtmp = @s genshin_hpb_fischl
scoreboard players operation @s genshin_gtmp *= @s genshin_acc4
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_gtmp /= #k genshin_const
scoreboard players operation @s genshin_gtmp += @s genshin_acc1
scoreboard players operation @s genshin_hpx_fischl = @s genshin_gtmp
scoreboard players operation @s genshin_hp_fischl = @s genshin_hpb_fischl
scoreboard players operation @s genshin_hp_fischl += @s genshin_gtmp
scoreboard players operation @s genshin_gtmp = @s genshin_atkb_fischl
scoreboard players operation @s genshin_gtmp *= @s genshin_acc5
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_gtmp /= #k genshin_const
scoreboard players operation @s genshin_gtmp += @s genshin_acc2
scoreboard players operation @s genshin_atkx_fischl = @s genshin_gtmp
scoreboard players operation @s genshin_atk_fischl = @s genshin_atkb_fischl
scoreboard players operation @s genshin_atk_fischl += @s genshin_gtmp
scoreboard players operation @s genshin_gtmp = @s genshin_defb_fischl
scoreboard players operation @s genshin_gtmp *= @s genshin_acc6
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_gtmp /= #k genshin_const
scoreboard players operation @s genshin_gtmp += @s genshin_acc3
scoreboard players operation @s genshin_defx_fischl = @s genshin_gtmp
scoreboard players operation @s genshin_df_fischl = @s genshin_defb_fischl
scoreboard players operation @s genshin_df_fischl += @s genshin_gtmp
scoreboard players operation @s genshin_em_fischl = @s genshin_acc7
scoreboard players operation @s genshin_cr_fischl = @s genshin_acc9
scoreboard players add @s genshin_cr_fischl 50
scoreboard players operation @s genshin_cd_fischl = @s genshin_acc10
scoreboard players add @s genshin_cd_fischl 500
scoreboard players operation @s genshin_er_fischl = @s genshin_acc8
scoreboard players add @s genshin_er_fischl 1000
scoreboard players operation @s genshin_heal_fischl = @s genshin_acc11
scoreboard players operation @s genshin_dpyro_fischl = @s genshin_acc12
scoreboard players operation @s genshin_dhydro_fischl = @s genshin_acc13
scoreboard players operation @s genshin_ddendro_fischl = @s genshin_acc14
scoreboard players operation @s genshin_delectro_fischl = @s genshin_acc15
scoreboard players operation @s genshin_danemo_fischl = @s genshin_acc16
scoreboard players operation @s genshin_dcryo_fischl = @s genshin_acc17
scoreboard players operation @s genshin_dgeo_fischl = @s genshin_acc18
scoreboard players operation @s genshin_dphys_fischl = @s genshin_acc19
scoreboard players operation @s genshin_crw_fischl = @s genshin_cr_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_crw_fischl /= #k genshin_const
scoreboard players operation @s genshin_crt_fischl = @s genshin_cr_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_crt_fischl %= #k genshin_const
scoreboard players operation @s genshin_cdw_fischl = @s genshin_cd_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_cdw_fischl /= #k genshin_const
scoreboard players operation @s genshin_cdt_fischl = @s genshin_cd_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_cdt_fischl %= #k genshin_const
scoreboard players operation @s genshin_erw_fischl = @s genshin_er_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_erw_fischl /= #k genshin_const
scoreboard players operation @s genshin_ert_fischl = @s genshin_er_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_ert_fischl %= #k genshin_const
scoreboard players operation @s genshin_healw_fischl = @s genshin_heal_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_healw_fischl /= #k genshin_const
scoreboard players operation @s genshin_healt_fischl = @s genshin_heal_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_healt_fischl %= #k genshin_const
scoreboard players operation @s genshin_dpyrow_fischl = @s genshin_dpyro_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dpyrow_fischl /= #k genshin_const
scoreboard players operation @s genshin_dpyrot_fischl = @s genshin_dpyro_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dpyrot_fischl %= #k genshin_const
scoreboard players operation @s genshin_dhydrow_fischl = @s genshin_dhydro_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dhydrow_fischl /= #k genshin_const
scoreboard players operation @s genshin_dhydrot_fischl = @s genshin_dhydro_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dhydrot_fischl %= #k genshin_const
scoreboard players operation @s genshin_ddendrow_fischl = @s genshin_ddendro_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_ddendrow_fischl /= #k genshin_const
scoreboard players operation @s genshin_ddendrot_fischl = @s genshin_ddendro_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_ddendrot_fischl %= #k genshin_const
scoreboard players operation @s genshin_delectrow_fischl = @s genshin_delectro_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_delectrow_fischl /= #k genshin_const
scoreboard players operation @s genshin_delectrot_fischl = @s genshin_delectro_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_delectrot_fischl %= #k genshin_const
scoreboard players operation @s genshin_danemow_fischl = @s genshin_danemo_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_danemow_fischl /= #k genshin_const
scoreboard players operation @s genshin_danemot_fischl = @s genshin_danemo_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_danemot_fischl %= #k genshin_const
scoreboard players operation @s genshin_dcryow_fischl = @s genshin_dcryo_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dcryow_fischl /= #k genshin_const
scoreboard players operation @s genshin_dcryot_fischl = @s genshin_dcryo_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dcryot_fischl %= #k genshin_const
scoreboard players operation @s genshin_dgeow_fischl = @s genshin_dgeo_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dgeow_fischl /= #k genshin_const
scoreboard players operation @s genshin_dgeot_fischl = @s genshin_dgeo_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dgeot_fischl %= #k genshin_const
scoreboard players operation @s genshin_dphysw_fischl = @s genshin_dphys_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dphysw_fischl /= #k genshin_const
scoreboard players operation @s genshin_dphyst_fischl = @s genshin_dphys_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dphyst_fischl %= #k genshin_const
scoreboard players set @s genshin_phase_fischl 1
execute if score @s genshin_ga matches 21.. run scoreboard players add @s genshin_phase_fischl 1
execute if score @s genshin_ga matches 41.. run scoreboard players add @s genshin_phase_fischl 1
execute if score @s genshin_ga matches 51.. run scoreboard players add @s genshin_phase_fischl 1
execute if score @s genshin_ga matches 61.. run scoreboard players add @s genshin_phase_fischl 1
execute if score @s genshin_ga matches 71.. run scoreboard players add @s genshin_phase_fischl 1
execute if score @s genshin_ga matches 81.. run scoreboard players add @s genshin_phase_fischl 1
scoreboard players add @s genshin_tl1_fischl 0
execute if score @s genshin_tl1_fischl matches ..0 run scoreboard players set @s genshin_tl1_fischl 1
scoreboard players add @s genshin_tl2_fischl 0
execute if score @s genshin_tl2_fischl matches ..0 run scoreboard players set @s genshin_tl2_fischl 1
scoreboard players add @s genshin_tl3_fischl 0
execute if score @s genshin_tl3_fischl matches ..0 run scoreboard players set @s genshin_tl3_fischl 1
scoreboard players operation @s genshin_ta_fischl = @s genshin_tl1_fischl
scoreboard players operation @s genshin_ts_fischl = @s genshin_tl2_fischl
scoreboard players operation @s genshin_tb_fischl = @s genshin_tl3_fischl
execute if score @s genshin_cons_fischl matches 3.. run scoreboard players add @s genshin_ts_fischl 3
execute if score @s genshin_cons_fischl matches 5.. run scoreboard players add @s genshin_tb_fischl 3
scoreboard players operation @s genshin_xhp_fischl = @s genshin_hpx_fischl
scoreboard players operation @s genshin_xatk_fischl = @s genshin_atkx_fischl
function genshin:cview_fischl
function genshin:tal_view_fischl
