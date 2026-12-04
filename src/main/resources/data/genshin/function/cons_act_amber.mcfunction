scoreboard players add @s genshin_cstar_amber 0
scoreboard players add @s genshin_cons_amber 0
execute unless score @s genshin_cstar_amber matches 1.. run title @s actionbar {"text":"You need a constellation item","color":"red"}
execute if score @s genshin_cstar_amber matches 1.. if score @s genshin_cons_amber matches ..5 run function genshin:cons_act_do_amber
