# Rebase only the player's existing records before changing their global hold.
$execute unless data storage hpww:cooldown_state players.p$(owner).spells[0] run return 0
$data modify storage hpww:cooldown_api work.pending set from storage hpww:cooldown_state players.p$(owner).spells
data modify storage hpww:cooldown_api work.settled set value []
function hpww:main/spells/function/api/spell_cooldown/state/settle_next
$data modify storage hpww:cooldown_state players.p$(owner).spells set from storage hpww:cooldown_api work.settled
