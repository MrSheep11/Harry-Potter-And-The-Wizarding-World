tag @e[type=marker,tag=levioso_light] add levioso_light_remove
execute as @e[type=minecraft:marker,tag=hpww.trail,tag=trail_color_yellow] at @s positioned ~ ~-1 ~ align xyz run function hpww:main/spells/function/lumos/light/place
execute as @e[type=marker,tag=levioso_light_remove] at @s run function hpww:main/spells/function/lumos/light/remove
