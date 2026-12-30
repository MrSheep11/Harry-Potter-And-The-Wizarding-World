# The pickup interaction sits 0.07 blocks above the display.
scoreboard players set #started hpww.accio.age 0
execute as @n[type=minecraft:item_display,tag=expelliarmus_disarmed_wand,tag=expelliarmus_wand_landed,tag=!hpww.accio.flying,distance=..0.2] store success score #started hpww.accio.age run function hpww:main/spells/function/accio/function/hit_wand
execute if score #started hpww.accio.age matches 1 run kill @s
