palladium data-attachment set entity @s genshin:slot_1 none
palladium data-attachment set entity @s genshin:slot_2 none
palladium data-attachment set entity @s genshin:slot_3 none
palladium data-attachment set entity @s genshin:slot_4 none
scoreboard players set @s genshin_idx 0
execute if entity @s[tag=genshin_team_amber] run scoreboard players add @s genshin_idx 1
execute if entity @s[tag=genshin_team_amber] if score @s genshin_idx matches 1 run palladium data-attachment set entity @s genshin:slot_1 amber
execute if entity @s[tag=genshin_team_amber] if score @s genshin_idx matches 2 run palladium data-attachment set entity @s genshin:slot_2 amber
execute if entity @s[tag=genshin_team_amber] if score @s genshin_idx matches 3 run palladium data-attachment set entity @s genshin:slot_3 amber
execute if entity @s[tag=genshin_team_amber] if score @s genshin_idx matches 4 run palladium data-attachment set entity @s genshin:slot_4 amber
execute if entity @s[tag=genshin_team_barbara] run scoreboard players add @s genshin_idx 1
execute if entity @s[tag=genshin_team_barbara] if score @s genshin_idx matches 1 run palladium data-attachment set entity @s genshin:slot_1 barbara
execute if entity @s[tag=genshin_team_barbara] if score @s genshin_idx matches 2 run palladium data-attachment set entity @s genshin:slot_2 barbara
execute if entity @s[tag=genshin_team_barbara] if score @s genshin_idx matches 3 run palladium data-attachment set entity @s genshin:slot_3 barbara
execute if entity @s[tag=genshin_team_barbara] if score @s genshin_idx matches 4 run palladium data-attachment set entity @s genshin:slot_4 barbara
execute if entity @s[tag=genshin_team_fischl] run scoreboard players add @s genshin_idx 1
execute if entity @s[tag=genshin_team_fischl] if score @s genshin_idx matches 1 run palladium data-attachment set entity @s genshin:slot_1 fischl
execute if entity @s[tag=genshin_team_fischl] if score @s genshin_idx matches 2 run palladium data-attachment set entity @s genshin:slot_2 fischl
execute if entity @s[tag=genshin_team_fischl] if score @s genshin_idx matches 3 run palladium data-attachment set entity @s genshin:slot_3 fischl
execute if entity @s[tag=genshin_team_fischl] if score @s genshin_idx matches 4 run palladium data-attachment set entity @s genshin:slot_4 fischl
