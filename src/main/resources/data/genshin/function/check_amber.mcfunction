function genshin:need_amber
execute if score @s genshin_lv_amber matches ..89 if score @s genshin_xp_amber >= @s genshin_need run function genshin:lvlup_amber
