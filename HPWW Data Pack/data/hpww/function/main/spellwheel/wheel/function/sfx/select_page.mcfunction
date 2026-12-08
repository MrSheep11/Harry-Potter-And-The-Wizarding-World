$execute if score @s SelectedSlot matches $(slot) run return 0
scoreboard players operation @s LastSelectedSlot = @s SelectedSlot
$scoreboard players set @s SelectedSlot $(slot)
$scoreboard players set @s SelectedSlot_icon $(page)

# The scoreboard already holds the per-player page; no PDB copy is needed.
scoreboard players set @s spell_wheel_display_dirty 1
execute at @s run playsound minecraft:item.book.page_turn master @s ~ ~ ~ 1 1
return 1
