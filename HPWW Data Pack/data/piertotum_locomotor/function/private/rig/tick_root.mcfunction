scoreboard players set #body_found pi.camera.work 1
execute unless entity @s[distance=..0.001] run tp @s ~ ~ ~
execute if score #body_dirty pi.camera.work matches 1 run function piertotum_locomotor:private/rig/apply_body_rotation with storage piertotum_locomotor:body_rotation
execute if score #head_dirty pi.camera.work matches 1 on passengers if entity @s[tag=piertotum_locomotor.player_display.node.head] run function piertotum_locomotor:private/rig/apply_head_rotation with storage piertotum_locomotor:head_rotation
scoreboard players set #hand_dirty pi.camera.work 0
$execute on passengers if entity @s[tag=piertotum_locomotor.player_display.node.right_arm] run function piertotum_locomotor:private/hand/read_pose {id:$(id)}
execute on passengers if entity @s[tag=piertotum.hand] run function piertotum_locomotor:private/hand/sync
