# Normal cooldowns only need one NBT value and a subtraction.
scoreboard players set #cd.wait cooldown_api 0
execute store result score #cd.left cooldown_api run data get storage hpww:cooldown_api work.entry.end
execute if data storage hpww:cooldown_api work.global run return run function hpww:main/spells/function/api/spell_cooldown/state/remaining_held
execute if data storage hpww:cooldown_api work.entry.pause run return run function hpww:main/spells/function/api/spell_cooldown/state/remaining_held
scoreboard players operation #cd.left cooldown_api -= #cd.now cooldown_api
