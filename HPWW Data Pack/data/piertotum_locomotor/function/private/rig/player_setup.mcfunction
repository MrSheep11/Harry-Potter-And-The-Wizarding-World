effect give @s invisibility infinite 1 true
tag @s add piertotum.camera_player
function piertotum_locomotor:private/body/equip_guard
execute if items entity @s armor.* * run function piertotum_locomotor:private/armor/save
