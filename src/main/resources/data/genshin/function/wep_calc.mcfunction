function genshin:wep_cat
function genshin:wep_curve
scoreboard players operation @s genshin_gwt1 = @s genshin_gbm
scoreboard players operation @s genshin_gwt1 -= @s genshin_gb1
scoreboard players operation @s genshin_gwatk = @s genshin_gfrac
scoreboard players operation @s genshin_gwatk *= @s genshin_gwt1
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_gwatk /= #k genshin_const
scoreboard players operation @s genshin_gwatk += @s genshin_gb1
scoreboard players operation @s genshin_gwt2 = @s genshin_gsm
scoreboard players operation @s genshin_gwt2 -= @s genshin_gs1
scoreboard players operation @s genshin_gwsub = @s genshin_gfrac
scoreboard players operation @s genshin_gwsub *= @s genshin_gwt2
scoreboard players set #k genshin_const 1000
scoreboard players operation @s genshin_gwsub /= #k genshin_const
scoreboard players operation @s genshin_gwsub += @s genshin_gs1
