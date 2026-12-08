# Timing or selection changed, not the bindings. Never rebuild the page cache here.
execute if score @s SpellWheelStatus matches 1 run scoreboard players set @s spell_wheel_display_dirty 1
return 1
