# All seven wheel pages show the same wand. Only rebuild its visible copy on a change.
execute unless score @s pi.hand.kind = #held pi.rig.work run function piertotum_locomotor:private/hand/copy_item
execute if score #held pi.rig.work matches 0 run item replace entity @s container.0 from entity @a[tag=piertotum.rig_runner,limit=1] weapon.mainhand
execute if score #hand_dirty pi.rig.work matches 1 run function piertotum_locomotor:private/hand/apply_pose with storage piertotum_locomotor:rig held
