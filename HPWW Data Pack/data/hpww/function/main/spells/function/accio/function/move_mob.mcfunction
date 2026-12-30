# Set a velocity and let Minecraft resolve collisions against the mob's actual hitbox.
data modify storage player_motion:math strength set value 0.44d
execute if score @s hpww.accio.age matches 3.. run data modify storage player_motion:math strength set value 0.78d
execute if score @s hpww.accio.age matches 6.. run data modify storage player_motion:math strength set value 1.16d
execute if entity @a[tag=hpww.accio.receiver,distance=..4] run data modify storage player_motion:math strength set value 0.32d

# Aim above the caster's feet. Move the command origin down before computing pitch.
execute positioned ~ ~-0.65 ~ facing entity @a[tag=hpww.accio.receiver,limit=1] feet as d4bd74a7-4e82-4a07-8850-dfc4d89f9e2f in minecraft:overworld positioned 0.0 0.0 0.0 run function player_motion:internal/math/looking_to_xyz with storage player_motion:math
data modify entity @s Motion set from storage player_motion:math motion
# A short lift starts the pull. Give it another small lift if it skims the ground.
execute unless block ~ ~-0.50 ~ #bs.hitbox:can_pass_through run data modify entity @s Motion[1] set value 0.20d
execute if score @s hpww.accio.age matches 1..4 run data modify entity @s Motion[1] set value 0.23d
