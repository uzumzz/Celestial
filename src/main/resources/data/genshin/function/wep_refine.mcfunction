execute unless score @s genshin_wsl_id matches 1.. run title @s actionbar {"text":"Select a weapon first","color":"yellow"}
execute if score @s genshin_wsl_id matches 1.. if score @s genshin_wsl_refst matches 0 run title @s actionbar {"text":"This weapon has no refinement","color":"yellow"}
execute if score @s genshin_wsl_id matches 1.. if score @s genshin_wsl_refst matches 1 run title @s actionbar {"text":"Already at Refinement Rank 5","color":"yellow"}
execute if score @s genshin_wsl_id matches 1.. if score @s genshin_wsl_refst matches 2 run title @s actionbar {"text":"You need an unequipped duplicate of this weapon","color":"yellow"}
execute if score @s genshin_wsl_id matches 1.. if score @s genshin_wsl_refst matches 3 run function genshin:wep_refine_do
