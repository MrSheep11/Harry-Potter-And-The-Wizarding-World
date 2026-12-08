execute unless score #hpww.trail.contact spell_trail_motion matches 0 run return 0
scoreboard players operation #hpww.trail.entry spell_trail_motion = $raycast.entry_distance bs.lambda
scoreboard players operation #hpww.trail.face spell_trail_motion = $raycast.hit_face bs.lambda
scoreboard players set #hpww.trail.contact spell_trail_motion 2
