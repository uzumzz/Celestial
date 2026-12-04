scoreboard players add @s genshin_apage 0
execute if score @s genshin_apage matches 0 run function genshin:art_page_0
execute if score @s genshin_apage matches 1 run function genshin:art_page_1
execute if score @s genshin_apage matches 2 run function genshin:art_page_2
execute if score @s genshin_apage matches 3 run function genshin:art_page_3
execute if score @s genshin_apage matches 4 run function genshin:art_page_4
scoreboard players operation @s genshin_apagen = @s genshin_apage
scoreboard players add @s genshin_apagen 1
scoreboard players operation @s genshin_asel = @s genshin_sel
scoreboard players operation @s genshin_gtmp = @s genshin_apage
scoreboard players set #k genshin_const 24
scoreboard players operation @s genshin_gtmp *= #k genshin_const
scoreboard players operation @s genshin_asel -= @s genshin_gtmp
execute unless score @s genshin_asel matches 1..24 run scoreboard players set @s genshin_asel 0
