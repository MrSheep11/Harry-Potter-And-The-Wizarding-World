# Spell Trails API

`hpww:main/spells/function/api/spell_trails/api/spell_trail_start` keeps the existing macro:

```mcfunction
function hpww:main/spells/function/api/spell_trails/api/spell_trail_start {end_function_namespace:"hpww",end_function:"my_spell/on_trail_end",color_1:[1.0,0.22,0.22],color_2:[1.0,0.45,0.22],speed:2400,life_ticks:20,color:"red"}
```

- Run as the caster with the position and rotation you want. The public entry point spawns one block above the supplied position, as before. Built-in casts account for that offset to start at the caster's eyes.
- `speed:2400` is 2.4 blocks per tick. Speed is capped at 32 blocks per tick, and `life_ticks` controls how long the trail can travel.
- End callbacks execute as the trail marker at its final position, facing the incoming direction. Inside a callback, use the helper below to run only on the exact entity struck, with the same incoming direction:

```mcfunction
function hpww:main/spells/function/api/spell_trails/api/as_hit_entity {function:"hpww:my_spell/on_hit"}
```

The helper does nothing on expiry. During the callback, `hpww:trail_storage out.caster_uuid` is the caster's UUID array when the caster was a player, and `out.hit_entity` is the victim's UUID string only for an actual hit. The API disposes of the marker; callbacks do not need to kill it.

The bundled Bookshelf sweep checks the entire traveled segment against current entity hitboxes and block collision shapes instead of sampling the endpoint. Spectators, small armor stands, dropped loot, and technical entities are excluded. The caster is ignored while the trail leaves their hitbox, but can be hit once the trail clears them or reflects. Walls win a tie and can reflect the remaining movement, with at most four bounces per tick. Protego can absorb another player's trail, but never the shield owner's own trail. This uses server-tick hitbox snapshots, not movement between ticks.

HPWW's modifications to the MPL-licensed bundled Bookshelf code are in `data/bs.raycast/function/record/entity/add.mcfunction` and `data/bs.raycast/function/check/entity/any.mcfunction`. They assign fresh IDs within each ray and prevent a candidate without a hitbox from retaining a stale ID.
