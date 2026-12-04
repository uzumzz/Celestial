execute unless score @s genshin_ctarget matches 1.. run title @s actionbar {"text":"Choose a Chronicled Path first","color":"yellow"}
execute if score @s genshin_ctarget matches 1.. if score @s genshin_fates matches ..0 run title @s actionbar {"text":"Not enough Intertwined Fates","color":"red"}
execute if score @s genshin_ctarget matches 1.. if score @s genshin_fates matches 1.. run function genshin:cpull
scoreboard players set @s genshin_pick 0
