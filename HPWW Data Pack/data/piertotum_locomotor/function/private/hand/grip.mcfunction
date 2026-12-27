# Vanilla right-hand anchor, in thousandths of a block in the arm pivot frame.
scoreboard players set #ox pi.rig.work 63
scoreboard players set #oy pi.rig.work -625
scoreboard players set #oz pi.rig.work -125
# Test exact arrays by comparing writes; SNBT list predicates ignore order.
data modify storage piertotum_locomotor:rig grip_quaternion set value [0f,0f,0f,1f]
execute store success score #joint pi.rig.work run data modify storage piertotum_locomotor:rig grip_quaternion set from storage piertotum_locomotor:rig held.transform.right_rotation
execute if score #joint pi.rig.work matches 1 run function piertotum_locomotor:private/hand/right_rotation
execute if score #joint pi.rig.work matches 0 run data modify storage piertotum_locomotor:rig held.transform.right_rotation set value [0f,-0.70710677f,0.70710677f,0f]
data modify storage piertotum_locomotor:rig arm_scale set value [1f,1f,1f]
execute store success score #scaled pi.rig.work run data modify storage piertotum_locomotor:rig arm_scale set from storage piertotum_locomotor:rig held.transform.scale
execute if score #scaled pi.rig.work matches 1 run function piertotum_locomotor:private/hand/scale
data modify storage piertotum_locomotor:rig grip_quaternion set from storage piertotum_locomotor:rig held.transform.left_rotation
function piertotum_locomotor:private/hand/rotate_grip
function piertotum_locomotor:private/hand/store_grip
