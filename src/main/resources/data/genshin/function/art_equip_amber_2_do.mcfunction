scoreboard players operation @s genshin_gtmp = @s genshin_eq2_amber
execute if score @s genshin_eq2_barbara = @s genshin_sel run scoreboard players operation @s genshin_eq2_barbara = @s genshin_gtmp
execute if score @s genshin_eq2_fischl = @s genshin_sel run scoreboard players operation @s genshin_eq2_fischl = @s genshin_gtmp
scoreboard players operation @s genshin_eq2_amber = @s genshin_sel
function genshin:art_after_change
playsound minecraft:item.armor.equip_gold player @s ~ ~ ~ 1 1.2
