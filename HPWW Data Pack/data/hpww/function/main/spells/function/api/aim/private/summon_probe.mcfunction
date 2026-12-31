# The execution position is already seven horizontal blocks ahead of the owner.
tag @e[type=minecraft:marker,tag=hpww.spell_wheel.api.aiming.probe,tag=hpww.spell_wheel.api.new_probe,distance=..0.01] remove hpww.spell_wheel.api.new_probe
summon minecraft:marker ~ ~ ~ {Tags:["hpww.spell_wheel.api.aiming.probe","hpww.spell_wheel.api.new_probe"]}
function hpww:main/spells/function/api/uuid_selector/api/link_entities {entity:"@e[type=minecraft:marker,tag=hpww.spell_wheel.api.aiming.probe,tag=hpww.spell_wheel.api.new_probe,distance=..0.01,limit=1,sort=nearest]"}
tag @e[type=minecraft:marker,tag=hpww.spell_wheel.api.aiming.probe,tag=hpww.spell_wheel.api.new_probe,distance=..0.01,scores={hpww.api.UUID_Linked=1..},limit=1] add hpww.aim.updated
tag @e[type=minecraft:marker,tag=hpww.spell_wheel.api.aiming.probe,tag=hpww.spell_wheel.api.new_probe,distance=..0.01,scores={hpww.api.UUID_Linked=1..},limit=1] add hpww.aim.current
tag @e[type=minecraft:marker,tag=hpww.spell_wheel.api.aiming.probe,tag=hpww.spell_wheel.api.new_probe,distance=..0.01,limit=1,sort=nearest] remove hpww.spell_wheel.api.new_probe
