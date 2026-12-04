execute unless entity @s[tag=genshin_init_71b3e9a4] run function genshin:init
execute unless entity @s[tag=genshin_started] run function genshin:welcome
scoreboard players add @s genshin_energy 0
execute store success score @s genshin_in_amber if entity @s[tag=genshin_team_amber]
execute store success score @s genshin_in_barbara if entity @s[tag=genshin_team_barbara]
execute store success score @s genshin_in_fischl if entity @s[tag=genshin_team_fischl]
# energy regeneration is handled per character by the Genshin mod
execute if score @s genshin_energy matches 301.. run scoreboard players set @s genshin_energy 300
scoreboard players add @e[type=!minecraft:player,scores={genshin_aura_age=0..},distance=..64] genshin_aura_age 1
execute as @e[type=!minecraft:player,scores={genshin_aura_age=200..},distance=..64] at @s run function genshin:expire_aura
scoreboard players add @s genshin_fate_timer 1
execute if score @s genshin_fate_timer matches 6000.. run function genshin:fate_tick
scoreboard players add @s genshin_cur 0
scoreboard players operation @s genshin_dk = @s genshin_kills
scoreboard players operation @s genshin_dk -= @s genshin_kprev
scoreboard players operation @s genshin_kprev = @s genshin_kills
execute if score @s genshin_dk matches 1.. run function genshin:kill_xp
execute if score @s genshin_pick matches 200001..200003 run function genshin:lvl_dispatch1
execute if score @s genshin_pick matches 300001..300003 run function genshin:lvl_dispatch5
execute if score @s genshin_pick matches 500000..999999 run function genshin:art_dispatch
scoreboard players enable @s genshin_pick
execute if score @s genshin_pick matches 100001 run function genshin:wish_1
execute if score @s genshin_pick matches 100002 run function genshin:wish_10
execute if score @s genshin_pick matches 100003 run function genshin:wish_w1
execute if score @s genshin_pick matches 100004 run function genshin:wish_w10
execute if score @s genshin_pick matches 100005 run function genshin:wish_c1
execute if score @s genshin_pick matches 100006 run function genshin:wish_c10
execute if score @s genshin_pick matches 100011 run function genshin:cwish_sel_1
execute if score @s genshin_pick matches 100012 run function genshin:cwish_sel_2
execute if score @s genshin_pick matches 100013 run function genshin:cwish_sel_3
execute if score @s genshin_pick matches 100014 run function genshin:cwish_sel_15
execute if score @s genshin_pick matches 1..3 run function genshin:toggle
execute if score @s genshin_cur matches 0 run function genshin:advance
scoreboard players add @e[type=minecraft:armor_stand,tag=genshin_core,distance=..48] genshin_core_age 1
kill @e[type=minecraft:armor_stand,tag=genshin_core,scores={genshin_core_age=200..}]
