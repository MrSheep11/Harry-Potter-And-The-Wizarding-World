function mcfentitymap:internal/uuid/get_uuid
data modify storage hpww:trail_spawn input.owner set from storage uuid:out plain
execute if entity @s[type=minecraft:player] run data modify storage hpww:trail_spawn input.caster_uuid set from entity @s UUID
