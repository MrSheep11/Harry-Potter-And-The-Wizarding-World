# The player attaches 0.6 blocks below a display's passenger point.
execute if score #sneak pi.camera.work matches 1 run return run function piertotum_locomotor:private/camera/sneak_view
execute on vehicle positioned ~ ~0.6 ~ run return run function piertotum_locomotor:private/camera/move_seat

# First tick or remount after vanilla dismounted the rider.
function piertotum_locomotor:private/camera/remove_seat
execute positioned ~ ~0.6 ~ summon minecraft:item_display run function piertotum_locomotor:private/camera/init_seat
