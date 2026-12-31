#Replace this player's previous Lumos lights.
function hpww:main/spells/function/lumos/remove_owned_lights

#Summon markers for this active Lumos source.
execute if items entity @s weapon.* minecraft:music_disc_11[custom_data~{cannot_be_dropped:1b}] positioned ~ ~1 ~ run return run function hpww:main/spells/function/lumos/summon_markers
execute if items entity @s weapon.* minecraft:music_disc_11[custom_data~{wand:1b}] positioned ~ ~1 ~ run return run function hpww:main/spells/function/lumos/summon_markers
execute if items entity @s weapon.* #hpww:lumos_emitter positioned ~ ~1 ~ run function hpww:main/spells/function/lumos/summon_markers
