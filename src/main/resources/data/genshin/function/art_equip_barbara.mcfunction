execute unless score @s genshin_sel_set matches 1.. run title @s actionbar {"text":"Select an artifact first","color":"yellow"}
execute if score @s genshin_sel_set matches 1.. run function genshin:art_equip_barbara_go
