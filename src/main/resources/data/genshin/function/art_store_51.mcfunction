scoreboard players operation @s genshin_ai51_set = @s genshin_gset
scoreboard players operation @s genshin_ai51_slot = @s genshin_gslot
scoreboard players operation @s genshin_ai51_main = @s genshin_gmain
scoreboard players operation @s genshin_ai51_lv = @s genshin_glv
scoreboard players operation @s genshin_ai51_n = @s genshin_gn
scoreboard players operation @s genshin_ai51_s1 = @s genshin_gs1
scoreboard players operation @s genshin_ai51_s2 = @s genshin_gs2
scoreboard players operation @s genshin_ai51_s3 = @s genshin_gs3
scoreboard players operation @s genshin_ai51_s4 = @s genshin_gs4
scoreboard players operation @s genshin_ai51_v1 = @s genshin_gv1
scoreboard players operation @s genshin_ai51_v2 = @s genshin_gv2
scoreboard players operation @s genshin_ai51_v3 = @s genshin_gv3
scoreboard players operation @s genshin_ai51_v4 = @s genshin_gv4
scoreboard players operation @s genshin_ai51_kind = @s genshin_gset
scoreboard players remove @s genshin_ai51_kind 1
scoreboard players set #k genshin_const 5
scoreboard players operation @s genshin_ai51_kind *= #k genshin_const
scoreboard players operation @s genshin_ai51_kind += @s genshin_gslot
scoreboard players set @s genshin_ai51_eqby 0
scoreboard players set @s genshin_galloc 51
function genshin:art_setmv_51
function genshin:art_found_msg
