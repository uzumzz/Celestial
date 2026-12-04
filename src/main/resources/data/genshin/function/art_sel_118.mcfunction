scoreboard players operation @s genshin_sel_kind = @s genshin_ai118_kind
scoreboard players operation @s genshin_sel_set = @s genshin_ai118_set
scoreboard players operation @s genshin_sel_slot = @s genshin_ai118_slot
scoreboard players operation @s genshin_sel_main = @s genshin_ai118_main
scoreboard players operation @s genshin_sel_mv = @s genshin_ai118_mv
scoreboard players operation @s genshin_sel_lv = @s genshin_ai118_lv
scoreboard players operation @s genshin_sel_n = @s genshin_ai118_n
scoreboard players operation @s genshin_sel_eqby = @s genshin_ai118_eqby
scoreboard players operation @s genshin_sel_s1 = @s genshin_ai118_s1
scoreboard players operation @s genshin_sel_s2 = @s genshin_ai118_s2
scoreboard players operation @s genshin_sel_s3 = @s genshin_ai118_s3
scoreboard players operation @s genshin_sel_s4 = @s genshin_ai118_s4
scoreboard players operation @s genshin_sel_v1 = @s genshin_ai118_v1
scoreboard players operation @s genshin_sel_v2 = @s genshin_ai118_v2
scoreboard players operation @s genshin_sel_v3 = @s genshin_ai118_v3
scoreboard players operation @s genshin_sel_v4 = @s genshin_ai118_v4
scoreboard players operation @s genshin_sel_mvw = @s genshin_sel_mv
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_sel_mvw /= #k genshin_const
scoreboard players operation @s genshin_sel_mvt = @s genshin_sel_mv
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_sel_mvt %= #k genshin_const
scoreboard players operation @s genshin_sel_v1w = @s genshin_sel_v1
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_sel_v1w /= #k genshin_const
scoreboard players operation @s genshin_sel_v1t = @s genshin_sel_v1
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_sel_v1t %= #k genshin_const
scoreboard players operation @s genshin_sel_v2w = @s genshin_sel_v2
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_sel_v2w /= #k genshin_const
scoreboard players operation @s genshin_sel_v2t = @s genshin_sel_v2
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_sel_v2t %= #k genshin_const
scoreboard players operation @s genshin_sel_v3w = @s genshin_sel_v3
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_sel_v3w /= #k genshin_const
scoreboard players operation @s genshin_sel_v3t = @s genshin_sel_v3
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_sel_v3t %= #k genshin_const
scoreboard players operation @s genshin_sel_v4w = @s genshin_sel_v4
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_sel_v4w /= #k genshin_const
scoreboard players operation @s genshin_sel_v4t = @s genshin_sel_v4
scoreboard players set #k genshin_const 10
scoreboard players operation @s genshin_sel_v4t %= #k genshin_const
scoreboard players operation @s genshin_sel_cost = @s genshin_ai118_lv
scoreboard players add @s genshin_sel_cost 2
scoreboard players operation @s genshin_sel_next = @s genshin_ai118_lv
scoreboard players set #k genshin_const 4
scoreboard players operation @s genshin_sel_next /= #k genshin_const
scoreboard players add @s genshin_sel_next 1
scoreboard players set #k genshin_const 4
scoreboard players operation @s genshin_sel_next *= #k genshin_const
execute if score @s genshin_ai118_lv matches 20.. run scoreboard players set @s genshin_sel_next 0
