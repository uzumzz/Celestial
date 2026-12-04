function genshin:need_fischl
execute if score @s genshin_lv_fischl matches ..89 if score @s genshin_xp_fischl >= @s genshin_need run function genshin:lvlup_fischl
