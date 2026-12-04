scoreboard players operation @s genshin_xp_barbara -= @s genshin_need
scoreboard players add @s genshin_lv_barbara 1
tellraw @s [{"text":"Barbara reached level ","color":"gold"},{"score":{"name":"@s","objective":"genshin_lv_barbara"},"color":"yellow"},{"text":"!","color":"gold"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.4
function genshin:check_barbara
