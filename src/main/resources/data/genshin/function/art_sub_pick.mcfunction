execute store result score @s genshin_gr run random value 1..44
scoreboard players set @s genshin_gpick 0
execute if score @s genshin_gr matches 1..6 run scoreboard players set @s genshin_gpick 1
execute if score @s genshin_gr matches 7..12 run scoreboard players set @s genshin_gpick 2
execute if score @s genshin_gr matches 13..18 run scoreboard players set @s genshin_gpick 3
execute if score @s genshin_gr matches 19..22 run scoreboard players set @s genshin_gpick 4
execute if score @s genshin_gr matches 23..26 run scoreboard players set @s genshin_gpick 5
execute if score @s genshin_gr matches 27..30 run scoreboard players set @s genshin_gpick 6
execute if score @s genshin_gr matches 31..34 run scoreboard players set @s genshin_gpick 8
execute if score @s genshin_gr matches 35..38 run scoreboard players set @s genshin_gpick 7
execute if score @s genshin_gr matches 39..41 run scoreboard players set @s genshin_gpick 9
execute if score @s genshin_gr matches 42..44 run scoreboard players set @s genshin_gpick 10
scoreboard players set @s genshin_gdup 0
execute if score @s genshin_gpick = @s genshin_gmain run scoreboard players set @s genshin_gdup 1
execute if score @s genshin_gpick = @s genshin_gs1 run scoreboard players set @s genshin_gdup 1
execute if score @s genshin_gpick = @s genshin_gs2 run scoreboard players set @s genshin_gdup 1
execute if score @s genshin_gpick = @s genshin_gs3 run scoreboard players set @s genshin_gdup 1
execute if score @s genshin_gpick = @s genshin_gs4 run scoreboard players set @s genshin_gdup 1
execute if score @s genshin_gdup matches 1 run function genshin:art_sub_pick
