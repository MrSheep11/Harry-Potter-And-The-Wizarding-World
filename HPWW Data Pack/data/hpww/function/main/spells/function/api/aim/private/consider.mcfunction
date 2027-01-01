execute if entity @s[type=minecraft:player,gamemode=spectator] run return 0
execute if data entity @s {Invisible:1b} run return 0
execute if data entity @s {invisible:1b} run return 0
execute if data entity @s active_effects[{id:"minecraft:invisibility"}] run return 0
execute if data entity @s {view_range:0.0f} run return 0
execute if data entity @s {transformation:{scale:[0.0f,0.0f,0.0f]}} run return 0
execute if entity @s[type=minecraft:item_display] unless data entity @s item.id run return 0
execute if data entity @s item.components{"minecraft:item_model":"chroma:marker"} run return 0
execute if data entity @s item.components{"minecraft:item_model":"minecraft:air"} run return 0
execute if data entity @s block_state{Name:"minecraft:air"} run return 0
execute if data entity @s {text_opacity:0b} run return 0
tag @s add hpww.aim.candidate
