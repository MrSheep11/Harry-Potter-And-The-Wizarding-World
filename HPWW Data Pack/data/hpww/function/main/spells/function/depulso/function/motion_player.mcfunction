function hpww:main/spells/function/levioso/function/reset_air_drag
function player_motion:api/launch_xyz
execute if entity @s[tag=levioso_active] run function hpww:main/spells/function/levioso/function/end
function hpww:main/spells/function/depulso/function/hit_particles
