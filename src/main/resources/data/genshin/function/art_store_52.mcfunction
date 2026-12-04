scoreboard players operation @s genshin_ai52_set = @s genshin_gset
scoreboard players operation @s genshin_ai52_slot = @s genshin_gslot
scoreboard players operation @s genshin_ai52_main = @s genshin_gmain
scoreboard players operation @s genshin_ai52_lv = @s genshin_glv
scoreboard players operation @s genshin_ai52_n = @s genshin_gn
scoreboard players operation @s genshin_ai52_s1 = @s genshin_gs1
scoreboard players operation @s genshin_ai52_s2 = @s genshin_gs2
scoreboard players operation @s genshin_ai52_s3 = @s genshin_gs3
scoreboard players operation @s genshin_ai52_s4 = @s genshin_gs4
scoreboard players operation @s genshin_ai52_v1 = @s genshin_gv1
scoreboard players operation @s genshin_ai52_v2 = @s genshin_gv2
scoreboard players operation @s genshin_ai52_v3 = @s genshin_gv3
scoreboard players operation @s genshin_ai52_v4 = @s genshin_gv4
scoreboard players operation @s genshin_ai52_kind = @s genshin_gset
scoreboard players remove @s genshin_ai52_kind 1
scoreboard players set #k genshin_const 5
scoreboard players operation @s genshin_ai52_kind *= #k genshin_const
scoreboard players operation @s genshin_ai52_kind += @s genshin_gslot
scoreboard players set @s genshin_ai52_eqby 0
scoreboard players set @s genshin_galloc 52
function genshin:art_setmv_52
function genshin:art_found_msg
