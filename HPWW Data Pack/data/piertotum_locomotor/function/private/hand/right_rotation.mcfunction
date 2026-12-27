# Compose the post-scale rotation with the vanilla hand basis. Display rendering supplies the last 180 Y.
function piertotum_locomotor:private/hand/rotate_grip
scoreboard players operation #q pi.rig.work = #qy pi.rig.work
scoreboard players operation #q pi.rig.work += #qz pi.rig.work
execute store result storage piertotum_locomotor:rig held.transform.right_rotation[0] float 0.00070710678 run scoreboard players get #q pi.rig.work
scoreboard players operation #q pi.rig.work = #qw pi.rig.work
scoreboard players operation #q pi.rig.work += #qx pi.rig.work
execute store result storage piertotum_locomotor:rig held.transform.right_rotation[1] float -0.00070710678 run scoreboard players get #q pi.rig.work
scoreboard players operation #q pi.rig.work = #qx pi.rig.work
scoreboard players operation #q pi.rig.work -= #qw pi.rig.work
execute store result storage piertotum_locomotor:rig held.transform.right_rotation[2] float -0.00070710678 run scoreboard players get #q pi.rig.work
scoreboard players operation #q pi.rig.work = #qz pi.rig.work
scoreboard players operation #q pi.rig.work -= #qy pi.rig.work
execute store result storage piertotum_locomotor:rig held.transform.right_rotation[3] float -0.00070710678 run scoreboard players get #q pi.rig.work
