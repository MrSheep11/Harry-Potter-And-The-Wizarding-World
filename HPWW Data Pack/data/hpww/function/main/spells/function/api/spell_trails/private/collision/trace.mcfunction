# Selectors with dx/dy/dz query bounding-box overlap, not distance from entity feet.
# Empty common-speed paths can skip the entity part of Bookshelf entirely.
execute if score #hpww.trail.left spell_trail_motion matches ..3000 positioned ~-3.01 ~-3.01 ~-3.01 if entity @e[dx=5.02,dy=5.02,dz=5.02,type=!#hpww:spell_trail_ignored,tag=!hpww.trail.caster,tag=!piertotum.camera_player,predicate=!hpww:spell_trails/ignore_entity,limit=1] at @s run return run function hpww:main/spells/function/api/spell_trails/private/collision/with_entities with storage hpww:trail_runtime trace
execute if score #hpww.trail.left spell_trail_motion matches 3001.. run return run function hpww:main/spells/function/api/spell_trails/private/collision/with_entities with storage hpww:trail_runtime trace
execute if score #hpww.trail.left spell_trail_motion matches 0 run return 0
$function #bs.raycast:run {with:{max_distance:$(length),blocks:"function #bs.hitbox:callback/get_block_collision",entities:false,ignored_blocks:"#hpww:spell_trail_passable",on_targeted_block:"function hpww:main/spells/function/api/spell_trails/private/collision/capture_block"}}
