execute store result score @s genshin_gr run random value 1..4
execute if score @s genshin_gr matches 1 run scoreboard players operation @s genshin_gpick = @s genshin_gs1
execute if score @s genshin_gr matches 1 run function genshin:art_sub_val
execute if score @s genshin_gr matches 1 run scoreboard players operation @s genshin_gv1 += @s genshin_gval
execute if score @s genshin_gr matches 2 run scoreboard players operation @s genshin_gpick = @s genshin_gs2
execute if score @s genshin_gr matches 2 run function genshin:art_sub_val
execute if score @s genshin_gr matches 2 run scoreboard players operation @s genshin_gv2 += @s genshin_gval
execute if score @s genshin_gr matches 3 run scoreboard players operation @s genshin_gpick = @s genshin_gs3
execute if score @s genshin_gr matches 3 run function genshin:art_sub_val
execute if score @s genshin_gr matches 3 run scoreboard players operation @s genshin_gv3 += @s genshin_gval
execute if score @s genshin_gr matches 4 run scoreboard players operation @s genshin_gpick = @s genshin_gs4
execute if score @s genshin_gr matches 4 run function genshin:art_sub_val
execute if score @s genshin_gr matches 4 run scoreboard players operation @s genshin_gv4 += @s genshin_gval
