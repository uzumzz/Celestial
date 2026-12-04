function genshin:reset
function genshin:reset_levels
tag @s remove genshin_own_amber
tag @s remove genshin_own_barbara
tag @s remove genshin_own_fischl
tag @s remove genshin_started
scoreboard players set @s genshin_fates 0
scoreboard players set @s genshin_glitter 0
title @s actionbar {"text": "Everything reset - you will get the welcome gift again", "color": "yellow"}
