execute unless score @s genshin_wsl_id matches 1.. run title @s actionbar {"text":"Select a weapon first","color":"yellow"}
execute if score @s genshin_wsl_id matches 1.. unless score @s genshin_wsl_state matches 1 run title @s actionbar {"text":"This weapon cannot be ascended right now","color":"yellow"}
execute if score @s genshin_wsl_id matches 1.. if score @s genshin_wsl_state matches 1 run function genshin:wep_ascend_go
