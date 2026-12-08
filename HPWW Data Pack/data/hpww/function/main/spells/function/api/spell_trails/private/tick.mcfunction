# One scan of loaded trail carriers; no per-trail scheduler or orphan anchor scan.
execute as @e[type=minecraft:marker,tag=hpww.trail] at @s run function hpww:main/spells/function/api/spell_trails/private/move/tick
