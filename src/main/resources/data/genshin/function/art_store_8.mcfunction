scoreboard players operation @s genshin_ai8_set = @s genshin_gset
scoreboard players operation @s genshin_ai8_slot = @s genshin_gslot
scoreboard players operation @s genshin_ai8_main = @s genshin_gmain
scoreboard players operation @s genshin_ai8_lv = @s genshin_glv
scoreboard players operation @s genshin_ai8_n = @s genshin_gn
scoreboard players operation @s genshin_ai8_s1 = @s genshin_gs1
scoreboard players operation @s genshin_ai8_s2 = @s genshin_gs2
scoreboard players operation @s genshin_ai8_s3 = @s genshin_gs3
scoreboard players operation @s genshin_ai8_s4 = @s genshin_gs4
scoreboard players operation @s genshin_ai8_v1 = @s genshin_gv1
scoreboard players operation @s genshin_ai8_v2 = @s genshin_gv2
scoreboard players operation @s genshin_ai8_v3 = @s genshin_gv3
scoreboard players operation @s genshin_ai8_v4 = @s genshin_gv4
scoreboard players operation @s genshin_ai8_kind = @s genshin_gset
scoreboard players remove @s genshin_ai8_kind 1
scoreboard players set #k genshin_const 5
scoreboard players operation @s genshin_ai8_kind *= #k genshin_const
scoreboard players operation @s genshin_ai8_kind += @s genshin_gslot
scoreboard players set @s genshin_ai8_eqby 0
scoreboard players set @s genshin_galloc 8
function genshin:art_setmv_8
function genshin:art_found_msg
