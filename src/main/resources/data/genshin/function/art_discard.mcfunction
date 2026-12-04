execute unless score @s genshin_sel_set matches 1.. run title @s actionbar {"text":"Select an artifact first","color":"yellow"}
execute if score @s genshin_sel_set matches 1.. if score @s genshin_sel_eqby matches 1.. run title @s actionbar {"text":"Unequip it first","color":"red"}
execute if score @s genshin_sel_set matches 1.. if score @s genshin_sel_eqby matches 0 run function genshin:art_discard_do
