data modify storage hpww:cooldown_api work.entry set from storage hpww:cooldown_api work.pending[0]
function hpww:main/spells/function/api/spell_cooldown/state/remaining
scoreboard players operation #cd.left cooldown_api > #0 cooldown_api
function hpww:main/spells/function/api/spell_cooldown/state/stamp
execute if score #cd.left cooldown_api matches 1.. run data modify storage hpww:cooldown_api work.settled append from storage hpww:cooldown_api work.entry
execute if score #cd.left cooldown_api matches 0 if data storage hpww:cooldown_api work.entry.pause run data modify storage hpww:cooldown_api work.settled append from storage hpww:cooldown_api work.entry
execute if score #cd.left cooldown_api matches 0 unless data storage hpww:cooldown_api work.entry.pause if data storage hpww:cooldown_api work.entry.selection run data modify storage hpww:cooldown_api work.settled append from storage hpww:cooldown_api work.entry
data remove storage hpww:cooldown_api work.pending[0]
execute if data storage hpww:cooldown_api work.pending[0] run function hpww:main/spells/function/api/spell_cooldown/state/settle_next
