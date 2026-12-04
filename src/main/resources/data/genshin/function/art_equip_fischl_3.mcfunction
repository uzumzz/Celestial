execute if score @s genshin_eq3_fischl = @s genshin_sel run title @s actionbar {"text":"Already equipped","color":"yellow"}
execute unless score @s genshin_eq3_fischl = @s genshin_sel run function genshin:art_equip_fischl_3_do
