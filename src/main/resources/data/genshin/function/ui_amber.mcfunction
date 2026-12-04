function genshin:need_amber
execute if score @s genshin_lv_amber matches 90.. run scoreboard players set @s genshin_xp_amber 0
scoreboard players operation @s genshin_xpct_amber = @s genshin_xp_amber
scoreboard players operation @s genshin_xpct_amber *= #100 genshin_const
scoreboard players operation @s genshin_xpct_amber /= @s genshin_need
execute if score @s genshin_xpct_amber matches 101.. run scoreboard players set @s genshin_xpct_amber 100
execute if score @s genshin_lv_amber matches 90.. run scoreboard players set @s genshin_xpct_amber 100
function genshin:art_recalc_amber
