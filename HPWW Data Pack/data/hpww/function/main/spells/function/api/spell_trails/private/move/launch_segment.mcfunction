# Ignore the caster only while the trail is leaving their hitbox.
$function hpww:main/spells/function/api/spell_trails/private/move/check_owner_clearance {owner:"$(owner)"}
execute if entity @s[tag=hpww.trail.owner_armed] run return run function hpww:main/spells/function/api/spell_trails/private/move/segment
$execute as $(owner) run tag @s add hpww.trail.caster
execute if data entity @s data.proxy_id run function hpww:main/spells/function/api/spell_trails/private/move/ignore_caster_proxy with entity @s data
function hpww:main/spells/function/api/spell_trails/private/move/segment
tag @e[type=minecraft:mannequin,tag=hpww.trail.caster,distance=..4] remove hpww.trail.caster
# Check the endpoint now, before the caster can move into it on the next tick.
$execute unless entity @s[tag=hpww.trail.owner_armed] as $(owner) run tag @s remove hpww.trail.caster
$execute unless entity @s[tag=hpww.trail.owner_armed] at @s run function hpww:main/spells/function/api/spell_trails/private/move/check_owner_clearance {owner:"$(owner)"}
