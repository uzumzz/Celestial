scoreboard players add @s genshin_wpage 0
execute if score @s genshin_wpage matches 0 run function genshin:wep_page_0
execute if score @s genshin_wpage matches 1 run function genshin:wep_page_1
execute if score @s genshin_wpage matches 2 run function genshin:wep_page_2
execute if score @s genshin_wpage matches 3 run function genshin:wep_page_3
execute if score @s genshin_wpage matches 4 run function genshin:wep_page_4
execute if score @s genshin_wpage matches 5 run function genshin:wep_page_5
execute if score @s genshin_wpage matches 6 run function genshin:wep_page_6
scoreboard players operation @s genshin_wpagen = @s genshin_wpage
scoreboard players add @s genshin_wpagen 1
scoreboard players operation @s genshin_wselk = @s genshin_wsel
scoreboard players operation @s genshin_gtmp = @s genshin_wpage
scoreboard players set #k genshin_const 16
scoreboard players operation @s genshin_gtmp *= #k genshin_const
scoreboard players operation @s genshin_wselk -= @s genshin_gtmp
execute unless score @s genshin_wselk matches 1..16 run scoreboard players set @s genshin_wselk 0
