# The ID and clock survive logouts and /reload. Import only when first needed.
scoreboard players add #cd.next_owner cooldown_api 1
scoreboard players operation @s hpww.cd.owner = #cd.next_owner cooldown_api
scoreboard players add @s hpww.cd.clock 0
execute store result storage hpww:cooldown_api legacy.owner int 1 run scoreboard players get @s hpww.cd.owner
# Anchor the old counters at the start of this clock, not the moment they are read.
scoreboard players set #cd.now cooldown_api 0
function hpww:main/spells/function/api/spell_cooldown/tick/player
