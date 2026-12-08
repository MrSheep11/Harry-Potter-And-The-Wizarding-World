# A solid at the origin wins over a coincident entity.
execute unless block ~ ~ ~ #hpww:spell_trail_passable if function #bs.hitbox:is_in_block_collision run return 0
function hpww:main/spells/function/api/spell_trails/private/collision/capture_entity
execute unless data storage hpww:trail_runtime contact.target run return 0
scoreboard players set #hpww.trail.entry spell_trail_motion 0
scoreboard players set #hpww.trail.contact spell_trail_motion 1
