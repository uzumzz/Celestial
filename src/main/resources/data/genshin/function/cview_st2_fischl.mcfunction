scoreboard players operation @s genshin_gtmp = @s genshin_cons_fischl
scoreboard players add @s genshin_gtmp 1
execute if score @s genshin_gtmp = @s genshin_csel run scoreboard players add @s genshin_cview_fischl 2
execute unless score @s genshin_gtmp = @s genshin_csel run scoreboard players add @s genshin_cview_fischl 3
