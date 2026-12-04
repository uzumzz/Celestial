execute if score @s genshin_weq_amber = @s genshin_wsel run title @s actionbar {"text":"Already equipped","color":"yellow"}
execute unless score @s genshin_weq_amber = @s genshin_wsel run function genshin:wep_equip_amber_go
