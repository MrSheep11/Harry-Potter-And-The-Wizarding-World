execute if score #aim.probe_moved hpww.api.UUID_Selector matches 1 run return 0
execute at @a[tag=hpww.api.uuid_selector.runner,limit=1] anchored feet rotated ~ 0 run tp @s ^ ^ ^7
tag @s remove hpww.spell_wheel.api.new_probe
tag @s add hpww.aim.updated
scoreboard players set #aim.probe_moved hpww.api.UUID_Selector 1
tag @s add hpww.aim.current
