execute unless score @s genshin_wsl_id matches 1.. run title @s actionbar {"text":"Select a weapon first","color":"yellow"}
execute if score @s genshin_wsl_id matches 1.. unless score @s genshin_wsl_wtype matches 1 run title @s actionbar {"text":"Fischl can only use a Bow","color":"red"}
execute if score @s genshin_wsl_id matches 1.. if score @s genshin_wsl_wtype matches 1 run function genshin:wep_equip_fischl_do
