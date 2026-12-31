function mcfentitymap:internal/uuid/get_uuid
data modify storage hpww:trail_spawn input.owner set from storage uuid:out plain
execute if entity @s[type=minecraft:player] run data modify storage hpww:trail_spawn input.caster_uuid set from entity @s UUID
execute if entity @s[type=minecraft:player,tag=hpww.aim.outline,scores={SpellWheelStatus=1}] unless entity @s[x_rotation=-90..-30] unless entity @s[x_rotation=30..90] run function hpww:main/spells/function/api/uuid_selector/api/as_at_linked_entities {entities:"@e[type=minecraft:marker,tag=hpww.spell_wheel.api.aiming.probe,tag=hpww.aim.updated,distance=..14]",function:"hpww:main/spells/function/api/spell_trails/private/spawn/read_target"}
