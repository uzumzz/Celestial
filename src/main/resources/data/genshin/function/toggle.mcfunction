scoreboard players set @s genshin_size 0
execute if entity @s[tag=genshin_team_amber] run scoreboard players add @s genshin_size 1
execute if entity @s[tag=genshin_team_barbara] run scoreboard players add @s genshin_size 1
execute if entity @s[tag=genshin_team_fischl] run scoreboard players add @s genshin_size 1
execute if score @s genshin_pick matches 1 if entity @s[tag=genshin_team_amber] run tag @s add genshin_off
execute if score @s genshin_pick matches 1 unless entity @s[tag=genshin_team_amber] run function genshin:join_amber
execute if score @s genshin_pick matches 1 if entity @s[tag=genshin_off] run function genshin:leave_amber
execute if score @s genshin_pick matches 2 if entity @s[tag=genshin_team_barbara] run tag @s add genshin_off
execute if score @s genshin_pick matches 2 unless entity @s[tag=genshin_team_barbara] run function genshin:join_barbara
execute if score @s genshin_pick matches 2 if entity @s[tag=genshin_off] run function genshin:leave_barbara
execute if score @s genshin_pick matches 3 if entity @s[tag=genshin_team_fischl] run tag @s add genshin_off
execute if score @s genshin_pick matches 3 unless entity @s[tag=genshin_team_fischl] run function genshin:join_fischl
execute if score @s genshin_pick matches 3 if entity @s[tag=genshin_off] run function genshin:leave_fischl
scoreboard players set @s genshin_pick 0
function genshin:sync_slots
