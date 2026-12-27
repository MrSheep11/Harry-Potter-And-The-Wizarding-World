# Compose the post-scale rotation with the vanilla hand basis. Display rendering supplies the last 180 Y.
function piertotum_locomotor:private/hand/rotate_grip
scoreboard players operation #q pi.camera.work = #qy pi.camera.work
scoreboard players operation #q pi.camera.work += #qz pi.camera.work
execute store result storage piertotum_locomotor:camera held.transform.right_rotation[0] float 0.00070710678 run scoreboard players get #q pi.camera.work
scoreboard players operation #q pi.camera.work = #qw pi.camera.work
scoreboard players operation #q pi.camera.work += #qx pi.camera.work
execute store result storage piertotum_locomotor:camera held.transform.right_rotation[1] float -0.00070710678 run scoreboard players get #q pi.camera.work
scoreboard players operation #q pi.camera.work = #qx pi.camera.work
scoreboard players operation #q pi.camera.work -= #qw pi.camera.work
execute store result storage piertotum_locomotor:camera held.transform.right_rotation[2] float -0.00070710678 run scoreboard players get #q pi.camera.work
scoreboard players operation #q pi.camera.work = #qz pi.camera.work
scoreboard players operation #q pi.camera.work -= #qy pi.camera.work
execute store result storage piertotum_locomotor:camera held.transform.right_rotation[3] float -0.00070710678 run scoreboard players get #q pi.camera.work
