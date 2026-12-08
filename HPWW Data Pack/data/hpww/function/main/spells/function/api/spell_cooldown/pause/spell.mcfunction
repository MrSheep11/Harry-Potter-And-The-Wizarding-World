$execute unless data storage hpww:gobal_spell_data "$(spell)".Keys run return fail
$execute if score #cd.mode cooldown_api matches 0 unless data storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(spell)"}] run return 0
$function hpww:main/spells/function/api/spell_cooldown/state/select_or_create {owner:$(owner),spell:"$(spell)"}
function hpww:main/spells/function/api/spell_cooldown/state/remaining
scoreboard players operation #cd.left cooldown_api > #0 cooldown_api
function hpww:main/spells/function/api/spell_cooldown/state/stamp
function hpww:main/spells/function/api/spell_cooldown/pause/edit {path:"work.entry.pause"}
$function hpww:main/spells/function/api/spell_cooldown/state/commit {owner:$(owner),spell:"$(spell)"}
function hpww:main/spells/function/api/spell_cooldown/state/mark_display
return 1
