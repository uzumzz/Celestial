scoreboard players set @s genshin_gwlv 1
scoreboard players set @s genshin_gwasc 0
scoreboard players set @s genshin_gwref 1
function genshin:wep_alloc
execute if score @s genshin_gwalloc matches 0 run scoreboard players add @s genshin_fates 1
execute if score @s genshin_gwalloc matches 0 run tellraw @s {"text":"Weapon inventory is full - the Fate was refunded","color":"red"}
execute if score @s genshin_gwalloc matches 1.. run scoreboard players operation @s genshin_wlast = @s genshin_gwid
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 1 run tellraw @s [{"text":"Weapon wish: ","color":"gray"},{"text":"Hunter's Bow *","color":"gray"}]
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 2 run tellraw @s [{"text":"Weapon wish: ","color":"gray"},{"text":"Apprentice's Notes *","color":"gray"}]
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 3 run tellraw @s [{"text":"Weapon wish: ","color":"gray"},{"text":"Sharpshooter's Oath ***","color":"aqua"}]
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 4 run tellraw @s [{"text":"Weapon wish: ","color":"gray"},{"text":"Rust ****","color":"light_purple"}]
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 5 run tellraw @s [{"text":"Weapon wish: ","color":"gray"},{"text":"Amos' Bow *****","color":"gold"}]
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 6 run tellraw @s [{"text":"Weapon wish: ","color":"gray"},{"text":"Eye of Perception ****","color":"light_purple"}]
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 7 run tellraw @s [{"text":"Weapon wish: ","color":"gray"},{"text":"Dawning Frost ****","color":"light_purple"}]
execute if score @s genshin_gwalloc matches 1.. run function genshin:wep_after_change
