execute store success score #hpww.trail.basic_damage spell_trail_motion run damage @s 3
execute if score #hpww.trail.basic_damage spell_trail_motion matches 1 run function hpww:main/spells/function/basic_cast/run_hit_sfx with storage hpww:trail_storage out
execute if entity @s[tag=levioso_active] run scoreboard players add @s levioso_spell_active.hit_count 1
execute rotated ~ 0 run function hpww:main/spells/function/basic_cast/apply_hit_motion
