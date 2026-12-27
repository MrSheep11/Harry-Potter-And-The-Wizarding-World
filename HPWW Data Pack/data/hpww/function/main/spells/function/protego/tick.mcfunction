scoreboard players remove @s protego_activated 1
execute if score @s protego_activated matches 0 run return run function hpww:main/spells/function/protego/protego_end
function piertotum_locomotor:at_cast_origin {function:"hpww:main/spells/function/protego/protego_function"}
