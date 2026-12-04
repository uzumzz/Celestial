scoreboard players operation @s genshin_wsel = @s genshin_wpage
scoreboard players set #k genshin_const 16
scoreboard players operation @s genshin_wsel *= #k genshin_const
scoreboard players add @s genshin_wsel 15
function genshin:wep_sel_refresh
