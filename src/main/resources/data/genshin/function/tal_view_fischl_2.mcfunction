scoreboard players operation @s genshin_tcost_fischl = @s genshin_tl2_fischl
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_tcost_fischl *= #k genshin_const
execute if score @s genshin_tl2_fischl matches 10.. run scoreboard players set @s genshin_tban_fischl 1
execute if score @s genshin_tl2_fischl matches 1 unless score @s genshin_phase_fischl matches 2.. run scoreboard players set @s genshin_tban_fischl 12
execute if score @s genshin_tl2_fischl matches 2 unless score @s genshin_phase_fischl matches 3.. run scoreboard players set @s genshin_tban_fischl 13
execute if score @s genshin_tl2_fischl matches 3 unless score @s genshin_phase_fischl matches 3.. run scoreboard players set @s genshin_tban_fischl 13
execute if score @s genshin_tl2_fischl matches 4 unless score @s genshin_phase_fischl matches 4.. run scoreboard players set @s genshin_tban_fischl 14
execute if score @s genshin_tl2_fischl matches 5 unless score @s genshin_phase_fischl matches 4.. run scoreboard players set @s genshin_tban_fischl 14
execute if score @s genshin_tl2_fischl matches 6 unless score @s genshin_phase_fischl matches 5.. run scoreboard players set @s genshin_tban_fischl 15
execute if score @s genshin_tl2_fischl matches 7 unless score @s genshin_phase_fischl matches 5.. run scoreboard players set @s genshin_tban_fischl 15
execute if score @s genshin_tl2_fischl matches 8 unless score @s genshin_phase_fischl matches 6.. run scoreboard players set @s genshin_tban_fischl 16
execute if score @s genshin_tl2_fischl matches 9 unless score @s genshin_phase_fischl matches 6.. run scoreboard players set @s genshin_tban_fischl 16
