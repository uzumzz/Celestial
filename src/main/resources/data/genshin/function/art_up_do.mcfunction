scoreboard players add @s genshin_glv 1
scoreboard players operation @s genshin_gmod = @s genshin_glv
scoreboard players set #k genshin_const 4
scoreboard players operation @s genshin_gmod %= #k genshin_const
execute if score @s genshin_gmod matches 0 run function genshin:art_up_sub
