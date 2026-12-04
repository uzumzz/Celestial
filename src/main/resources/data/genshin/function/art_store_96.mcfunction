scoreboard players operation @s genshin_ai96_set = @s genshin_gset
scoreboard players operation @s genshin_ai96_slot = @s genshin_gslot
scoreboard players operation @s genshin_ai96_main = @s genshin_gmain
scoreboard players operation @s genshin_ai96_lv = @s genshin_glv
scoreboard players operation @s genshin_ai96_n = @s genshin_gn
scoreboard players operation @s genshin_ai96_s1 = @s genshin_gs1
scoreboard players operation @s genshin_ai96_s2 = @s genshin_gs2
scoreboard players operation @s genshin_ai96_s3 = @s genshin_gs3
scoreboard players operation @s genshin_ai96_s4 = @s genshin_gs4
scoreboard players operation @s genshin_ai96_v1 = @s genshin_gv1
scoreboard players operation @s genshin_ai96_v2 = @s genshin_gv2
scoreboard players operation @s genshin_ai96_v3 = @s genshin_gv3
scoreboard players operation @s genshin_ai96_v4 = @s genshin_gv4
scoreboard players operation @s genshin_ai96_kind = @s genshin_gset
scoreboard players remove @s genshin_ai96_kind 1
scoreboard players set #k genshin_const 5
scoreboard players operation @s genshin_ai96_kind *= #k genshin_const
scoreboard players operation @s genshin_ai96_kind += @s genshin_gslot
scoreboard players set @s genshin_ai96_eqby 0
scoreboard players set @s genshin_galloc 96
function genshin:art_setmv_96
function genshin:art_found_msg
