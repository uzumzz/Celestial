tag @s remove genshin_team_fischl
tag @s remove genshin_off
title @s actionbar {"text": "Fischl left your team", "color": "yellow"}
execute if score @s genshin_cur matches 3 run tag @s remove genshin_active_fischl
execute if score @s genshin_cur matches 3 run scoreboard players set @s genshin_cur 0
