$data modify storage hpww:cooldown_api work.entry set from storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(spell)"}]
function hpww:main/spells/function/api/spell_cooldown/state/remaining
$execute if score #cd.left cooldown_api matches ..0 unless data storage hpww:cooldown_api work.entry.pause unless data storage hpww:cooldown_api work.entry.selection run function hpww:main/spells/function/api/spell_cooldown/state/remove {owner:$(owner),spell:"$(spell)"}
execute if score #cd.left cooldown_api matches ..0 run return 0
scoreboard players set @s protego_spell_wheel_value 5
data modify storage hpww:spell_wheel_runtime draw.protego_value set value 5
execute if score #cd.wait cooldown_api matches ..-1 run return 0
scoreboard players operation #cd.left cooldown_api += #cd.wait cooldown_api
scoreboard players operation #cd.redraw cooldown_api < #cd.left cooldown_api
