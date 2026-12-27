# namespace:single_click
scoreboard players set @s right_click_timer 0
scoreboard players set @s right_click_count 0


$execute at @s run function piertotum_locomotor:at_cast_origin {function:"hpww:main/spells/function/$(slot_3)/$(slot_3)_function"}
