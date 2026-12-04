execute unless score @s genshin_sel_set matches 1.. run title @s actionbar {"text":"Select an artifact first","color":"yellow"}
execute if score @s genshin_sel_set matches 1.. if score @s genshin_sel_lv matches 20.. run title @s actionbar {"text":"This artifact is already +20","color":"yellow"}
execute if score @s genshin_sel_set matches 1.. if score @s genshin_sel_lv matches ..19 run function genshin:art_enhance_go
