tag @e[type=minecraft:marker,tag=hpww.aim.current] remove hpww.aim.current
# Reconcile loaded markers after their owners have had a chance to update them.
tag @e[type=minecraft:marker,tag=hpww.spell_wheel.api.aiming.probe,tag=hpww.aim.updated] remove hpww.aim.updated
execute as @a[scores={SpellWheelStatus=1}] at @s run function hpww:main/spells/function/api/aim/start
kill @e[type=minecraft:marker,tag=hpww.spell_wheel.api.aiming.probe,tag=!hpww.aim.updated]

# Remove only the aim effect when a player closes the wheel or loses the target.
execute as @a[tag=hpww.aim.outline] unless score @s SpellWheelStatus matches 1 run function hpww:main/spells/function/api/aim/private/clear
