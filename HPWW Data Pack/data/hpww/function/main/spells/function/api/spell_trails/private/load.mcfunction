scoreboard objectives add spell_trail_life_ticks dummy
scoreboard objectives add spell_trail_motion dummy
scoreboard objectives add spell_trail_speed dummy
scoreboard players set #hpww.trail.zero spell_trail_motion 0
scoreboard players set #hpww.trail.three spell_trail_motion 3
scoreboard players set #hpww.trail.max_speed spell_trail_motion 32000

# Remove the previous backend's currently loaded carriers and loose helpers.
kill @e[type=minecraft:armor_stand,tag=spell_trail]
kill @e[type=minecraft:marker,tag=spell_trail_particle_anchor]
kill @e[type=minecraft:marker,tag=trail_entity_checker,tag=!hpww.trail]
