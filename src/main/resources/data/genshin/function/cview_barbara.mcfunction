scoreboard players operation @s genshin_cview_barbara = @s genshin_csel
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_cview_barbara *= #k genshin_const
execute if score @s genshin_csel matches 1..6 run function genshin:cview_st_barbara
