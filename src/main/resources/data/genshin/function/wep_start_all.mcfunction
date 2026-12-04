scoreboard players add @s genshin_weq_amber 0
execute if entity @s[tag=genshin_own_amber] if score @s genshin_weq_amber matches 0 run function genshin:wep_start_amber
scoreboard players add @s genshin_weq_barbara 0
execute if entity @s[tag=genshin_own_barbara] if score @s genshin_weq_barbara matches 0 run function genshin:wep_start_barbara
scoreboard players add @s genshin_weq_fischl 0
execute if entity @s[tag=genshin_own_fischl] if score @s genshin_weq_fischl matches 0 run function genshin:wep_start_fischl
