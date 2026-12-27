execute unless entity @s[tag=piertotum.free_head] run tag @s add piertotum.free_head
$rotate @s $(yaw) 0
$execute if score #pitch_dirty pi.camera.work matches 1 run data merge entity @s {transformation:{right_rotation:{axis:[-1f,0f,0f],angle:$(pitch_radians)}},interpolation_duration:1,start_interpolation:0}
