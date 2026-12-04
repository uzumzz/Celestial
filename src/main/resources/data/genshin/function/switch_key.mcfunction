scoreboard players set @s genshin_size 0
execute if entity @s[tag=genshin_team_amber] run scoreboard players add @s genshin_size 1
execute if entity @s[tag=genshin_team_barbara] run scoreboard players add @s genshin_size 1
execute if entity @s[tag=genshin_team_fischl] run scoreboard players add @s genshin_size 1
execute if score @s genshin_size matches 0 run title @s actionbar {"text": "Your team is empty - open the Team Menu", "color": "red"}
execute if score @s genshin_size matches 1 run title @s actionbar {"text": "Only one character in your team", "color": "yellow"}
execute if score @s genshin_size matches 1.. run function genshin:advance
