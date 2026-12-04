execute if score @s genshin_eq2_barbara = @s genshin_sel run title @s actionbar {"text":"Already equipped","color":"yellow"}
execute unless score @s genshin_eq2_barbara = @s genshin_sel run function genshin:art_equip_barbara_2_do
