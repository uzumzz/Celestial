scoreboard players operation @s genshin_tcost_barbara = @s genshin_tl2_barbara
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_tcost_barbara *= #k genshin_const
execute if score @s genshin_tl2_barbara matches 10.. run scoreboard players set @s genshin_tban_barbara 1
execute if score @s genshin_tl2_barbara matches 1 unless score @s genshin_phase_barbara matches 2.. run scoreboard players set @s genshin_tban_barbara 12
execute if score @s genshin_tl2_barbara matches 2 unless score @s genshin_phase_barbara matches 3.. run scoreboard players set @s genshin_tban_barbara 13
execute if score @s genshin_tl2_barbara matches 3 unless score @s genshin_phase_barbara matches 3.. run scoreboard players set @s genshin_tban_barbara 13
execute if score @s genshin_tl2_barbara matches 4 unless score @s genshin_phase_barbara matches 4.. run scoreboard players set @s genshin_tban_barbara 14
execute if score @s genshin_tl2_barbara matches 5 unless score @s genshin_phase_barbara matches 4.. run scoreboard players set @s genshin_tban_barbara 14
execute if score @s genshin_tl2_barbara matches 6 unless score @s genshin_phase_barbara matches 5.. run scoreboard players set @s genshin_tban_barbara 15
execute if score @s genshin_tl2_barbara matches 7 unless score @s genshin_phase_barbara matches 5.. run scoreboard players set @s genshin_tban_barbara 15
execute if score @s genshin_tl2_barbara matches 8 unless score @s genshin_phase_barbara matches 6.. run scoreboard players set @s genshin_tban_barbara 16
execute if score @s genshin_tl2_barbara matches 9 unless score @s genshin_phase_barbara matches 6.. run scoreboard players set @s genshin_tban_barbara 16
