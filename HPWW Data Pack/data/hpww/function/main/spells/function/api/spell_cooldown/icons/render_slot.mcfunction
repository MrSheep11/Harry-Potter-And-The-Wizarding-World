$data modify storage hpww:cooldown_api work.entry set from storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(spell)"}]
$execute if data storage hpww:cooldown_api work.entry.selection.constant run return run data modify storage hpww:spell_wheel_runtime draw.slot_$(slot) set from storage hpww:gobal_spell_data "$(spell)".Keys.Selected
scoreboard players set #cd.flash cooldown_api 0
execute if data storage hpww:cooldown_api work.entry.selection.until run function hpww:main/spells/function/api/spell_cooldown/icons/flash_remaining
$execute if score #cd.flash cooldown_api matches 1.. run return run data modify storage hpww:spell_wheel_runtime draw.slot_$(slot) set from storage hpww:gobal_spell_data "$(spell)".Keys.Selected

function hpww:main/spells/function/api/spell_cooldown/state/remaining
$execute if score #cd.left cooldown_api matches ..0 unless data storage hpww:cooldown_api work.entry.pause run function hpww:main/spells/function/api/spell_cooldown/state/remove {owner:$(owner),spell:"$(spell)"}
execute if score #cd.left cooldown_api matches ..0 run return 0
$data modify storage hpww:spell_wheel_runtime frame set value {spell:"$(spell)",slot:$(slot)}
function hpww:main/spells/function/api/spell_cooldown/icons/frame
function hpww:main/spells/function/api/spell_cooldown/icons/put_frame with storage hpww:spell_wheel_runtime frame
