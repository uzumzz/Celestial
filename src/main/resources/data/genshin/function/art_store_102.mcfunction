scoreboard players operation @s genshin_ai102_set = @s genshin_gset
scoreboard players operation @s genshin_ai102_slot = @s genshin_gslot
scoreboard players operation @s genshin_ai102_main = @s genshin_gmain
scoreboard players operation @s genshin_ai102_lv = @s genshin_glv
scoreboard players operation @s genshin_ai102_n = @s genshin_gn
scoreboard players operation @s genshin_ai102_s1 = @s genshin_gs1
scoreboard players operation @s genshin_ai102_s2 = @s genshin_gs2
scoreboard players operation @s genshin_ai102_s3 = @s genshin_gs3
scoreboard players operation @s genshin_ai102_s4 = @s genshin_gs4
scoreboard players operation @s genshin_ai102_v1 = @s genshin_gv1
scoreboard players operation @s genshin_ai102_v2 = @s genshin_gv2
scoreboard players operation @s genshin_ai102_v3 = @s genshin_gv3
scoreboard players operation @s genshin_ai102_v4 = @s genshin_gv4
scoreboard players operation @s genshin_ai102_kind = @s genshin_gset
scoreboard players remove @s genshin_ai102_kind 1
scoreboard players set #k genshin_const 5
scoreboard players operation @s genshin_ai102_kind *= #k genshin_const
scoreboard players operation @s genshin_ai102_kind += @s genshin_gslot
scoreboard players set @s genshin_ai102_eqby 0
scoreboard players set @s genshin_galloc 102
function genshin:art_setmv_102
function genshin:art_found_msg
