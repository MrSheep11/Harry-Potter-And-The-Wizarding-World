# namespace:double_click

scoreboard players set @s right_click_timer 0
scoreboard players set @s right_click_count 0

$execute at @s run function hpww:main/spells/function/$(slot_4)/$(slot_4)_function
