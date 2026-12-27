function piertotum_locomotor:player_display/animations/pause_all
function piertotum_locomotor:player_display/apply_default_pose
$execute on passengers if entity @s[tag=piertotum_locomotor.player_display.bone,tag=!piertotum.free_head] run data merge entity @s {interpolation_duration:$(tween_ticks),start_interpolation:0}
return 1
