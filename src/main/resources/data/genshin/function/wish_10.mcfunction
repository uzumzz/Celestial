execute if score @s genshin_fates matches ..9 run title @s actionbar {"text": "You need 10 Intertwined Fates", "color": "red"}
execute if score @s genshin_fates matches 10.. run function genshin:pull10
scoreboard players set @s genshin_pick 0
