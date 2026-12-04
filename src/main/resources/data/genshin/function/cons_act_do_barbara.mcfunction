scoreboard players operation @s genshin_gtmp = @s genshin_cons_barbara
scoreboard players add @s genshin_gtmp 1
execute if score @s genshin_gtmp = @s genshin_csel run function genshin:cons_act_go_barbara
