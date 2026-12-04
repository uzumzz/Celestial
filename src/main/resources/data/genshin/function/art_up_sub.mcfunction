scoreboard players operation @s genshin_gn0 = @s genshin_gn
execute if score @s genshin_gn0 matches 3 run function genshin:art_sub_add_4
execute if score @s genshin_gn0 matches 3 run scoreboard players set @s genshin_gn 4
execute if score @s genshin_gn0 matches 4 run function genshin:art_sub_boost
