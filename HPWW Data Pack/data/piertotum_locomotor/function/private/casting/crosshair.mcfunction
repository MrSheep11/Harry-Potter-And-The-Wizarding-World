# The Bookshelf callback runs at the hit point. No target entity or loaded destination chunk is needed.
scoreboard players set #focused pi.camera.work 0
function #bs.raycast:run {with:{max_distance:52,blocks:"function #bs.hitbox:callback/get_block_collision",entities:"!piertotum.aim_ignore,tag=!piertotum.camera_player,predicate=!hpww:spell_trails/ignore_entity",ignored_blocks:"#hpww:spell_trail_passable",ignored_entities:"#hpww:spell_trail_ignored",on_entry_point:"function piertotum_locomotor:private/casting/focus"}}
execute if score #focused pi.camera.work matches 0 positioned ^ ^ ^52 run function piertotum_locomotor:private/casting/focus
