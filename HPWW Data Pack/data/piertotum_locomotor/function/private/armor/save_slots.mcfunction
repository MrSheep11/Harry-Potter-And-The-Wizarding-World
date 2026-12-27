$execute if data storage piertotum_locomotor:armor players."$(plain)" run return run tag @s add piertotum.armor_saved
$execute if items entity @s armor.head * if data storage piertotum_locomotor:armor snapshot.head.id run function piertotum_locomotor:private/armor/save_slot {player:"$(plain)",slot:"head"}
$execute if items entity @s armor.chest * if data storage piertotum_locomotor:armor snapshot.chest.id run function piertotum_locomotor:private/armor/save_slot {player:"$(plain)",slot:"chest"}
$execute if items entity @s armor.legs * if data storage piertotum_locomotor:armor snapshot.legs.id run function piertotum_locomotor:private/armor/save_slot {player:"$(plain)",slot:"legs"}
$execute if items entity @s armor.feet * if data storage piertotum_locomotor:armor snapshot.feet.id run function piertotum_locomotor:private/armor/save_slot {player:"$(plain)",slot:"feet"}
