tag @s remove genshin_active_amber
tag @s remove genshin_active_barbara
tag @s remove genshin_active_fischl
execute if score @s genshin_next matches 1 run tag @s add genshin_active_amber
execute if score @s genshin_next matches 2 run tag @s add genshin_active_barbara
execute if score @s genshin_next matches 3 run tag @s add genshin_active_fischl
execute if score @s genshin_next matches 1 run title @s actionbar {"text": "Active character: Amber", "color": "gold"}
execute if score @s genshin_next matches 2 run title @s actionbar {"text": "Active character: Barbara", "color": "gold"}
execute if score @s genshin_next matches 3 run title @s actionbar {"text": "Active character: Fischl", "color": "gold"}
scoreboard players operation @s genshin_cur = @s genshin_next
