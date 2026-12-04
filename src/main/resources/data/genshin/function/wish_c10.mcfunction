execute unless score @s genshin_ctarget matches 1.. run title @s actionbar {"text":"Choose a Chronicled Path first","color":"yellow"}
execute if score @s genshin_ctarget matches 1.. if score @s genshin_fates matches ..9 run title @s actionbar {"text":"You need 10 Intertwined Fates","color":"red"}
execute if score @s genshin_ctarget matches 1.. if score @s genshin_fates matches 10.. run function genshin:cpull10
scoreboard players set @s genshin_pick 0
