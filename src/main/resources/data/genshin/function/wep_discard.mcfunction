execute unless score @s genshin_wsl_id matches 1.. run title @s actionbar {"text":"Select a weapon first","color":"yellow"}
execute if score @s genshin_wsl_id matches 1.. if score @s genshin_wsl_eqby matches 1.. run title @s actionbar {"text":"Equipped weapons cannot be discarded","color":"red"}
execute if score @s genshin_wsl_id matches 1.. if score @s genshin_wsl_eqby matches 0 run function genshin:wep_discard_do
