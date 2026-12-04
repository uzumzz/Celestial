execute store result score @s genshin_gwr run random value 1..3
execute if score @s genshin_gwr matches 1 run scoreboard players set @s genshin_gwid 4
execute if score @s genshin_gwr matches 2 run scoreboard players set @s genshin_gwid 6
execute if score @s genshin_gwr matches 3 run scoreboard players set @s genshin_gwid 7
scoreboard players set @s genshin_wpity4 0
scoreboard players add @s genshin_glitter 2
function genshin:wpull_give
