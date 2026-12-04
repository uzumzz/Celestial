execute if score @s genshin_eq4_fischl = @s genshin_sel run title @s actionbar {"text":"Already equipped","color":"yellow"}
execute unless score @s genshin_eq4_fischl = @s genshin_sel run function genshin:art_equip_fischl_4_do
