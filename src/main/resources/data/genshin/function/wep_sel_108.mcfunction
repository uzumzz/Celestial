scoreboard players operation @s genshin_wsl_id = @s genshin_wi108_id
scoreboard players operation @s genshin_wsl_lv = @s genshin_wi108_lv
scoreboard players operation @s genshin_wsl_asc = @s genshin_wi108_asc
scoreboard players operation @s genshin_wsl_ref = @s genshin_wi108_ref
scoreboard players operation @s genshin_wsl_rar = @s genshin_wi108_rar
scoreboard players operation @s genshin_wsl_wtype = @s genshin_wi108_wtype
scoreboard players operation @s genshin_wsl_atk = @s genshin_wi108_atk
scoreboard players operation @s genshin_wsl_sid = @s genshin_wi108_sid
scoreboard players operation @s genshin_wsl_eqby = @s genshin_wi108_eqby
scoreboard players operation @s genshin_wsl_sub = @s genshin_wi108_sub
scoreboard players operation @s genshin_wsl_subw = @s genshin_wi108_sub
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_wsl_subw /= #k genshin_const
scoreboard players operation @s genshin_wsl_subt = @s genshin_wi108_sub
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_wsl_subt %= #k genshin_const
execute if score @s genshin_wi108_asc matches 0 run scoreboard players set @s genshin_wsl_cap 20
execute if score @s genshin_wi108_asc matches 1 run scoreboard players set @s genshin_wsl_cap 40
execute if score @s genshin_wi108_asc matches 2 run scoreboard players set @s genshin_wsl_cap 50
execute if score @s genshin_wi108_asc matches 3 run scoreboard players set @s genshin_wsl_cap 60
execute if score @s genshin_wi108_asc matches 4 run scoreboard players set @s genshin_wsl_cap 70
execute if score @s genshin_wi108_asc matches 5 run scoreboard players set @s genshin_wsl_cap 80
execute if score @s genshin_wi108_asc matches 6 run scoreboard players set @s genshin_wsl_cap 90
scoreboard players operation @s genshin_gwid = @s genshin_wi108_id
function genshin:wep_cat
scoreboard players set @s genshin_wsl_state 0
execute if score @s genshin_wi108_lv >= @s genshin_wsl_cap run scoreboard players set @s genshin_wsl_state 1
execute if score @s genshin_wi108_lv >= @s genshin_wsl_cap if score @s genshin_gml matches ..70 if score @s genshin_wi108_asc matches 4.. run scoreboard players set @s genshin_wsl_state 2
execute if score @s genshin_wi108_lv >= @s genshin_wsl_cap if score @s genshin_gml matches 71.. if score @s genshin_wi108_asc matches 6.. run scoreboard players set @s genshin_wsl_state 2
scoreboard players operation @s genshin_wsl_cost = @s genshin_wi108_lv
scoreboard players operation @s genshin_wsl_cost *= @s genshin_gwrar
scoreboard players set #k genshin_const 8
scoreboard players operation @s genshin_wsl_cost /= #k genshin_const
scoreboard players add @s genshin_wsl_cost 1
execute if score @s genshin_wi108_asc matches 0 run scoreboard players set @s genshin_wsl_ascost 40
execute if score @s genshin_wi108_asc matches 1 run scoreboard players set @s genshin_wsl_ascost 80
execute if score @s genshin_wi108_asc matches 2 run scoreboard players set @s genshin_wsl_ascost 120
execute if score @s genshin_wi108_asc matches 3 run scoreboard players set @s genshin_wsl_ascost 180
execute if score @s genshin_wi108_asc matches 4 run scoreboard players set @s genshin_wsl_ascost 220
execute if score @s genshin_wi108_asc matches 5 run scoreboard players set @s genshin_wsl_ascost 260
scoreboard players operation @s genshin_wsl_pv = @s genshin_wi108_id
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_wsl_pv *= #k genshin_const
scoreboard players operation @s genshin_wsl_pv += @s genshin_wi108_ref
scoreboard players set @s genshin_wsl_refst 0
execute if score @s genshin_wsl_rar matches 3.. run scoreboard players set @s genshin_wsl_refst 2
execute if score @s genshin_wsl_rar matches 3.. if score @s genshin_wsl_ref matches 5.. run scoreboard players set @s genshin_wsl_refst 1
execute if score @s genshin_wsl_refst matches 2 run function genshin:wep_dupscan
