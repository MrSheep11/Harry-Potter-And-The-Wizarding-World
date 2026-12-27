execute store result score #next piertotum_locomotor.movement.state run function piertotum_locomotor:private/movement/detect
execute if score @s piertotum_locomotor.movement.state = #next piertotum_locomotor.movement.state unless score @s piertotum_locomotor.movement.jumped matches 1.. run return 0

execute if function piertotum_locomotor:private/movement/apply run scoreboard players operation @s piertotum_locomotor.movement.state = #next piertotum_locomotor.movement.state
scoreboard players reset @s piertotum_locomotor.movement.jumped
