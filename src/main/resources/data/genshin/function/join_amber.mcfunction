execute unless entity @s[tag=genshin_own_amber] run title @s actionbar {"text": "Amber is not unlocked yet - make a wish!", "color": "red"}
execute if entity @s[tag=genshin_own_amber] if score @s genshin_size matches 4.. run title @s actionbar {"text": "Your team is full (4/4)", "color": "red"}
execute if entity @s[tag=genshin_own_amber] if score @s genshin_size matches ..3 run tag @s add genshin_team_amber
execute if entity @s[tag=genshin_own_amber] if score @s genshin_size matches ..3 run title @s actionbar {"text": "Amber joined your team", "color": "green"}
