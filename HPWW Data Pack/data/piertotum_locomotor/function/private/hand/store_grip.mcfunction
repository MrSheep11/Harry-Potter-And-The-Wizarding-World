# The arm uses Player Display's -1024 Y encoding; held items use normal coordinates.
execute store result score #px pi.rig.work run data get storage piertotum_locomotor:rig held.transform.translation[0] 1000
scoreboard players operation #px pi.rig.work += #ox pi.rig.work
execute store result storage piertotum_locomotor:rig held.transform.translation[0] float 0.001 run scoreboard players get #px pi.rig.work
execute store result score #py pi.rig.work run data get storage piertotum_locomotor:rig held.transform.translation[1] 1000
scoreboard players add #py pi.rig.work 1024000
scoreboard players operation #py pi.rig.work += #oy pi.rig.work
execute store result storage piertotum_locomotor:rig held.transform.translation[1] float 0.001 run scoreboard players get #py pi.rig.work
execute store result score #pz pi.rig.work run data get storage piertotum_locomotor:rig held.transform.translation[2] 1000
scoreboard players operation #pz pi.rig.work += #oz pi.rig.work
execute store result storage piertotum_locomotor:rig held.transform.translation[2] float 0.001 run scoreboard players get #pz pi.rig.work
