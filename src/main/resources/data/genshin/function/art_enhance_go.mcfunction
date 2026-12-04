scoreboard players add @s genshin_ore 0
scoreboard players operation @s genshin_gtmp = @s genshin_sel_cost
execute if score @s genshin_ore < @s genshin_gtmp run title @s actionbar {"text":"Not enough Enhancement Ore","color":"red"}
execute if score @s genshin_ore >= @s genshin_gtmp run function genshin:art_enhance_do
