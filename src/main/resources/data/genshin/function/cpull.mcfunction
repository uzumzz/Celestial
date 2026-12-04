scoreboard players remove @s genshin_fates 1
scoreboard players add @s genshin_cpity5 1
scoreboard players add @s genshin_cpity4 1
execute store result score @s genshin_gwr run random value 1..1000
scoreboard players set @s genshin_gwt2 6
execute if score @s genshin_cpity5 matches 74.. run function genshin:cpull_soft
execute if score @s genshin_cpity5 matches 90.. run scoreboard players set @s genshin_gwt2 1000
execute if score @s genshin_gwt2 matches 1001.. run scoreboard players set @s genshin_gwt2 1000
scoreboard players set @s genshin_gwt1 3
execute if score @s genshin_gwr <= @s genshin_gwt2 run scoreboard players set @s genshin_gwt1 5
scoreboard players operation @s genshin_gwt3 = @s genshin_gwt2
scoreboard players add @s genshin_gwt3 51
execute unless score @s genshin_gwt1 matches 5 if score @s genshin_gwr <= @s genshin_gwt3 run scoreboard players set @s genshin_gwt1 4
execute unless score @s genshin_gwt1 matches 5 if score @s genshin_cpity4 matches 10.. run scoreboard players set @s genshin_gwt1 4
execute if score @s genshin_gwt1 matches 5 run function genshin:cpull_5
execute if score @s genshin_gwt1 matches 4 run function genshin:cpull_4
execute if score @s genshin_gwt1 matches 3 run function genshin:cpull_3
