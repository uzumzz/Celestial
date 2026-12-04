tag @s remove genshin_team_barbara
tag @s remove genshin_off
title @s actionbar {"text": "Barbara left your team", "color": "yellow"}
execute if score @s genshin_cur matches 2 run tag @s remove genshin_active_barbara
execute if score @s genshin_cur matches 2 run scoreboard players set @s genshin_cur 0
