execute if entity @s[type=minecraft:item] run data modify entity @s Motion set value [0d,0d,0d]
execute if entity @s[type=minecraft:item_display] run function hpww:main/spells/function/expelliarmus/function/disarmed_wand/spin

# Lift gently, accelerate in small collision-checked steps, then slow down near the caster.
execute if score @s hpww.accio.age matches 1..4 positioned ~ ~0.12 ~ if block ~ ~ ~ #bs.hitbox:can_pass_through run tp @s ~ ~ ~
execute at @s run function hpww:main/spells/function/accio/function/flight_step
execute if entity @s[tag=hpww.accio.flying] at @s run function hpww:main/spells/function/accio/function/flight_step
execute if entity @s[tag=hpww.accio.flying] if score @s hpww.accio.age matches 3.. at @s unless entity @a[tag=hpww.accio.receiver,distance=..3] run function hpww:main/spells/function/accio/function/flight_step
execute if entity @s[tag=hpww.accio.flying] if score @s hpww.accio.age matches 5.. at @s unless entity @a[tag=hpww.accio.receiver,distance=..3] run function hpww:main/spells/function/accio/function/flight_step
execute if entity @s[tag=hpww.accio.flying] if score @s hpww.accio.age matches 7.. at @s unless entity @a[tag=hpww.accio.receiver,distance=..3] run function hpww:main/spells/function/accio/function/flight_step
