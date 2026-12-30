execute as @e[type=item_display,tag=expelliarmus_disarmed_wand,tag=!expelliarmus_wand_landed,tag=!hpww.accio.flying] at @s run function hpww:main/spells/function/expelliarmus/function/disarmed_wand/physics
execute as @e[type=interaction,tag=expelliarmus_wand_pickup] at @s unless entity @n[type=item_display,tag=expelliarmus_disarmed_wand,tag=expelliarmus_wand_landed,tag=!hpww.accio.flying,distance=..3] run kill @s
execute as @e[type=interaction,tag=expelliarmus_wand_pickup] at @s if data entity @s interaction run function hpww:main/spells/function/expelliarmus/function/disarmed_wand/pickup

execute as @e[type=interaction, tag=expelliarmus_wand_pickup] at @s run particle dust{color:[1,1,1],scale:0.5} ~ ~0.05 ~ 0 0.5 0 1 10
