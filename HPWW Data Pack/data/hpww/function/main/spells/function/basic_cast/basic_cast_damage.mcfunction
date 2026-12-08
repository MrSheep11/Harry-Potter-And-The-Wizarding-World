# This callback's position is the actual contact point (or the trail's final point on a miss).
particle minecraft:crimson_spore ~ ~ ~ 0.5 0.5 0.5 2 100 force @a[distance=..40]
particle minecraft:flash{color:-1762573513} ~ ~ ~ 0.5 0.5 0.5 1 1 force @a[distance=..40]
function hpww:main/spells/function/api/spell_trails/api/as_hit_entity {function:"hpww:main/spells/function/basic_cast/on_trail_hit"}
