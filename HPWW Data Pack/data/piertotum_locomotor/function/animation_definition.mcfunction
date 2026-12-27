# clip: exported Animated Java animation ID. start_frame: zero-based frame.
# tween_ticks: blend into the destination pose; 0 skips the blend (20 ticks = 1 second).
data modify storage piertotum_locomotor:animation_definitions clips set value {}
data modify storage piertotum_locomotor:animation_definitions clips.walk set value {clip:"walk",tween_ticks:3,start_frame:0}
data modify storage piertotum_locomotor:animation_definitions clips.sprint set value {clip:"sprint",tween_ticks:3,start_frame:0}
data modify storage piertotum_locomotor:animation_definitions clips.jump set value {clip:"jump",tween_ticks:1,start_frame:0,fallback:"walk"}
data modify storage piertotum_locomotor:animation_definitions clips.idle set value {clip:"idle",tween_ticks:3}

# Add exported clips here. Jump automatically uses its fallback until jump is exported.
# data modify storage piertotum_locomotor:animation_definitions clips.sneak set value {clip:"sneak",tween_ticks:3,start_frame:0}

# Strafe yaw relative to the player's view, in hundredths of a degree.
scoreboard players set #strafe_left piertotum_locomotor.math.body_yaw -4500
scoreboard players set #strafe_right piertotum_locomotor.math.body_yaw 4500
# A/D press, release and reversal duration in ticks. Set to 0 for instant turns.
scoreboard players set #strafe_ticks piertotum_locomotor.math.body_yaw 5
