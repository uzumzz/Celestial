execute if score @s genshin_fates matches ..0 run title @s actionbar {"text": "Not enough Intertwined Fates", "color": "red"}
execute if score @s genshin_fates matches 1.. run function genshin:pull
scoreboard players set @s genshin_pick 0
