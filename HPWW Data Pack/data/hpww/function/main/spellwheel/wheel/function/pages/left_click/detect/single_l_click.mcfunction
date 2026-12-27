
# Ran from lc tick
scoreboard players set @s left_click_timer 0
scoreboard players set @s left_click_count 0

#single click




#lumos detect


$execute at @s run function piertotum_locomotor:at_cast_origin {function:"hpww:main/spells/function/$(slot_1)/$(slot_1)_function"}
