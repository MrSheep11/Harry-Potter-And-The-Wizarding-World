# Bookshelf can report a block and an entity at the same distance. Keep the block.
execute unless score #hpww.trail.contact spell_trail_motion matches 0 run return 0
scoreboard players operation #hpww.trail.entry spell_trail_motion = $raycast.entry_distance bs.lambda
function mcfentitymap:internal/uuid/get_uuid
data modify storage hpww:trail_runtime contact.target set from storage uuid:out plain
execute if data storage hpww:trail_runtime contact.target run return run scoreboard players set #hpww.trail.contact spell_trail_motion 1
scoreboard players set #hpww.trail.contact spell_trail_motion 3
