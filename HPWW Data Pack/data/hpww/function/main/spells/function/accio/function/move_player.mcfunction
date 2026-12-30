# Players glide in short, checked steps since commands cannot write a player's Motion.
# Raise them off the ground when there is room above their head.
execute if score @s hpww.accio.age matches 1..4 positioned ~ ~0.15 ~ if function hpww:main/spells/function/accio/function/player_clear run tp @s ~ ~ ~
execute if score @s hpww.accio.age matches 5.. unless block ~ ~-0.38 ~ #bs.hitbox:can_pass_through positioned ~ ~0.12 ~ if function hpww:main/spells/function/accio/function/player_clear run tp @s ~ ~ ~
# Increase speed by taking extra checked steps when there is room to travel.
execute at @s run function hpww:main/spells/function/accio/function/player_step
execute if entity @s[tag=hpww.accio.flying] if score @s hpww.accio.age matches 1.. at @s unless entity @a[tag=hpww.accio.receiver,distance=..3] run function hpww:main/spells/function/accio/function/player_step
execute if entity @s[tag=hpww.accio.flying] if score @s hpww.accio.age matches 2.. at @s unless entity @a[tag=hpww.accio.receiver,distance=..4] run function hpww:main/spells/function/accio/function/player_step
execute if entity @s[tag=hpww.accio.flying] if score @s hpww.accio.age matches 3.. at @s unless entity @a[tag=hpww.accio.receiver,distance=..4] run function hpww:main/spells/function/accio/function/player_step
execute if entity @s[tag=hpww.accio.flying] if score @s hpww.accio.age matches 5.. at @s unless entity @a[tag=hpww.accio.receiver,distance=..5] run function hpww:main/spells/function/accio/function/player_step
execute if entity @s[tag=hpww.accio.flying] if score @s hpww.accio.age matches 6.. at @s unless entity @a[tag=hpww.accio.receiver,distance=..5] run function hpww:main/spells/function/accio/function/player_step
