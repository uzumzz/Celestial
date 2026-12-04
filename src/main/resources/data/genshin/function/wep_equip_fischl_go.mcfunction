scoreboard players operation @s genshin_gwt1 = @s genshin_weq_fischl
execute if score @s genshin_weq_amber = @s genshin_wsel run scoreboard players operation @s genshin_weq_amber = @s genshin_gwt1
execute if score @s genshin_weq_barbara = @s genshin_wsel run scoreboard players operation @s genshin_weq_barbara = @s genshin_gwt1
scoreboard players operation @s genshin_weq_fischl = @s genshin_wsel
function genshin:wep_after_change
playsound minecraft:item.armor.equip_iron player @s ~ ~ ~ 1 1.1
