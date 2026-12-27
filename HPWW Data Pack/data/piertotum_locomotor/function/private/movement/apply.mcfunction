execute if score #next piertotum_locomotor.movement.state matches 1 run return run function piertotum_locomotor:play {animation:"walk"}
execute if score #next piertotum_locomotor.movement.state matches 2 run return run function piertotum_locomotor:play {animation:"sprint"}
execute if score #next piertotum_locomotor.movement.state matches 3 run return run function piertotum_locomotor:play {animation:"jump"}
# execute if score #next piertotum_locomotor.movement.state matches 4 run return run function piertotum_locomotor:play {animation:"sneak"}
return run function piertotum_locomotor:play {animation:"idle"}
