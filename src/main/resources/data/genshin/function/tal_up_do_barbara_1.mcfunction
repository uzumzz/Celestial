scoreboard players add @s genshin_ore 0
scoreboard players operation @s genshin_gtmp = @s genshin_tcost_barbara
execute if score @s genshin_ore < @s genshin_gtmp run title @s actionbar {"text":"Not enough Enhancement Ore","color":"red"}
execute if score @s genshin_ore >= @s genshin_gtmp run function genshin:tal_up_go_barbara_1
