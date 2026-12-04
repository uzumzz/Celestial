scoreboard players set @s genshin_next 0
scoreboard players set @s genshin_wrap 0
execute if entity @s[tag=genshin_team_fischl] if score @s genshin_cur matches ..2 run scoreboard players set @s genshin_next 3
execute if entity @s[tag=genshin_team_barbara] if score @s genshin_cur matches ..1 run scoreboard players set @s genshin_next 2
execute if entity @s[tag=genshin_team_amber] if score @s genshin_cur matches ..0 run scoreboard players set @s genshin_next 1
execute if score @s genshin_next matches 0 if entity @s[tag=genshin_team_fischl] run scoreboard players set @s genshin_wrap 3
execute if score @s genshin_next matches 0 if entity @s[tag=genshin_team_barbara] run scoreboard players set @s genshin_wrap 2
execute if score @s genshin_next matches 0 if entity @s[tag=genshin_team_amber] run scoreboard players set @s genshin_wrap 1
execute if score @s genshin_next matches 0 run scoreboard players operation @s genshin_next = @s genshin_wrap
execute if score @s genshin_next matches 1.. unless score @s genshin_next = @s genshin_cur run function genshin:apply_switch
