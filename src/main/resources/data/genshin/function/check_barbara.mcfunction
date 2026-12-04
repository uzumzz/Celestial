function genshin:need_barbara
execute if score @s genshin_lv_barbara matches ..89 if score @s genshin_xp_barbara >= @s genshin_need run function genshin:lvlup_barbara
