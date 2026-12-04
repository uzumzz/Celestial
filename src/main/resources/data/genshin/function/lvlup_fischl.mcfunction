scoreboard players operation @s genshin_xp_fischl -= @s genshin_need
scoreboard players add @s genshin_lv_fischl 1
tellraw @s [{"text":"Fischl reached level ","color":"gold"},{"score":{"name":"@s","objective":"genshin_lv_fischl"},"color":"yellow"},{"text":"!","color":"gold"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.4
function genshin:check_fischl
