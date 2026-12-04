execute unless score @s genshin_wsl_id matches 1.. run title @s actionbar {"text":"Select a weapon first","color":"yellow"}
execute if score @s genshin_wsl_id matches 1.. unless score @s genshin_wsl_wtype matches 2 run title @s actionbar {"text":"Barbara can only use a Catalyst","color":"red"}
execute if score @s genshin_wsl_id matches 1.. if score @s genshin_wsl_wtype matches 2 run function genshin:wep_equip_barbara_do
