$rotate @s $(yaw) 0
$data merge entity @s {transformation:{right_rotation:{axis:[-1f,0f,0f],angle:$(pitch_radians)}},start_interpolation:0}
