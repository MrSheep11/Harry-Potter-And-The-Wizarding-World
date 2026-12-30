scoreboard players add @s hpww.accio.age 1
execute if score @s hpww.accio.age matches 101.. run return run function hpww:main/spells/function/accio/function/finish_flight

# Find the original caster in this dimension. The tag only lives for this tick's movement.
scoreboard players operation #flight hpww.accio.owner = @s hpww.accio.owner
execute as @a[distance=..48] if score @s hpww.cd.owner = #flight hpww.accio.owner run tag @s add hpww.accio.receiver
execute unless entity @a[tag=hpww.accio.receiver,distance=..48] run return run function hpww:main/spells/function/accio/function/finish_flight
function hpww:main/spells/function/accio/function/move_target
tag @a[tag=hpww.accio.receiver] remove hpww.accio.receiver
