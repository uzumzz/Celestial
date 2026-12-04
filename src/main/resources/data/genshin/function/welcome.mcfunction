tag @s add genshin_started
scoreboard players set @s genshin_fates 10
tag @s add genshin_own_amber
execute if entity @s[tag=genshin_team_amber] run tag @s add genshin_own_amber
execute if entity @s[tag=genshin_team_barbara] run tag @s add genshin_own_barbara
execute if entity @s[tag=genshin_team_fischl] run tag @s add genshin_own_fischl
tellraw @s {"text": "Welcome! You received 10 Intertwined Fates and Amber. Open the Team Menu, then Wish.", "color": "gold"}
