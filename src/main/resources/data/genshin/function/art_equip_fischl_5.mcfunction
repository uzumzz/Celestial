execute if score @s genshin_eq5_fischl = @s genshin_sel run title @s actionbar {"text":"Already equipped","color":"yellow"}
execute unless score @s genshin_eq5_fischl = @s genshin_sel run function genshin:art_equip_fischl_5_do
