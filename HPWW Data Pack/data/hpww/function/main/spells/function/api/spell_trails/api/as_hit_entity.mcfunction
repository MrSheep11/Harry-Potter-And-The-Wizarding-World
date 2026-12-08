# From an end callback, run as the exact victim at its position with the incoming rotation.
execute unless entity @s[type=minecraft:marker,tag=trail_entity_checker] run return fail
execute unless data storage hpww:trail_storage out.hit_entity run return 0
$data modify storage hpww:trail_runtime hit_call set value {function:"$(function)"}
data modify storage hpww:trail_runtime hit_call.target set from storage hpww:trail_storage out.hit_entity
return run function hpww:main/spells/function/api/spell_trails/private/finish/as_hit_entity with storage hpww:trail_runtime hit_call
