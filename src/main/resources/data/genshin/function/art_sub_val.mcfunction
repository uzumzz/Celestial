execute store result score @s genshin_gr2 run random value 7..10
execute if score @s genshin_gpick matches 1 run scoreboard players set @s genshin_gval 299
execute if score @s genshin_gpick matches 2 run scoreboard players set @s genshin_gval 19
execute if score @s genshin_gpick matches 3 run scoreboard players set @s genshin_gval 23
execute if score @s genshin_gpick matches 4 run scoreboard players set @s genshin_gval 58
execute if score @s genshin_gpick matches 5 run scoreboard players set @s genshin_gval 58
execute if score @s genshin_gpick matches 6 run scoreboard players set @s genshin_gval 73
execute if score @s genshin_gpick matches 7 run scoreboard players set @s genshin_gval 23
execute if score @s genshin_gpick matches 8 run scoreboard players set @s genshin_gval 65
execute if score @s genshin_gpick matches 9 run scoreboard players set @s genshin_gval 39
execute if score @s genshin_gpick matches 10 run scoreboard players set @s genshin_gval 78
scoreboard players operation @s genshin_gval *= @s genshin_gr2
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_gval /= #k genshin_const
