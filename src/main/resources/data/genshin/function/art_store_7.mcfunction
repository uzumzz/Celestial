scoreboard players operation @s genshin_ai7_set = @s genshin_gset
scoreboard players operation @s genshin_ai7_slot = @s genshin_gslot
scoreboard players operation @s genshin_ai7_main = @s genshin_gmain
scoreboard players operation @s genshin_ai7_lv = @s genshin_glv
scoreboard players operation @s genshin_ai7_n = @s genshin_gn
scoreboard players operation @s genshin_ai7_s1 = @s genshin_gs1
scoreboard players operation @s genshin_ai7_s2 = @s genshin_gs2
scoreboard players operation @s genshin_ai7_s3 = @s genshin_gs3
scoreboard players operation @s genshin_ai7_s4 = @s genshin_gs4
scoreboard players operation @s genshin_ai7_v1 = @s genshin_gv1
scoreboard players operation @s genshin_ai7_v2 = @s genshin_gv2
scoreboard players operation @s genshin_ai7_v3 = @s genshin_gv3
scoreboard players operation @s genshin_ai7_v4 = @s genshin_gv4
scoreboard players operation @s genshin_ai7_kind = @s genshin_gset
scoreboard players remove @s genshin_ai7_kind 1
scoreboard players set #k genshin_const 5
scoreboard players operation @s genshin_ai7_kind *= #k genshin_const
scoreboard players operation @s genshin_ai7_kind += @s genshin_gslot
scoreboard players set @s genshin_ai7_eqby 0
scoreboard players set @s genshin_galloc 7
function genshin:art_setmv_7
function genshin:art_found_msg
