scoreboard players operation @s genshin_gain = @s genshin_dk
scoreboard players operation @s genshin_gain *= #xpkill genshin_const
execute if score @s genshin_cur matches 1 run function genshin:addxp_amber
execute if score @s genshin_cur matches 2 run function genshin:addxp_barbara
execute if score @s genshin_cur matches 3 run function genshin:addxp_fischl
function genshin:art_drop
