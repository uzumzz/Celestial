scoreboard players add @s genshin_cstar_barbara 0
scoreboard players add @s genshin_cons_barbara 0
execute unless score @s genshin_cstar_barbara matches 1.. run title @s actionbar {"text":"You need a constellation item","color":"red"}
execute if score @s genshin_cstar_barbara matches 1.. if score @s genshin_cons_barbara matches ..5 run function genshin:cons_act_do_barbara
