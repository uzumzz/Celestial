tag @s add genshin_own_barbara
palladium data-attachment set entity @s genshin:last_wish barbara
palladium data-attachment set entity @s genshin:last_wish_new yes
title @s title {"text": "Barbara", "color": "gold"}
title @s subtitle {"text": "4-Star - New character!", "color": "yellow"}
tellraw @s [{"text":"Wish: ","color":"gray"},{"text":"Barbara","color":"gold"},{"text":" joined your collection!","color":"gray"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.2
particle minecraft:totem_of_undying ~ ~1 ~ 0.5 0.8 0.5 0.3 40
