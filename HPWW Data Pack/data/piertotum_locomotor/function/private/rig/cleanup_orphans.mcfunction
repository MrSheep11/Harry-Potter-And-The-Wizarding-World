scoreboard players operation #owner pi.rig.id = @s aj.id
execute if function piertotum_locomotor:private/rig/has_owner run return 0
execute store result storage piertotum_locomotor:rig current.id int 1 run scoreboard players get @s aj.id
function piertotum_locomotor:private/hand/erase_cache with storage piertotum_locomotor:rig current
function piertotum_locomotor:private/rig/remove_root
