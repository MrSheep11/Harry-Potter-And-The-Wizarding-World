# Handle a target already overlapping the origin. The swept entry test only considers nonnegative entry distances.
execute if data storage hpww:trail_runtime contact.target run data remove storage hpww:trail_runtime contact.target
execute as @e[dx=0,type=!#hpww:spell_trail_ignored,tag=!hpww.trail.caster,tag=!piertotum.camera_player,predicate=!hpww:spell_trails/ignore_entity,sort=nearest] unless score #hpww.trail.contact spell_trail_motion matches 1 if function #bs.hitbox:is_in_entity run function hpww:main/spells/function/api/spell_trails/private/collision/origin_hit
execute if score #hpww.trail.contact spell_trail_motion matches 1 run return 1
execute if score #hpww.trail.left spell_trail_motion matches 0 run return 0
# The bundled Bookshelf version inlines this selector filter after tag=.
$function #bs.raycast:run {with:{max_distance:$(length),blocks:"function #bs.hitbox:callback/get_block_collision",entities:"!hpww.trail.caster,tag=!piertotum.camera_player,predicate=!hpww:spell_trails/ignore_entity",ignored_blocks:"#hpww:spell_trail_passable",ignored_entities:"#hpww:spell_trail_ignored",on_targeted_entity:"function hpww:main/spells/function/api/spell_trails/private/collision/capture_entity",on_targeted_block:"function hpww:main/spells/function/api/spell_trails/private/collision/capture_block"}}
