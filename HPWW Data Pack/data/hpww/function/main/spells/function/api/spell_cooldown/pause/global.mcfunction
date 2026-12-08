# Old global holds affect elapsed time until every spell has been rebased.
$function hpww:main/spells/function/api/spell_cooldown/state/settle_all {owner:$(owner)}
function hpww:main/spells/function/api/spell_cooldown/pause/edit {path:"work.global"}
$execute if data storage hpww:cooldown_api work.global run data modify storage hpww:cooldown_state players.p$(owner).pause set from storage hpww:cooldown_api work.global
$execute unless data storage hpww:cooldown_api work.global run data remove storage hpww:cooldown_state players.p$(owner).pause
function hpww:main/spells/function/api/spell_cooldown/state/mark_display
return 1
