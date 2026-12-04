tag @s remove genshin_team_amber
tag @s remove genshin_off
title @s actionbar {"text": "Amber left your team", "color": "yellow"}
execute if score @s genshin_cur matches 1 run tag @s remove genshin_active_amber
execute if score @s genshin_cur matches 1 run scoreboard players set @s genshin_cur 0
