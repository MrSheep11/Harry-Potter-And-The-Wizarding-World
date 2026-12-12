# Legacy trail light blocks are only reclaimed on reload; Chroma owns new trail lighting.
execute as @e[type=minecraft:marker,tag=levioso_light] at @s run function hpww:main/spells/function/lumos/light/remove
