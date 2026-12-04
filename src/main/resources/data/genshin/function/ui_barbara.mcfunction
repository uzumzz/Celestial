function genshin:need_barbara
execute if score @s genshin_lv_barbara matches 90.. run scoreboard players set @s genshin_xp_barbara 0
scoreboard players operation @s genshin_xpct_barbara = @s genshin_xp_barbara
scoreboard players operation @s genshin_xpct_barbara *= #100 genshin_const
scoreboard players operation @s genshin_xpct_barbara /= @s genshin_need
execute if score @s genshin_xpct_barbara matches 101.. run scoreboard players set @s genshin_xpct_barbara 100
execute if score @s genshin_lv_barbara matches 90.. run scoreboard players set @s genshin_xpct_barbara 100
function genshin:art_recalc_barbara
