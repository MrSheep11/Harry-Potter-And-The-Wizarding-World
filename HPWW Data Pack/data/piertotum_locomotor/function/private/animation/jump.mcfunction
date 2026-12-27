$function #piertotum_locomotor:animation/jump_tween {duration:$(tween_ticks),to_frame:$(start_frame)}
execute if entity @s[tag=piertotum_locomotor.player_display.animation.jump.playing] run return run function piertotum_locomotor:private/animation/finish_tween
$execute unless data storage piertotum_locomotor:animation_definitions clips."$(fallback)" run return fail
$return run function piertotum_locomotor:private/animation/play_if_stopped with storage piertotum_locomotor:animation_definitions clips."$(fallback)"
