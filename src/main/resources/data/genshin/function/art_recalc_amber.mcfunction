function genshin:wep_col_amber
scoreboard players add @s genshin_lv_amber 0
scoreboard players add @s genshin_cons_amber 0
scoreboard players add @s genshin_eq1_amber 0
scoreboard players add @s genshin_eq2_amber 0
scoreboard players add @s genshin_eq3_amber 0
scoreboard players add @s genshin_eq4_amber 0
scoreboard players add @s genshin_eq5_amber 0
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
execute unless score @s genshin_eq1_amber matches 0 run function genshin:art_col_amber_1
execute if score @s genshin_eq1_amber matches 0 run scoreboard players set @s genshin_eqset1_amber 0
execute if score @s genshin_eq1_amber matches 0 run scoreboard players set @s genshin_eqlv1_amber 0
execute unless score @s genshin_eq2_amber matches 0 run function genshin:art_col_amber_2
execute if score @s genshin_eq2_amber matches 0 run scoreboard players set @s genshin_eqset2_amber 0
execute if score @s genshin_eq2_amber matches 0 run scoreboard players set @s genshin_eqlv2_amber 0
execute unless score @s genshin_eq3_amber matches 0 run function genshin:art_col_amber_3
execute if score @s genshin_eq3_amber matches 0 run scoreboard players set @s genshin_eqset3_amber 0
execute if score @s genshin_eq3_amber matches 0 run scoreboard players set @s genshin_eqlv3_amber 0
execute unless score @s genshin_eq4_amber matches 0 run function genshin:art_col_amber_4
execute if score @s genshin_eq4_amber matches 0 run scoreboard players set @s genshin_eqset4_amber 0
execute if score @s genshin_eq4_amber matches 0 run scoreboard players set @s genshin_eqlv4_amber 0
execute unless score @s genshin_eq5_amber matches 0 run function genshin:art_col_amber_5
execute if score @s genshin_eq5_amber matches 0 run scoreboard players set @s genshin_eqset5_amber 0
execute if score @s genshin_eq5_amber matches 0 run scoreboard players set @s genshin_eqlv5_amber 0
execute if score @s genshin_setc1 matches 2.. run scoreboard players add @s genshin_acc5 180
execute if score @s genshin_setc2 matches 2.. run scoreboard players add @s genshin_acc7 80
execute if score @s genshin_setc3 matches 2.. run scoreboard players add @s genshin_acc12 150
execute if score @s genshin_setc4 matches 2.. run scoreboard players add @s genshin_acc15 150
execute if score @s genshin_setc5 matches 2.. run scoreboard players add @s genshin_acc13 150
scoreboard players set @s genshin_setact_amber 0
execute if score @s genshin_setc1 matches 2.. run scoreboard players add @s genshin_setact_amber 1
scoreboard players operation @s genshin_setc1_amber = @s genshin_setc1
execute if score @s genshin_setc2 matches 2.. run scoreboard players add @s genshin_setact_amber 1
scoreboard players operation @s genshin_setc2_amber = @s genshin_setc2
execute if score @s genshin_setc3 matches 2.. run scoreboard players add @s genshin_setact_amber 1
scoreboard players operation @s genshin_setc3_amber = @s genshin_setc3
execute if score @s genshin_setc4 matches 2.. run scoreboard players add @s genshin_setact_amber 1
scoreboard players operation @s genshin_setc4_amber = @s genshin_setc4
execute if score @s genshin_setc5 matches 2.. run scoreboard players add @s genshin_setact_amber 1
scoreboard players operation @s genshin_setc5_amber = @s genshin_setc5
scoreboard players operation @s genshin_ga = @s genshin_lv_amber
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
execute if score @s genshin_ga matches 41.. run function genshin:stat_hi_amber
scoreboard players operation @s genshin_hpb_amber = @s genshin_gf
scoreboard players set #k genshin_const 8668
scoreboard players operation @s genshin_hpb_amber *= #k genshin_const
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_hpb_amber /= #k genshin_const
scoreboard players set #k genshin_const 793
scoreboard players operation @s genshin_hpb_amber += #k genshin_const
scoreboard players operation @s genshin_atkb_amber = @s genshin_gf
scoreboard players set #k genshin_const 204
scoreboard players operation @s genshin_atkb_amber *= #k genshin_const
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_atkb_amber /= #k genshin_const
scoreboard players set #k genshin_const 19
scoreboard players operation @s genshin_atkb_amber += #k genshin_const
scoreboard players operation @s genshin_defb_amber = @s genshin_gf
scoreboard players set #k genshin_const 551
scoreboard players operation @s genshin_defb_amber *= #k genshin_const
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_defb_amber /= #k genshin_const
scoreboard players set #k genshin_const 50
scoreboard players operation @s genshin_defb_amber += #k genshin_const
scoreboard players operation @s genshin_atkb_amber += @s genshin_gea
scoreboard players operation @s genshin_ahp_amber = @s genshin_hpb_amber
scoreboard players operation @s genshin_ahp_amber *= @s genshin_acc4
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_ahp_amber /= #k genshin_const
scoreboard players operation @s genshin_ahp_amber += @s genshin_acc1
scoreboard players operation @s genshin_aatk_amber = @s genshin_atkb_amber
scoreboard players operation @s genshin_aatk_amber *= @s genshin_acc5
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_aatk_amber /= #k genshin_const
scoreboard players operation @s genshin_aatk_amber += @s genshin_acc2
scoreboard players operation @s genshin_adef_amber = @s genshin_defb_amber
scoreboard players operation @s genshin_adef_amber *= @s genshin_acc6
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_adef_amber /= #k genshin_const
scoreboard players operation @s genshin_adef_amber += @s genshin_acc3
scoreboard players operation @s genshin_aem_amber = @s genshin_acc7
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
scoreboard players operation @s genshin_gtmp = @s genshin_hpb_amber
scoreboard players operation @s genshin_gtmp *= @s genshin_acc4
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_gtmp /= #k genshin_const
scoreboard players operation @s genshin_gtmp += @s genshin_acc1
scoreboard players operation @s genshin_hpx_amber = @s genshin_gtmp
scoreboard players operation @s genshin_hp_amber = @s genshin_hpb_amber
scoreboard players operation @s genshin_hp_amber += @s genshin_gtmp
scoreboard players operation @s genshin_gtmp = @s genshin_atkb_amber
scoreboard players operation @s genshin_gtmp *= @s genshin_acc5
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_gtmp /= #k genshin_const
scoreboard players operation @s genshin_gtmp += @s genshin_acc2
scoreboard players operation @s genshin_atkx_amber = @s genshin_gtmp
scoreboard players operation @s genshin_atk_amber = @s genshin_atkb_amber
scoreboard players operation @s genshin_atk_amber += @s genshin_gtmp
scoreboard players operation @s genshin_gtmp = @s genshin_defb_amber
scoreboard players operation @s genshin_gtmp *= @s genshin_acc6
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_gtmp /= #k genshin_const
scoreboard players operation @s genshin_gtmp += @s genshin_acc3
scoreboard players operation @s genshin_defx_amber = @s genshin_gtmp
scoreboard players operation @s genshin_df_amber = @s genshin_defb_amber
scoreboard players operation @s genshin_df_amber += @s genshin_gtmp
scoreboard players operation @s genshin_em_amber = @s genshin_acc7
scoreboard players operation @s genshin_cr_amber = @s genshin_acc9
scoreboard players add @s genshin_cr_amber 50
scoreboard players operation @s genshin_cd_amber = @s genshin_acc10
scoreboard players add @s genshin_cd_amber 500
scoreboard players operation @s genshin_er_amber = @s genshin_acc8
scoreboard players add @s genshin_er_amber 1000
scoreboard players operation @s genshin_heal_amber = @s genshin_acc11
scoreboard players operation @s genshin_dpyro_amber = @s genshin_acc12
scoreboard players operation @s genshin_dhydro_amber = @s genshin_acc13
scoreboard players operation @s genshin_ddendro_amber = @s genshin_acc14
scoreboard players operation @s genshin_delectro_amber = @s genshin_acc15
scoreboard players operation @s genshin_danemo_amber = @s genshin_acc16
scoreboard players operation @s genshin_dcryo_amber = @s genshin_acc17
scoreboard players operation @s genshin_dgeo_amber = @s genshin_acc18
scoreboard players operation @s genshin_dphys_amber = @s genshin_acc19
scoreboard players operation @s genshin_crw_amber = @s genshin_cr_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_crw_amber /= #k genshin_const
scoreboard players operation @s genshin_crt_amber = @s genshin_cr_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_crt_amber %= #k genshin_const
scoreboard players operation @s genshin_cdw_amber = @s genshin_cd_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_cdw_amber /= #k genshin_const
scoreboard players operation @s genshin_cdt_amber = @s genshin_cd_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_cdt_amber %= #k genshin_const
scoreboard players operation @s genshin_erw_amber = @s genshin_er_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_erw_amber /= #k genshin_const
scoreboard players operation @s genshin_ert_amber = @s genshin_er_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_ert_amber %= #k genshin_const
scoreboard players operation @s genshin_healw_amber = @s genshin_heal_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_healw_amber /= #k genshin_const
scoreboard players operation @s genshin_healt_amber = @s genshin_heal_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_healt_amber %= #k genshin_const
scoreboard players operation @s genshin_dpyrow_amber = @s genshin_dpyro_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dpyrow_amber /= #k genshin_const
scoreboard players operation @s genshin_dpyrot_amber = @s genshin_dpyro_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dpyrot_amber %= #k genshin_const
scoreboard players operation @s genshin_dhydrow_amber = @s genshin_dhydro_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dhydrow_amber /= #k genshin_const
scoreboard players operation @s genshin_dhydrot_amber = @s genshin_dhydro_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dhydrot_amber %= #k genshin_const
scoreboard players operation @s genshin_ddendrow_amber = @s genshin_ddendro_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_ddendrow_amber /= #k genshin_const
scoreboard players operation @s genshin_ddendrot_amber = @s genshin_ddendro_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_ddendrot_amber %= #k genshin_const
scoreboard players operation @s genshin_delectrow_amber = @s genshin_delectro_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_delectrow_amber /= #k genshin_const
scoreboard players operation @s genshin_delectrot_amber = @s genshin_delectro_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_delectrot_amber %= #k genshin_const
scoreboard players operation @s genshin_danemow_amber = @s genshin_danemo_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_danemow_amber /= #k genshin_const
scoreboard players operation @s genshin_danemot_amber = @s genshin_danemo_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_danemot_amber %= #k genshin_const
scoreboard players operation @s genshin_dcryow_amber = @s genshin_dcryo_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dcryow_amber /= #k genshin_const
scoreboard players operation @s genshin_dcryot_amber = @s genshin_dcryo_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dcryot_amber %= #k genshin_const
scoreboard players operation @s genshin_dgeow_amber = @s genshin_dgeo_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dgeow_amber /= #k genshin_const
scoreboard players operation @s genshin_dgeot_amber = @s genshin_dgeo_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dgeot_amber %= #k genshin_const
scoreboard players operation @s genshin_dphysw_amber = @s genshin_dphys_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dphysw_amber /= #k genshin_const
scoreboard players operation @s genshin_dphyst_amber = @s genshin_dphys_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_dphyst_amber %= #k genshin_const
scoreboard players set @s genshin_phase_amber 1
execute if score @s genshin_ga matches 21.. run scoreboard players add @s genshin_phase_amber 1
execute if score @s genshin_ga matches 41.. run scoreboard players add @s genshin_phase_amber 1
execute if score @s genshin_ga matches 51.. run scoreboard players add @s genshin_phase_amber 1
execute if score @s genshin_ga matches 61.. run scoreboard players add @s genshin_phase_amber 1
execute if score @s genshin_ga matches 71.. run scoreboard players add @s genshin_phase_amber 1
execute if score @s genshin_ga matches 81.. run scoreboard players add @s genshin_phase_amber 1
scoreboard players add @s genshin_tl1_amber 0
execute if score @s genshin_tl1_amber matches ..0 run scoreboard players set @s genshin_tl1_amber 1
scoreboard players add @s genshin_tl2_amber 0
execute if score @s genshin_tl2_amber matches ..0 run scoreboard players set @s genshin_tl2_amber 1
scoreboard players add @s genshin_tl3_amber 0
execute if score @s genshin_tl3_amber matches ..0 run scoreboard players set @s genshin_tl3_amber 1
scoreboard players operation @s genshin_ta_amber = @s genshin_tl1_amber
scoreboard players operation @s genshin_ts_amber = @s genshin_tl2_amber
scoreboard players operation @s genshin_tb_amber = @s genshin_tl3_amber
execute if score @s genshin_cons_amber matches 3.. run scoreboard players add @s genshin_ts_amber 3
execute if score @s genshin_cons_amber matches 5.. run scoreboard players add @s genshin_tb_amber 3
scoreboard players operation @s genshin_xhp_amber = @s genshin_hpx_amber
scoreboard players operation @s genshin_xatk_amber = @s genshin_atkx_amber
function genshin:cview_amber
function genshin:tal_view_amber
function genshin:na_calc_amber
