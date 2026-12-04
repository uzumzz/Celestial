scoreboard players operation @s genshin_tcost_amber = @s genshin_tl1_amber
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_tcost_amber *= #k genshin_const
execute if score @s genshin_tl1_amber matches 10.. run scoreboard players set @s genshin_tban_amber 1
execute if score @s genshin_tl1_amber matches 1 unless score @s genshin_phase_amber matches 2.. run scoreboard players set @s genshin_tban_amber 12
execute if score @s genshin_tl1_amber matches 2 unless score @s genshin_phase_amber matches 3.. run scoreboard players set @s genshin_tban_amber 13
execute if score @s genshin_tl1_amber matches 3 unless score @s genshin_phase_amber matches 3.. run scoreboard players set @s genshin_tban_amber 13
execute if score @s genshin_tl1_amber matches 4 unless score @s genshin_phase_amber matches 4.. run scoreboard players set @s genshin_tban_amber 14
execute if score @s genshin_tl1_amber matches 5 unless score @s genshin_phase_amber matches 4.. run scoreboard players set @s genshin_tban_amber 14
execute if score @s genshin_tl1_amber matches 6 unless score @s genshin_phase_amber matches 5.. run scoreboard players set @s genshin_tban_amber 15
execute if score @s genshin_tl1_amber matches 7 unless score @s genshin_phase_amber matches 5.. run scoreboard players set @s genshin_tban_amber 15
execute if score @s genshin_tl1_amber matches 8 unless score @s genshin_phase_amber matches 6.. run scoreboard players set @s genshin_tban_amber 16
execute if score @s genshin_tl1_amber matches 9 unless score @s genshin_phase_amber matches 6.. run scoreboard players set @s genshin_tban_amber 16
