scoreboard players operation @s genshin_gtmp = @s genshin_tview
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_gtmp /= #k genshin_const
execute if score @s genshin_gtmp matches 1 run function genshin:tal_up_barbara_1
execute if score @s genshin_gtmp matches 2 run function genshin:tal_up_barbara_2
execute if score @s genshin_gtmp matches 3 run function genshin:tal_up_barbara_3
