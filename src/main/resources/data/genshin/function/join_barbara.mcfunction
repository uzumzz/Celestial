execute unless entity @s[tag=genshin_own_barbara] run title @s actionbar {"text": "Barbara is not unlocked yet - make a wish!", "color": "red"}
execute if entity @s[tag=genshin_own_barbara] if score @s genshin_size matches 4.. run title @s actionbar {"text": "Your team is full (4/4)", "color": "red"}
execute if entity @s[tag=genshin_own_barbara] if score @s genshin_size matches ..3 run tag @s add genshin_team_barbara
execute if entity @s[tag=genshin_own_barbara] if score @s genshin_size matches ..3 run title @s actionbar {"text": "Barbara joined your team", "color": "green"}
