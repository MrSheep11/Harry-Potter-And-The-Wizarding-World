$execute unless data storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(spell)"}] run return run function hpww:main/spells/function/api/spell_cooldown/state/new_entry {spell:"$(spell)"}
$data modify storage hpww:cooldown_api work.entry set from storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(spell)"}]
