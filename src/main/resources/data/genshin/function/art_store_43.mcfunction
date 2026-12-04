scoreboard players operation @s genshin_ai43_set = @s genshin_gset
scoreboard players operation @s genshin_ai43_slot = @s genshin_gslot
scoreboard players operation @s genshin_ai43_main = @s genshin_gmain
scoreboard players operation @s genshin_ai43_lv = @s genshin_glv
scoreboard players operation @s genshin_ai43_n = @s genshin_gn
scoreboard players operation @s genshin_ai43_s1 = @s genshin_gs1
scoreboard players operation @s genshin_ai43_s2 = @s genshin_gs2
scoreboard players operation @s genshin_ai43_s3 = @s genshin_gs3
scoreboard players operation @s genshin_ai43_s4 = @s genshin_gs4
scoreboard players operation @s genshin_ai43_v1 = @s genshin_gv1
scoreboard players operation @s genshin_ai43_v2 = @s genshin_gv2
scoreboard players operation @s genshin_ai43_v3 = @s genshin_gv3
scoreboard players operation @s genshin_ai43_v4 = @s genshin_gv4
scoreboard players operation @s genshin_ai43_kind = @s genshin_gset
scoreboard players remove @s genshin_ai43_kind 1
scoreboard players set #k genshin_const 5
scoreboard players operation @s genshin_ai43_kind *= #k genshin_const
scoreboard players operation @s genshin_ai43_kind += @s genshin_gslot
scoreboard players set @s genshin_ai43_eqby 0
scoreboard players set @s genshin_galloc 43
function genshin:art_setmv_43
function genshin:art_found_msg
