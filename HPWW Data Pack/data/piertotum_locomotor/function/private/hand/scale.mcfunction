execute store result score #grip_scale pi.rig.work run data get storage piertotum_locomotor:rig held.transform.scale[0] 1000
scoreboard players operation #ox pi.rig.work *= #grip_scale pi.rig.work
scoreboard players operation #ox pi.rig.work /= #unit pi.rig.work
execute store result score #grip_scale pi.rig.work run data get storage piertotum_locomotor:rig held.transform.scale[1] 1000
scoreboard players operation #oy pi.rig.work *= #grip_scale pi.rig.work
scoreboard players operation #oy pi.rig.work /= #unit pi.rig.work
execute store result score #grip_scale pi.rig.work run data get storage piertotum_locomotor:rig held.transform.scale[2] 1000
scoreboard players operation #oz pi.rig.work *= #grip_scale pi.rig.work
scoreboard players operation #oz pi.rig.work /= #unit pi.rig.work
