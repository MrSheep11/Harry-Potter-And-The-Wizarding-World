# Only a binding edit or a missing version of the cache may touch PDB.
$execute unless data storage hpww:spell_wheel_runtime players.p$(owner) run function hpww:main/spellwheel/wheel/function/cache/rebuild
$execute unless data storage hpww:spell_wheel_runtime players.p$(owner).page_$(page).draw run return 0
$data modify storage hpww:spell_wheel_runtime draw set from storage hpww:spell_wheel_runtime players.p$(owner).page_$(page).draw
execute store result storage hpww:spell_wheel_runtime draw.selected_page_number int 1 run scoreboard players get @s SelectedSlot
scoreboard players set @s protego_spell_wheel_value 4
data modify storage hpww:spell_wheel_runtime draw.protego_value set value 4
$execute if data storage hpww:cooldown_state players.p$(owner).spells[0] run function hpww:main/spellwheel/wheel/function/display/resolve_icons {owner:$(owner),page:$(page)}
data modify storage hpww:spell_wheel_runtime draw.output set value "title @s actionbar"
execute if data storage hpww:gui_api refresh_base_only run data modify storage hpww:spell_wheel_runtime draw.output set value "data modify storage hpww:gui_api base_actionbar set value"
function hpww:main/spellwheel/wheel/function/display/draw with storage hpww:spell_wheel_runtime draw
