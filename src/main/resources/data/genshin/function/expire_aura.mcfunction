palladium data-attachment set entity @s genshin:aura none
scoreboard players set @s genshin_aura_age -1
execute on passengers if entity @s[type=minecraft:item_display,tag=genshin_mark] run kill @s
particle minecraft:smoke ~ ~1 ~ 0.2 0.3 0.2 0.01 6
