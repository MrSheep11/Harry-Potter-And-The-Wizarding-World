# Do not replace gear equipped while the wheel was open. Retry missing slots on a timer.
$execute if data storage piertotum_locomotor:armor players."$(plain)".head unless items entity @s armor.head * summon minecraft:item_display run function piertotum_locomotor:private/armor/restore_slot {player:"$(plain)",slot:"head"}
$execute if data storage piertotum_locomotor:armor players."$(plain)".chest unless items entity @s armor.chest * summon minecraft:item_display run function piertotum_locomotor:private/armor/restore_slot {player:"$(plain)",slot:"chest"}
$execute if data storage piertotum_locomotor:armor players."$(plain)".legs unless items entity @s armor.legs * summon minecraft:item_display run function piertotum_locomotor:private/armor/restore_slot {player:"$(plain)",slot:"legs"}
$execute if data storage piertotum_locomotor:armor players."$(plain)".feet unless items entity @s armor.feet * summon minecraft:item_display run function piertotum_locomotor:private/armor/restore_slot {player:"$(plain)",slot:"feet"}
$execute if data storage piertotum_locomotor:armor players."$(plain)" store result score #remaining pi.camera.work run data get storage piertotum_locomotor:armor players."$(plain)"
$execute if data storage piertotum_locomotor:armor players."$(plain)" if score #remaining pi.camera.work matches 1.. run return run function piertotum_locomotor:private/armor/pending
$data remove storage piertotum_locomotor:armor players."$(plain)"
tag @s remove piertotum.armor_saved
tag @s remove piertotum.armor_pending
