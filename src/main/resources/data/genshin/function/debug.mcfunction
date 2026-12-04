scoreboard players set @s genshin_size 0
execute if entity @s[tag=genshin_team_amber] run scoreboard players add @s genshin_size 1
execute if entity @s[tag=genshin_team_barbara] run scoreboard players add @s genshin_size 1
execute if entity @s[tag=genshin_team_fischl] run scoreboard players add @s genshin_size 1
tellraw @s {"text":"--- Genshin addon debug ---","color":"gold"}
tellraw @s [{"text":"active index (genshin_cur): "},{"score":{"name":"@s","objective":"genshin_cur"}},{"text":"  (0 = none, 1.. = position in character list)"}]
tellraw @s [{"text":"team size: "},{"score":{"name":"@s","objective":"genshin_size"}}]
execute if entity @s[tag=genshin_team_amber] run tellraw @s {"text":"  1. Amber: IN TEAM","color":"green"}
execute unless entity @s[tag=genshin_team_amber] run tellraw @s {"text":"  1. Amber: not in team","color":"gray"}
execute if entity @s[tag=genshin_team_barbara] run tellraw @s {"text":"  2. Barbara: IN TEAM","color":"green"}
execute unless entity @s[tag=genshin_team_barbara] run tellraw @s {"text":"  2. Barbara: not in team","color":"gray"}
execute if entity @s[tag=genshin_team_fischl] run tellraw @s {"text":"  3. Fischl: IN TEAM","color":"green"}
execute unless entity @s[tag=genshin_team_fischl] run tellraw @s {"text":"  3. Fischl: not in team","color":"gray"}
execute if entity @s[tag=genshin_active_amber] run tellraw @s {"text":"  active tag: Amber","color":"gold"}
execute if entity @s[tag=genshin_active_barbara] run tellraw @s {"text":"  active tag: Barbara","color":"gold"}
execute if entity @s[tag=genshin_active_fischl] run tellraw @s {"text":"  active tag: Fischl","color":"gold"}
tellraw @s {"text":"Characters live inside the Party power now, so /palladium superpower query @s should list only Party.","color":"yellow"}
