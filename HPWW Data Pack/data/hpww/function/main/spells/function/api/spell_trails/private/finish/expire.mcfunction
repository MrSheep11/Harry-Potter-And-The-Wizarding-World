# Preserve the end hook on timeout, but never supply a victim on a miss.
data modify storage hpww:trail_storage out set from entity @s data
return run function hpww:main/spells/function/api/spell_trails/private/finish/callback
