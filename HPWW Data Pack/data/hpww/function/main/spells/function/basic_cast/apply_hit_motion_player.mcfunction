function hpww:main/spells/function/levioso/function/reset_air_drag
function player_motion:api/launch_xyz
execute if entity @s[tag=levioso_active] run schedule function hpww:main/spells/function/levioso/function/set_air_drag 3t replace
