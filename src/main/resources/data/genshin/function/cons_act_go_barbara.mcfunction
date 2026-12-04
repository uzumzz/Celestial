scoreboard players remove @s genshin_cstar_barbara 1
scoreboard players add @s genshin_cons_barbara 1
function genshin:art_recalc_all
playsound minecraft:block.beacon.activate player @s ~ ~ ~ 0.8 1.6
title @s actionbar {"text":"Constellation activated","color":"gold"}
