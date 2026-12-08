# Backward-compatible internal entry for older callers forcing a trail to end.
execute if entity @s[type=minecraft:marker,tag=hpww.trail] at @s run return run function hpww:main/spells/function/api/spell_trails/private/finish/expire
kill @s
