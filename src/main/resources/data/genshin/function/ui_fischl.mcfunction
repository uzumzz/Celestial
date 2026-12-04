function genshin:need_fischl
execute if score @s genshin_lv_fischl matches 90.. run scoreboard players set @s genshin_xp_fischl 0
scoreboard players operation @s genshin_xpct_fischl = @s genshin_xp_fischl
scoreboard players operation @s genshin_xpct_fischl *= #100 genshin_const
scoreboard players operation @s genshin_xpct_fischl /= @s genshin_need
execute if score @s genshin_xpct_fischl matches 101.. run scoreboard players set @s genshin_xpct_fischl 100
execute if score @s genshin_lv_fischl matches 90.. run scoreboard players set @s genshin_xpct_fischl 100
function genshin:art_recalc_fischl
