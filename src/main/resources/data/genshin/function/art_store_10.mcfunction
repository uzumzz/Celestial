scoreboard players operation @s genshin_ai10_set = @s genshin_gset
scoreboard players operation @s genshin_ai10_slot = @s genshin_gslot
scoreboard players operation @s genshin_ai10_main = @s genshin_gmain
scoreboard players operation @s genshin_ai10_lv = @s genshin_glv
scoreboard players operation @s genshin_ai10_n = @s genshin_gn
scoreboard players operation @s genshin_ai10_s1 = @s genshin_gs1
scoreboard players operation @s genshin_ai10_s2 = @s genshin_gs2
scoreboard players operation @s genshin_ai10_s3 = @s genshin_gs3
scoreboard players operation @s genshin_ai10_s4 = @s genshin_gs4
scoreboard players operation @s genshin_ai10_v1 = @s genshin_gv1
scoreboard players operation @s genshin_ai10_v2 = @s genshin_gv2
scoreboard players operation @s genshin_ai10_v3 = @s genshin_gv3
scoreboard players operation @s genshin_ai10_v4 = @s genshin_gv4
scoreboard players operation @s genshin_ai10_kind = @s genshin_gset
scoreboard players remove @s genshin_ai10_kind 1
scoreboard players set #k genshin_const 5
scoreboard players operation @s genshin_ai10_kind *= #k genshin_const
scoreboard players operation @s genshin_ai10_kind += @s genshin_gslot
scoreboard players set @s genshin_ai10_eqby 0
scoreboard players set @s genshin_galloc 10
function genshin:art_setmv_10
function genshin:art_found_msg
