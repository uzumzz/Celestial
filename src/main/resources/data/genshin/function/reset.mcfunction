function genshin:init
tag @s remove genshin_active_amber
tag @s remove genshin_active_barbara
tag @s remove genshin_active_fischl
tag @s remove genshin_team_amber
tag @s remove genshin_team_barbara
tag @s remove genshin_team_fischl
tag @s remove genshin_off
scoreboard players set @s genshin_cur 0
scoreboard players set @s genshin_pick 0
title @s actionbar {"text":"Genshin addon state reset - rebuild your team in the Party Setup menu","color":"yellow"}
function genshin:sync_slots
