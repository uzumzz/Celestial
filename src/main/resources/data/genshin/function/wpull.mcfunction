scoreboard players remove @s genshin_fates 1
scoreboard players add @s genshin_wpity5 1
scoreboard players add @s genshin_wpity4 1
execute store result score @s genshin_gwr run random value 1..1000
scoreboard players set @s genshin_gwt2 7
execute if score @s genshin_wpity5 matches 62.. run function genshin:wpull_soft
execute if score @s genshin_wpity5 matches 80.. run scoreboard players set @s genshin_gwt2 1000
execute if score @s genshin_gwt2 matches 1001.. run scoreboard players set @s genshin_gwt2 1000
scoreboard players set @s genshin_gwt1 3
execute if score @s genshin_gwr <= @s genshin_gwt2 run scoreboard players set @s genshin_gwt1 5
scoreboard players operation @s genshin_gwt3 = @s genshin_gwt2
scoreboard players add @s genshin_gwt3 60
execute unless score @s genshin_gwt1 matches 5 if score @s genshin_gwr <= @s genshin_gwt3 run scoreboard players set @s genshin_gwt1 4
execute unless score @s genshin_gwt1 matches 5 if score @s genshin_wpity4 matches 10.. run scoreboard players set @s genshin_gwt1 4
execute if score @s genshin_gwt1 matches 5 run function genshin:wpull_5
execute if score @s genshin_gwt1 matches 4 run function genshin:wpull_4
execute if score @s genshin_gwt1 matches 3 run function genshin:wpull_3
