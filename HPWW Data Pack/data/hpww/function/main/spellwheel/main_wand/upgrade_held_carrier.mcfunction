# Convert legacy HPWW wands in place when held, preserving their item data.
execute if items entity @s weapon.mainhand minecraft:structure_block[custom_data~{wand:1b}] run item modify entity @s weapon.mainhand hpww:main_wand/upgrade_carrier
execute if items entity @s weapon.offhand minecraft:structure_block[custom_data~{wand:1b}] run item modify entity @s weapon.offhand hpww:main_wand/upgrade_carrier
