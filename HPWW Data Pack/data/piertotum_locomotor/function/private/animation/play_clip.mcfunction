$function piertotum_locomotor:player_display/animations/$(clip)/tween {duration:$(tween_ticks),to_frame:$(start_frame)}
$execute unless entity @s[tag=piertotum_locomotor.player_display.animation.$(clip).playing] run return fail
return run function piertotum_locomotor:private/animation/finish_tween
