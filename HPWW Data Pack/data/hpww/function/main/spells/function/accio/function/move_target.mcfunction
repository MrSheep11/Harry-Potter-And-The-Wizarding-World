execute if entity @s[type=minecraft:item] run return run function hpww:main/spells/function/accio/function/move_item
execute if entity @s[type=minecraft:item_display] run return run function hpww:main/spells/function/accio/function/move_item

# Stop outside the caster's hitbox so the target has room to settle.
execute at @a[tag=hpww.accio.receiver,limit=1] positioned ~ ~0.65 ~ if entity @s[distance=..1.6] at @s run return run function hpww:main/spells/function/accio/function/finish_flight
execute if entity @s[type=minecraft:player] run return run function hpww:main/spells/function/accio/function/move_player
function hpww:main/spells/function/accio/function/move_mob
