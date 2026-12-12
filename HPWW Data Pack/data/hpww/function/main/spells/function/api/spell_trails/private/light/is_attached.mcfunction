execute unless data entity @s item.components."minecraft:custom_data".hpww_trail_uuid run return 0
return run function hpww:main/spells/function/api/spell_trails/private/light/check_carrier with entity @s item.components."minecraft:custom_data"
