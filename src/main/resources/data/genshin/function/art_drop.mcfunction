scoreboard players operation @s genshin_gtmp = @s genshin_dk
scoreboard players set #k genshin_const 3
scoreboard players operation @s genshin_gtmp *= #k genshin_const
scoreboard players operation @s genshin_ore += @s genshin_gtmp
execute store result score @s genshin_gr run random value 1..8
execute if score @s genshin_gr matches 1 run function genshin:art_gen
execute if score @s genshin_gr matches 1 run function genshin:art_after_change
execute store result score @s genshin_gwr run random value 1..16
execute if score @s genshin_gwr matches 1 run function genshin:wep_gen
execute if score @s genshin_gwr matches 1 run function genshin:wep_after_change
