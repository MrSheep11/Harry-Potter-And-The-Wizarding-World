execute if score @s SpellWheelStatus matches 1 run return fail

execute if score @s levioso_spell_active.timer matches 1.. run advancement revoke @s only hpww:blocks/main_wand/right_click_main_wand
execute if score @s levioso_spell_active.timer matches 1.. run return run tellraw @s ["",{color:"red",text:"You can not enter the spell wheel while charmed with Levioso"}]
execute if score @s SettingsMenuStatus matches 1 run advancement revoke @s only hpww:blocks/main_wand/right_click_main_wand
execute if score @s SettingsMenuStatus matches 1 run return run tellraw @s ["",{color:"red",text:"You can not enter the spell wheel while the 'Field Guide' is open"}]


execute if score @s SettingsMenu.page.spell_wheel matches 1 run advancement revoke @s only hpww:blocks/main_wand/right_click_main_wand
execute if score @s SettingsMenu.page.spell_wheel matches 1 if score @s SettingsMenu.page.spell_wheel matches 1 run return run tellraw @s ["",{color:"red",text:"You can not enter the spell wheel while the 'Field Guide' is open"}]

execute as @a if score @s new_player_storage matches 0 run function pdb:new_player

data remove storage pdb:main in
data remove storage pdb:main out
function pdb:get_me_cached
data modify storage pdb:main in set from storage pdb:main out
# Snapshot the real hotbar before equipping any temporary wheel item.
data modify storage pdb:main in.hotbar set value {}
data modify storage pdb:main in.hotbar.0 set from entity @s Inventory[{Slot:0b}]
data modify storage pdb:main in.hotbar.1 set from entity @s Inventory[{Slot:1b}]
data modify storage pdb:main in.hotbar.2 set from entity @s Inventory[{Slot:2b}]
data modify storage pdb:main in.hotbar.3 set from entity @s Inventory[{Slot:3b}]
data modify storage pdb:main in.hotbar.4 set from entity @s Inventory[{Slot:4b}]
data modify storage pdb:main in.hotbar.5 set from entity @s Inventory[{Slot:5b}]
data modify storage pdb:main in.hotbar.6 set from entity @s Inventory[{Slot:6b}]
data modify storage pdb:main in.hotbar.7 set from entity @s Inventory[{Slot:7b}]
data modify storage pdb:main in.hotbar.8 set from entity @s Inventory[{Slot:8b}]
data remove storage pdb:main in.selected_item
data modify storage pdb:main in.selected_item set from entity @s SelectedItem
data modify storage pdb:main in.wands.first_open.data set value {lore:[]}
data modify storage pdb:main in.wands.first_open.data.lore set from storage pdb:main in.selected_item.components."minecraft:lore"
data modify storage pdb:main in.wands.first_open.data.wand_wood set from storage pdb:main in.selected_item.components."minecraft:custom_data".wand_wood
data modify storage pdb:main in.wands.first_open.data.wand_core set from storage pdb:main in.selected_item.components."minecraft:custom_data".wand_core
execute unless data storage pdb:main in.wands.first_open.data.wand_wood run return run advancement revoke @s only hpww:blocks/main_wand/right_click_main_wand
execute unless data storage pdb:main in.wands.first_open.data.wand_core run return run advancement revoke @s only hpww:blocks/main_wand/right_click_main_wand
function pdb:save_me
function pdb:get_me_cached
execute unless data storage pdb:main out.hotbar run return run advancement revoke @s only hpww:blocks/main_wand/right_click_main_wand

execute unless score @s spell_wheel_tutorial_disabled matches 1 run function hpww:main/spellwheel/wheel/function/save_inventory_line_3

execute unless score @s spell_wheel_tutorial_disabled matches 1 run tellraw @s ["",{click_event:{action:"run_command",command:"/trigger spell_wheel_tutorial_chat set 1"},text:"Click",extra:[{color:"green",text:" HERE "},{color:"white",text:"to learn how to use the Spell Wheel!"}]},"\n",{color:"gray",text:"(click here to disable this message..)",click_event:{action:"run_command",command:"/trigger spell_wheel_tutorial_disable set 1"},hover_event:{action:"show_text",value:["",{text:"Hide this tutorial message for you"}]}}]
scoreboard players set @s SelectedSlot -1
# Discard the main wand's opening click before equipping the wheel items.
scoreboard players set @s hpww.wheel.open_use 6
scoreboard players set @s right_click_timer 0
scoreboard players set @s right_click_count 0
scoreboard players reset @s right_click_advancement_cooldown
scoreboard players set @s SpellWheelStatus 1
scoreboard players set @s spell_wheel_display_dirty 1
scoreboard players set @s spell_wheel_display_timer 0
scoreboard players set @s spell_wheel_maintenance_timer 0
scoreboard players set @s protego_q_lock 0
playsound block.vault.activate master @s ~ ~ ~ 1 1
execute at @s if score @s piertotum_locomotor.config.player_animations_enabled matches 1 unless score @s piertotum_locomotor.rig_active matches 1 run function piertotum_locomotor:private/rig/summon
execute unless score @s HasPreset matches 1 run return run function hpww:main/spellwheel/wheel/function/first_open

function hpww:main/spellwheel/wheel/function/cache/refresh_if_dirty
function hpww:main/spellwheel/wheel/function/give_wands_main
