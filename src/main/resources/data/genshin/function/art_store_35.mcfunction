scoreboard players operation @s genshin_ai35_set = @s genshin_gset
scoreboard players operation @s genshin_ai35_slot = @s genshin_gslot
scoreboard players operation @s genshin_ai35_main = @s genshin_gmain
scoreboard players operation @s genshin_ai35_lv = @s genshin_glv
scoreboard players operation @s genshin_ai35_n = @s genshin_gn
scoreboard players operation @s genshin_ai35_s1 = @s genshin_gs1
scoreboard players operation @s genshin_ai35_s2 = @s genshin_gs2
scoreboard players operation @s genshin_ai35_s3 = @s genshin_gs3
scoreboard players operation @s genshin_ai35_s4 = @s genshin_gs4
scoreboard players operation @s genshin_ai35_v1 = @s genshin_gv1
scoreboard players operation @s genshin_ai35_v2 = @s genshin_gv2
scoreboard players operation @s genshin_ai35_v3 = @s genshin_gv3
scoreboard players operation @s genshin_ai35_v4 = @s genshin_gv4
scoreboard players operation @s genshin_ai35_kind = @s genshin_gset
scoreboard players remove @s genshin_ai35_kind 1
scoreboard players set #k genshin_const 5
scoreboard players operation @s genshin_ai35_kind *= #k genshin_const
scoreboard players operation @s genshin_ai35_kind += @s genshin_gslot
scoreboard players set @s genshin_ai35_eqby 0
scoreboard players set @s genshin_galloc 35
function genshin:art_setmv_35
function genshin:art_found_msg
