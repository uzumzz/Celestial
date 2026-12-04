execute store result score @s genshin_gwr run random value 1..100
execute if score @s genshin_gwr matches 1..22 run scoreboard players set @s genshin_gwid 1
execute if score @s genshin_gwr matches 23..44 run scoreboard players set @s genshin_gwid 2
execute if score @s genshin_gwr matches 45..62 run scoreboard players set @s genshin_gwid 3
execute if score @s genshin_gwr matches 63..76 run scoreboard players set @s genshin_gwid 4
execute if score @s genshin_gwr matches 77..80 run scoreboard players set @s genshin_gwid 5
execute if score @s genshin_gwr matches 81..90 run scoreboard players set @s genshin_gwid 6
execute if score @s genshin_gwr matches 91..100 run scoreboard players set @s genshin_gwid 7
scoreboard players set @s genshin_gwlv 1
scoreboard players set @s genshin_gwasc 0
scoreboard players set @s genshin_gwref 1
function genshin:wep_alloc
execute if score @s genshin_gwalloc matches 0 run tellraw @s {"text":"Weapon inventory is full - discard a weapon first","color":"red"}
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 1 run tellraw @s [{"text":"Weapon found: ","color":"gray"},{"text":"Hunter's Bow","color":"gold"}]
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 2 run tellraw @s [{"text":"Weapon found: ","color":"gray"},{"text":"Apprentice's Notes","color":"gold"}]
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 3 run tellraw @s [{"text":"Weapon found: ","color":"gray"},{"text":"Sharpshooter's Oath","color":"gold"}]
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 4 run tellraw @s [{"text":"Weapon found: ","color":"gray"},{"text":"Rust","color":"gold"}]
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 5 run tellraw @s [{"text":"Weapon found: ","color":"gray"},{"text":"Amos' Bow","color":"gold"}]
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 6 run tellraw @s [{"text":"Weapon found: ","color":"gray"},{"text":"Eye of Perception","color":"gold"}]
execute if score @s genshin_gwalloc matches 1.. if score @s genshin_gwid matches 7 run tellraw @s [{"text":"Weapon found: ","color":"gray"},{"text":"Dawning Frost","color":"gold"}]
