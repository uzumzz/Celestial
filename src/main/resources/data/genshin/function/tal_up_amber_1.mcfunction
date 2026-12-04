execute unless score @s genshin_tban_amber matches 0 run title @s actionbar {"text":"Cannot level up yet","color":"yellow"}
execute if score @s genshin_tban_amber matches 0 run function genshin:tal_up_do_amber_1
