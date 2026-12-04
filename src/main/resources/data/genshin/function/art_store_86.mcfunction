scoreboard players operation @s genshin_ai86_set = @s genshin_gset
scoreboard players operation @s genshin_ai86_slot = @s genshin_gslot
scoreboard players operation @s genshin_ai86_main = @s genshin_gmain
scoreboard players operation @s genshin_ai86_lv = @s genshin_glv
scoreboard players operation @s genshin_ai86_n = @s genshin_gn
scoreboard players operation @s genshin_ai86_s1 = @s genshin_gs1
scoreboard players operation @s genshin_ai86_s2 = @s genshin_gs2
scoreboard players operation @s genshin_ai86_s3 = @s genshin_gs3
scoreboard players operation @s genshin_ai86_s4 = @s genshin_gs4
scoreboard players operation @s genshin_ai86_v1 = @s genshin_gv1
scoreboard players operation @s genshin_ai86_v2 = @s genshin_gv2
scoreboard players operation @s genshin_ai86_v3 = @s genshin_gv3
scoreboard players operation @s genshin_ai86_v4 = @s genshin_gv4
scoreboard players operation @s genshin_ai86_kind = @s genshin_gset
scoreboard players remove @s genshin_ai86_kind 1
scoreboard players set #k genshin_const 5
scoreboard players operation @s genshin_ai86_kind *= #k genshin_const
scoreboard players operation @s genshin_ai86_kind += @s genshin_gslot
scoreboard players set @s genshin_ai86_eqby 0
scoreboard players set @s genshin_galloc 86
function genshin:art_setmv_86
function genshin:art_found_msg
