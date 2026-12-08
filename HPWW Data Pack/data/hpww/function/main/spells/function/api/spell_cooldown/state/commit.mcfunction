# Only explicit state changes, migration, and expiration cleanup write here.
$execute if data storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(spell)"}] run return run data modify storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(spell)"}] set from storage hpww:cooldown_api work.entry
$execute unless data storage hpww:cooldown_state players.p$(owner).spells run data modify storage hpww:cooldown_state players.p$(owner).spells set value []
$data modify storage hpww:cooldown_state players.p$(owner).spells append from storage hpww:cooldown_api work.entry
