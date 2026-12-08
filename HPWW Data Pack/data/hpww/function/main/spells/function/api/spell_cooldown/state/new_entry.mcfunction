$data modify storage hpww:cooldown_api work.entry set value {spell:"$(spell)",duration:0}
scoreboard players set #cd.left cooldown_api 0
function hpww:main/spells/function/api/spell_cooldown/state/stamp
