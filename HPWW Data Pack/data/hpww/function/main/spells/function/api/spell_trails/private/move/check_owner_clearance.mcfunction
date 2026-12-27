scoreboard players set #hpww.trail.owner_overlap spell_trail_motion 0
$execute as $(owner) if function #bs.hitbox:is_in_entity run scoreboard players set #hpww.trail.owner_overlap spell_trail_motion 1
execute if score #hpww.trail.owner_overlap spell_trail_motion matches 0 run tag @s add hpww.trail.owner_armed
