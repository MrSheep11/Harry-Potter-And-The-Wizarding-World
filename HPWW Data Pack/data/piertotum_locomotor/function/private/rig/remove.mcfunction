function hpww:main/spells/function/api/uuid_selector/api/as_at_linked_entities {entities:"@e[type=minecraft:item_display,tag=piertotum_locomotor.player_display.root,distance=..8]",function:"piertotum_locomotor:player_display/remove/this"}
scoreboard players set @s piertotum_locomotor.rig_active 0

effect clear @s invisibility
item replace entity @s saddle with air