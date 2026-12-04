execute unless score @s genshin_wsl_id matches 1.. run title @s actionbar {"text":"Select a weapon first","color":"yellow"}
execute if score @s genshin_wsl_id matches 1.. if score @s genshin_wsl_state matches 1 run title @s actionbar {"text":"Ascend this weapon first","color":"yellow"}
execute if score @s genshin_wsl_id matches 1.. if score @s genshin_wsl_state matches 2 run title @s actionbar {"text":"This weapon is at its maximum level","color":"yellow"}
execute if score @s genshin_wsl_id matches 1.. if score @s genshin_wsl_state matches 0 run function genshin:wep_enhance_go
