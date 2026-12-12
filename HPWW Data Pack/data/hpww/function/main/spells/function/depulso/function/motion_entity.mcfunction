
execute if entity @s[tag=levioso_active] run function hpww:main/spells/function/levioso/function/reset_air_drag

execute store result entity @s Motion[0] double 0.0001 run scoreboard players get $x player_motion.api.launch
execute store result entity @s Motion[1] double 0.0001 run scoreboard players get $y player_motion.api.launch
execute store result entity @s Motion[2] double 0.0001 run scoreboard players get $z player_motion.api.launch

execute if entity @s[tag=levioso_active] run function hpww:main/spells/function/levioso/function/end
function hpww:main/spells/function/depulso/function/hit_particles

