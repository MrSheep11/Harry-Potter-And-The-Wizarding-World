# Emit the first selected frame now, even if this cast ran after the wheel tick.
execute if score @s SpellWheelStatus matches 1 run function hpww:main/spellwheel/wheel/function/display/start
return 1
