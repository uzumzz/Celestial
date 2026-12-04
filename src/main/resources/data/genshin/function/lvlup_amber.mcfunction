scoreboard players operation @s genshin_xp_amber -= @s genshin_need
scoreboard players add @s genshin_lv_amber 1
tellraw @s [{"text":"Amber reached level ","color":"gold"},{"score":{"name":"@s","objective":"genshin_lv_amber"},"color":"yellow"},{"text":"!","color":"gold"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 0.6 1.4
function genshin:check_amber
