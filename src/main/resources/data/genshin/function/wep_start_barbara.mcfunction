scoreboard players set @s genshin_gwid 2
scoreboard players set @s genshin_gwlv 1
scoreboard players set @s genshin_gwasc 0
scoreboard players set @s genshin_gwref 1
function genshin:wep_alloc
execute if score @s genshin_gwalloc matches 1.. run scoreboard players operation @s genshin_weq_barbara = @s genshin_gwalloc
function genshin:wep_eqby
