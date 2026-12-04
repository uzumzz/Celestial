execute store result score @s genshin_tmp run experience query @s levels
execute if score @s genshin_lv_barbara matches 90.. run title @s actionbar {"text": "Barbara is already at the maximum level", "color": "yellow"}
execute unless score @s genshin_lv_barbara matches 90.. unless score @s genshin_tmp matches 1.. run title @s actionbar {"text": "You need 1 Minecraft XP level", "color": "red"}
execute unless score @s genshin_lv_barbara matches 90.. if score @s genshin_tmp matches 1.. run function genshin:xpdo1_barbara
