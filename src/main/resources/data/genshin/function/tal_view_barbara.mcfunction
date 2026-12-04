scoreboard players operation @s genshin_gtmp = @s genshin_tview
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_gtmp /= #k genshin_const
scoreboard players set @s genshin_tcost_barbara 0
scoreboard players set @s genshin_tban_barbara 0
execute if score @s genshin_gtmp matches 1 run function genshin:tal_view_barbara_1
execute if score @s genshin_gtmp matches 2 run function genshin:tal_view_barbara_2
execute if score @s genshin_gtmp matches 3 run function genshin:tal_view_barbara_3
execute if score @s genshin_gtmp matches 4.. run scoreboard players set @s genshin_tban_barbara 99
execute if score @s genshin_gtmp matches 5 unless score @s genshin_phase_barbara matches 4.. run scoreboard players set @s genshin_tban_barbara 24
