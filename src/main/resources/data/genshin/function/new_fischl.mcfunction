tag @s add genshin_own_fischl
palladium data-attachment set entity @s genshin:last_wish fischl
palladium data-attachment set entity @s genshin:last_wish_new yes
title @s title {"text": "Fischl", "color": "gold"}
title @s subtitle {"text": "4-Star - New character!", "color": "yellow"}
tellraw @s [{"text":"Wish: ","color":"gray"},{"text":"Fischl","color":"gold"},{"text":" joined your collection!","color":"gray"}]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.2
particle minecraft:totem_of_undying ~ ~1 ~ 0.5 0.8 0.5 0.3 40
