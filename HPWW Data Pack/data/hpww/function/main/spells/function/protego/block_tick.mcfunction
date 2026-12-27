scoreboard players remove @s protego_block_timer 1
execute if score @s protego_block_timer matches 1.. run function piertotum_locomotor:at_cast_origin {function:"hpww:main/spells/function/protego/block_tp_aj"}
