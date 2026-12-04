execute store result score @s genshin_gset run random value 1..5
execute store result score @s genshin_gslot run random value 1..5
function genshin:art_main_pick
scoreboard players set @s genshin_gs1 0
scoreboard players set @s genshin_gs2 0
scoreboard players set @s genshin_gs3 0
scoreboard players set @s genshin_gs4 0
scoreboard players set @s genshin_gv1 0
scoreboard players set @s genshin_gv2 0
scoreboard players set @s genshin_gv3 0
scoreboard players set @s genshin_gv4 0
function genshin:art_sub_add_1
function genshin:art_sub_add_2
function genshin:art_sub_add_3
scoreboard players set @s genshin_gn 3
execute store result score @s genshin_gn0 run random value 1..5
execute if score @s genshin_gn0 matches 1 run function genshin:art_sub_add_4
execute if score @s genshin_gn0 matches 1 run scoreboard players set @s genshin_gn 4
scoreboard players set @s genshin_glv 0
function genshin:art_alloc
