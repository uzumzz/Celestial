scoreboard players remove @s genshin_fates 1
execute store result score @s genshin_rng run random value 1..30
execute if score @s genshin_rng matches 1..10 run function genshin:grant_amber
execute if score @s genshin_rng matches 11..20 run function genshin:grant_barbara
execute if score @s genshin_rng matches 21..30 run function genshin:grant_fischl
