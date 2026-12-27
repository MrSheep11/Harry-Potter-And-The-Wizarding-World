$execute if entity @s[tag=piertotum_locomotor.player_display.animation.$(clip).playing] run return 1
$return run function piertotum_locomotor:private/animation/play_clip {clip:"$(clip)",tween_ticks:$(tween_ticks),start_frame:$(start_frame)}
