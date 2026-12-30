# Use a point above the caster's feet so the wand rises into reach.
execute at @a[tag=hpww.accio.receiver,limit=1] positioned ~ ~0.8 ~ if entity @s[distance=..0.45] at @s run return run function hpww:main/spells/function/accio/function/finish_flight
execute positioned ~ ~-0.8 ~ facing entity @a[tag=hpww.accio.receiver,limit=1] feet positioned ~ ~0.8 ~ positioned ^ ^ ^0.21 if block ~ ~ ~ #bs.hitbox:can_pass_through run return run tp @s ~ ~ ~
return run function hpww:main/spells/function/accio/function/finish_flight
