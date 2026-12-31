# Refresh a missing UUID before using the existing player-to-entity links.
execute unless score @s spell_uuid_0 matches -2147483648..2147483647 run function hpww:main/spells/function/other/store_uuid
execute unless score @s spell_uuid_1 matches -2147483648..2147483647 run function hpww:main/spells/function/other/store_uuid
execute unless score @s spell_uuid_2 matches -2147483648..2147483647 run function hpww:main/spells/function/other/store_uuid
execute unless score @s spell_uuid_3 matches -2147483648..2147483647 run function hpww:main/spells/function/other/store_uuid
execute if score @s spell_uuid_0 matches 0 if score @s spell_uuid_1 matches 0 if score @s spell_uuid_2 matches 0 if score @s spell_uuid_3 matches 0 run function hpww:main/spells/function/other/store_uuid

# The linked-entity API runs the callback only on this player's probes in this dimension.
scoreboard players set #aim.probe_moved hpww.api.UUID_Selector 0
function hpww:main/spells/function/api/uuid_selector/api/as_at_linked_entities {entities:"@e[type=minecraft:marker,tag=hpww.spell_wheel.api.aiming.probe,distance=0..]",function:"hpww:main/spells/function/api/aim/private/move_probe"}
execute if score #aim.probe_moved hpww.api.UUID_Selector matches 0 at @s anchored feet rotated ~ 0 positioned ^ ^ ^7 run function hpww:main/spells/function/api/aim/private/summon_probe

# Search at the linked marker, including the initial summon tick.
execute at @e[type=minecraft:marker,tag=hpww.aim.current,limit=1,distance=..7.001] run function hpww:main/spells/function/api/aim/private/select
tag @e[type=minecraft:marker,tag=hpww.aim.current,distance=..7.001] remove hpww.aim.current
