function genshin:wep_col_barbara
scoreboard players add @s genshin_lv_barbara 0
scoreboard players add @s genshin_cons_barbara 0
scoreboard players add @s genshin_eq1_barbara 0
scoreboard players add @s genshin_eq2_barbara 0
scoreboard players add @s genshin_eq3_barbara 0
scoreboard players add @s genshin_eq4_barbara 0
scoreboard players add @s genshin_eq5_barbara 0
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
execute unless score @s genshin_eq1_barbara matches 0 run function genshin:art_col_barbara_1
execute if score @s genshin_eq1_barbara matches 0 run scoreboard players set @s genshin_eqset1_barbara 0
execute if score @s genshin_eq1_barbara matches 0 run scoreboard players set @s genshin_eqlv1_barbara 0
execute unless score @s genshin_eq2_barbara matches 0 run function genshin:art_col_barbara_2
execute if score @s genshin_eq2_barbara matches 0 run scoreboard players set @s genshin_eqset2_barbara 0
execute if score @s genshin_eq2_barbara matches 0 run scoreboard players set @s genshin_eqlv2_barbara 0
execute unless score @s genshin_eq3_barbara matches 0 run function genshin:art_col_barbara_3
execute if score @s genshin_eq3_barbara matches 0 run scoreboard players set @s genshin_eqset3_barbara 0
execute if score @s genshin_eq3_barbara matches 0 run scoreboard players set @s genshin_eqlv3_barbara 0
execute unless score @s genshin_eq4_barbara matches 0 run function genshin:art_col_barbara_4
execute if score @s genshin_eq4_barbara matches 0 run scoreboard players set @s genshin_eqset4_barbara 0
execute if score @s genshin_eq4_barbara matches 0 run scoreboard players set @s genshin_eqlv4_barbara 0
execute unless score @s genshin_eq5_barbara matches 0 run function genshin:art_col_barbara_5
execute if score @s genshin_eq5_barbara matches 0 run scoreboard players set @s genshin_eqset5_barbara 0
execute if score @s genshin_eq5_barbara matches 0 run scoreboard players set @s genshin_eqlv5_barbara 0
execute if score @s genshin_setc1 matches 2.. run scoreboard players add @s genshin_acc5 180
execute if score @s genshin_setc2 matches 2.. run scoreboard players add @s genshin_acc7 80
execute if score @s genshin_setc3 matches 2.. run scoreboard players add @s genshin_acc12 150
execute if score @s genshin_setc4 matches 2.. run scoreboard players add @s genshin_acc15 150
execute if score @s genshin_setc5 matches 2.. run scoreboard players add @s genshin_acc13 150
scoreboard players set @s genshin_setact_barbara 0
execute if score @s genshin_setc1 matches 2.. run scoreboard players add @s genshin_setact_barbara 1
scoreboard players operation @s genshin_setc1_barbara = @s genshin_setc1
execute if score @s genshin_setc2 matches 2.. run scoreboard players add @s genshin_setact_barbara 1
scoreboard players operation @s genshin_setc2_barbara = @s genshin_setc2
execute if score @s genshin_setc3 matches 2.. run scoreboard players add @s genshin_setact_barbara 1
scoreboard players operation @s genshin_setc3_barbara = @s genshin_setc3
execute if score @s genshin_setc4 matches 2.. run scoreboard players add @s genshin_setact_barbara 1
scoreboard players operation @s genshin_setc4_barbara = @s genshin_setc4
execute if score @s genshin_setc5 matches 2.. run scoreboard players add @s genshin_setact_barbara 1
scoreboard players operation @s genshin_setc5_barbara = @s genshin_setc5
scoreboard players operation @s genshin_ga = @s genshin_lv_barbara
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
execute if score @s genshin_ga matches 41.. run function genshin:stat_hi_barbara
scoreboard players operation @s genshin_hpb_barbara = @s genshin_gf
scoreboard players set #k genshin_const 8966
scoreboard players operation @s genshin_hpb_barbara *= #k genshin_const
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_hpb_barbara /= #k genshin_const
scoreboard players set #k genshin_const 821
scoreboard players operation @s genshin_hpb_barbara += #k genshin_const
scoreboard players operation @s genshin_atkb_barbara = @s genshin_gf
scoreboard players set #k genshin_const 146
scoreboard players operation @s genshin_atkb_barbara *= #k genshin_const
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_atkb_barbara /= #k genshin_const
scoreboard players set #k genshin_const 13
scoreboard players operation @s genshin_atkb_barbara += #k genshin_const
scoreboard players operation @s genshin_defb_barbara = @s genshin_gf
scoreboard players set #k genshin_const 613
scoreboard players operation @s genshin_defb_barbara *= #k genshin_const
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_defb_barbara /= #k genshin_const
scoreboard players set #k genshin_const 56
scoreboard players operation @s genshin_defb_barbara += #k genshin_const
scoreboard players operation @s genshin_atkb_barbara += @s genshin_gea
scoreboard players operation @s genshin_ahp_barbara = @s genshin_hpb_barbara
scoreboard players operation @s genshin_ahp_barbara *= @s genshin_acc4
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_ahp_barbara /= #k genshin_const
scoreboard players operation @s genshin_ahp_barbara += @s genshin_acc1
scoreboard players operation @s genshin_aatk_barbara = @s genshin_atkb_barbara
scoreboard players operation @s genshin_aatk_barbara *= @s genshin_acc5
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_aatk_barbara /= #k genshin_const
scoreboard players operation @s genshin_aatk_barbara += @s genshin_acc2
scoreboard players operation @s genshin_adef_barbara = @s genshin_defb_barbara
scoreboard players operation @s genshin_adef_barbara *= @s genshin_acc6
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_adef_barbara /= #k genshin_const
scoreboard players operation @s genshin_adef_barbara += @s genshin_acc3
scoreboard players operation @s genshin_aem_barbara = @s genshin_acc7
execute if score @s genshin_gei matches 4 run scoreboard players operation @s genshin_acc4 += @s genshin_ges
execute if score @s genshin_gei matches 5 run scoreboard players operation @s genshin_acc5 += @s genshin_ges
execute if score @s genshin_gei matches 6 run scoreboard players operation @s genshin_acc6 += @s genshin_ges
execute if score @s genshin_gei matches 7 run scoreboard players operation @s genshin_acc7 += @s genshin_ges
execute if score @s genshin_gei matches 8 run scoreboard players operation @s genshin_acc8 += @s genshin_ges
execute if score @s genshin_gei matches 9 run scoreboard players operation @s genshin_acc9 += @s genshin_ges
execute if score @s genshin_gei matches 10 run scoreboard players operation @s genshin_acc10 += @s genshin_ges
execute if score @s genshin_gei matches 19 run scoreboard players operation @s genshin_acc19 += @s genshin_ges
execute if score @s genshin_ga matches 41.. run scoreboard players add @s genshin_acc4 60
execute if score @s genshin_ga matches 51.. run scoreboard players add @s genshin_acc4 60
execute if score @s genshin_ga matches 71.. run scoreboard players add @s genshin_acc4 60
execute if score @s genshin_ga matches 81.. run scoreboard players add @s genshin_acc4 60
execute if score @s genshin_cons_barbara matches 1.. run scoreboard players add @s genshin_acc8 100
execute if score @s genshin_cons_barbara matches 2.. run scoreboard players add @s genshin_acc11 100
execute if score @s genshin_cons_barbara matches 4.. run scoreboard players add @s genshin_acc7 40
execute if score @s genshin_cons_barbara matches 6.. run scoreboard players add @s genshin_acc13 200
scoreboard players operation @s genshin_gtmp = @s genshin_hpb_barbara
scoreboard players operation @s genshin_gtmp *= @s genshin_acc4
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_gtmp /= #k genshin_const
scoreboard players operation @s genshin_gtmp += @s genshin_acc1
scoreboard players operation @s genshin_hpx_barbara = @s genshin_gtmp
scoreboard players operation @s genshin_hp_barbara = @s genshin_hpb_barbara
scoreboard players operation @s genshin_hp_barbara += @s genshin_gtmp
scoreboard players operation @s genshin_gtmp = @s genshin_atkb_barbara
scoreboard players operation @s genshin_gtmp *= @s genshin_acc5
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_gtmp /= #k genshin_const
scoreboard players operation @s genshin_gtmp += @s genshin_acc2
scoreboard players operation @s genshin_atkx_barbara = @s genshin_gtmp
scoreboard players operation @s genshin_atk_barbara = @s genshin_atkb_barbara
scoreboard players operation @s genshin_atk_barbara += @s genshin_gtmp
scoreboard players operation @s genshin_gtmp = @s genshin_defb_barbara
scoreboard players operation @s genshin_gtmp *= @s genshin_acc6
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_gtmp /= #k genshin_const
scoreboard players operation @s genshin_gtmp += @s genshin_acc3
scoreboard players operation @s genshin_defx_barbara = @s genshin_gtmp
scoreboard players operation @s genshin_df_barbara = @s genshin_defb_barbara
scoreboard players operation @s genshin_df_barbara += @s genshin_gtmp
scoreboard players operation @s genshin_em_barbara = @s genshin_acc7
scoreboard players operation @s genshin_cr_barbara = @s genshin_acc9
scoreboard players add @s genshin_cr_barbara 50
scoreboard players operation @s genshin_cd_barbara = @s genshin_acc10
scoreboard players add @s genshin_cd_barbara 500
scoreboard players operation @s genshin_er_barbara = @s genshin_acc8
scoreboard players add @s genshin_er_barbara 1000
scoreboard players operation @s genshin_heal_barbara = @s genshin_acc11
scoreboard players operation @s genshin_dpyro_barbara = @s genshin_acc12
scoreboard players operation @s genshin_dhydro_barbara = @s genshin_acc13
scoreboard players operation @s genshin_ddendro_barbara = @s genshin_acc14
scoreboard players operation @s genshin_delectro_barbara = @s genshin_acc15
scoreboard players operation @s genshin_danemo_barbara = @s genshin_acc16
scoreboard players operation @s genshin_dcryo_barbara = @s genshin_acc17
scoreboard players operation @s genshin_dgeo_barbara = @s genshin_acc18
scoreboard players operation @s genshin_dphys_barbara = @s genshin_acc19
scoreboard players operation @s genshin_crw_barbara = @s genshin_cr_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_crw_barbara /= #k genshin_const
scoreboard players operation @s genshin_crt_barbara = @s genshin_cr_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_crt_barbara %= #k genshin_const
scoreboard players operation @s genshin_cdw_barbara = @s genshin_cd_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_cdw_barbara /= #k genshin_const
scoreboard players operation @s genshin_cdt_barbara = @s genshin_cd_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_cdt_barbara %= #k genshin_const
scoreboard players operation @s genshin_erw_barbara = @s genshin_er_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_erw_barbara /= #k genshin_const
scoreboard players operation @s genshin_ert_barbara = @s genshin_er_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_ert_barbara %= #k genshin_const
scoreboard players operation @s genshin_healw_barbara = @s genshin_heal_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_healw_barbara /= #k genshin_const
scoreboard players operation @s genshin_healt_barbara = @s genshin_heal_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_healt_barbara %= #k genshin_const
scoreboard players operation @s genshin_dpyrow_barbara = @s genshin_dpyro_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dpyrow_barbara /= #k genshin_const
scoreboard players operation @s genshin_dpyrot_barbara = @s genshin_dpyro_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dpyrot_barbara %= #k genshin_const
scoreboard players operation @s genshin_dhydrow_barbara = @s genshin_dhydro_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dhydrow_barbara /= #k genshin_const
scoreboard players operation @s genshin_dhydrot_barbara = @s genshin_dhydro_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dhydrot_barbara %= #k genshin_const
scoreboard players operation @s genshin_ddendrow_barbara = @s genshin_ddendro_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_ddendrow_barbara /= #k genshin_const
scoreboard players operation @s genshin_ddendrot_barbara = @s genshin_ddendro_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_ddendrot_barbara %= #k genshin_const
scoreboard players operation @s genshin_delectrow_barbara = @s genshin_delectro_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_delectrow_barbara /= #k genshin_const
scoreboard players operation @s genshin_delectrot_barbara = @s genshin_delectro_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_delectrot_barbara %= #k genshin_const
scoreboard players operation @s genshin_danemow_barbara = @s genshin_danemo_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_danemow_barbara /= #k genshin_const
scoreboard players operation @s genshin_danemot_barbara = @s genshin_danemo_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_danemot_barbara %= #k genshin_const
scoreboard players operation @s genshin_dcryow_barbara = @s genshin_dcryo_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dcryow_barbara /= #k genshin_const
scoreboard players operation @s genshin_dcryot_barbara = @s genshin_dcryo_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dcryot_barbara %= #k genshin_const
scoreboard players operation @s genshin_dgeow_barbara = @s genshin_dgeo_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dgeow_barbara /= #k genshin_const
scoreboard players operation @s genshin_dgeot_barbara = @s genshin_dgeo_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dgeot_barbara %= #k genshin_const
scoreboard players operation @s genshin_dphysw_barbara = @s genshin_dphys_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dphysw_barbara /= #k genshin_const
scoreboard players operation @s genshin_dphyst_barbara = @s genshin_dphys_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dphyst_barbara %= #k genshin_const
scoreboard players set @s genshin_phase_barbara 1
execute if score @s genshin_ga matches 21.. run scoreboard players add @s genshin_phase_barbara 1
execute if score @s genshin_ga matches 41.. run scoreboard players add @s genshin_phase_barbara 1
execute if score @s genshin_ga matches 51.. run scoreboard players add @s genshin_phase_barbara 1
execute if score @s genshin_ga matches 61.. run scoreboard players add @s genshin_phase_barbara 1
execute if score @s genshin_ga matches 71.. run scoreboard players add @s genshin_phase_barbara 1
execute if score @s genshin_ga matches 81.. run scoreboard players add @s genshin_phase_barbara 1
scoreboard players add @s genshin_tl1_barbara 0
execute if score @s genshin_tl1_barbara matches ..0 run scoreboard players set @s genshin_tl1_barbara 1
scoreboard players add @s genshin_tl2_barbara 0
execute if score @s genshin_tl2_barbara matches ..0 run scoreboard players set @s genshin_tl2_barbara 1
scoreboard players add @s genshin_tl3_barbara 0
execute if score @s genshin_tl3_barbara matches ..0 run scoreboard players set @s genshin_tl3_barbara 1
scoreboard players operation @s genshin_ta_barbara = @s genshin_tl1_barbara
scoreboard players operation @s genshin_ts_barbara = @s genshin_tl2_barbara
scoreboard players operation @s genshin_tb_barbara = @s genshin_tl3_barbara
execute if score @s genshin_cons_barbara matches 3.. run scoreboard players add @s genshin_ts_barbara 3
execute if score @s genshin_cons_barbara matches 5.. run scoreboard players add @s genshin_tb_barbara 3
scoreboard players operation @s genshin_xhp_barbara = @s genshin_hpx_barbara
scoreboard players operation @s genshin_xatk_barbara = @s genshin_atkx_barbara
function genshin:cview_barbara
function genshin:tal_view_barbara
