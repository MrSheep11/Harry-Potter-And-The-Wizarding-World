# namespace:double_click

scoreboard players set @s left_click_timer 0
scoreboard players set @s left_click_count 0


$execute at @s run function piertotum_locomotor:at_cast_origin {function:"hpww:main/spells/function/$(slot_2)/$(slot_2)_function"}
