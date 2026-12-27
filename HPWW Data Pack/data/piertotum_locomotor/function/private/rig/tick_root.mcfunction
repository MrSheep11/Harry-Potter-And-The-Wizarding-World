scoreboard players set #body_found pi.rig.work 1
execute if score #body_dirty pi.rig.work matches 1 run function piertotum_locomotor:private/rig/apply_body_rotation with storage piertotum_locomotor:body_rotation
# Keep the player's feet as the origin, but use the root's yaw, not the player's gaze.
execute rotated as @s rotated ~ 0 positioned ^ ^ ^-0.15 unless entity @s[distance=..0.001] run tp @s ~ ~ ~
execute if score #head_dirty pi.rig.work matches 1 on passengers if entity @s[tag=piertotum_locomotor.player_display.node.head] run function piertotum_locomotor:private/rig/apply_head_rotation with storage piertotum_locomotor:head_rotation
scoreboard players set #hand_dirty pi.rig.work 0
$execute on passengers if entity @s[tag=piertotum_locomotor.player_display.node.right_arm] run function piertotum_locomotor:private/hand/read_pose {id:$(id)}
execute on passengers if entity @s[tag=piertotum.hand] run function piertotum_locomotor:private/hand/sync
