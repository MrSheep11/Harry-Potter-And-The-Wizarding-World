$execute unless data storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(spell)"}] run return 0
$data modify storage hpww:cooldown_api work.entry set from storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(spell)"}]
return 1
