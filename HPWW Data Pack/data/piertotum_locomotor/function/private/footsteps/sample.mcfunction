# Binary lookup against the 26.4 block registry. Runs only on a moving footfall.
scoreboard players set #surface pi.camera.work 0
execute if block ~ ~ ~ #piertotum_locomotor:footsteps/bit_0 run scoreboard players add #surface pi.camera.work 1
execute if block ~ ~ ~ #piertotum_locomotor:footsteps/bit_1 run scoreboard players add #surface pi.camera.work 2
execute if block ~ ~ ~ #piertotum_locomotor:footsteps/bit_2 run scoreboard players add #surface pi.camera.work 4
execute if block ~ ~ ~ #piertotum_locomotor:footsteps/bit_3 run scoreboard players add #surface pi.camera.work 8
execute if block ~ ~ ~ #piertotum_locomotor:footsteps/bit_4 run scoreboard players add #surface pi.camera.work 16
execute if block ~ ~ ~ #piertotum_locomotor:footsteps/bit_5 run scoreboard players add #surface pi.camera.work 32
execute if block ~ ~ ~ #piertotum_locomotor:footsteps/bit_6 run scoreboard players add #surface pi.camera.work 64
execute if block ~ ~ ~ #piertotum_locomotor:footsteps/bit_7 run scoreboard players add #surface pi.camera.work 128
execute if block ~ ~ ~ #piertotum_locomotor:footsteps/bit_8 run scoreboard players add #surface pi.camera.work 256
execute if block ~ ~ ~ #piertotum_locomotor:footsteps/bit_9 run scoreboard players add #surface pi.camera.work 512
execute if block ~ ~ ~ #piertotum_locomotor:footsteps/bit_10 run scoreboard players add #surface pi.camera.work 1024
execute if score #surface pi.camera.work matches 0 run return 0
execute store result storage piertotum_locomotor:footsteps step.index int 1 run scoreboard players get #surface pi.camera.work
function piertotum_locomotor:private/footsteps/resolve with storage piertotum_locomotor:footsteps step
