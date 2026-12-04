scoreboard players remove @s genshin_wpage 1
execute if score @s genshin_wpage matches ..-1 run scoreboard players set @s genshin_wpage 0
function genshin:wep_page_refresh
