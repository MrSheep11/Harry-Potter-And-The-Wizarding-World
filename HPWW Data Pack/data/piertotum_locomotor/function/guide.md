# Piertotum Locomotor

## Animation definitions

Edit `animation_definition.mcfunction` and run `/reload`. Each entry under `clips` gives the settings for a named animation:

- `clip`: the exported Animated Java animation ID.
- `tween_ticks`: the blend into the clip, in game ticks. Use `0` for an immediate transition.
- `start_frame`: the zero-based frame that playback starts from. Use a frame inside the clip.

`clips.idle.tween_ticks` controls the blend back to the default pose. `#strafe_left` and `#strafe_right` set the A/D body angles in hundredths of a degree. `#strafe_ticks` controls the turn on press, release and reversal (default 5 ticks; 0 snaps). It does not delay camera or head rotation.

After an Animated Java re-export, check the `piertotum.free_head` exclusions in `player_display/root/on_tick`, the walk and sprint `zzz/frames/0_bones` files, and the two default-pose writers in `player_display/zzz`. A controlled head must keep its own yaw and pitch when the body turns or an animation loops.

## Play a clip

Run as the player whose rig is already linked:

```mcfunction
/function piertotum_locomotor:play {animation:"walk"}
```

The movement controller uses the same API for idle, walk, sprint, and jump. Jump uses the exported `jump` clip when available; until then, `clips.jump.fallback` selects a preset to play in the air. Sneak remains commented out until exported.

## Shoulder camera

The spell wheel starts the camera only when `piertotum_locomotor.config.player_animations_enabled` is `1` and the saddle slot is free. The mannequin drives movement and takes damage for its linked player. Closing the wheel or setting the config to `0` returns the player to the body and removes the temporary rig.

Stay in Minecraft's first-person view for the normal crosshair. The real player rides an empty display on a shoulder arm. Turning uses the current yaw, not a trailing heading. The display interpolates over one game tick. Vanilla dismounts on Shift, so sneaking temporarily uses direct following until release.

The unobstructed view is 3.70 blocks back, 1.07 left, and 0.75 up. The player and the first-person camera share one position. In tight spaces the arm retracts toward the same shoulder, with the body as a last resort. Edit `private/camera/view.mcfunction` to change the samples; each blocked point backs up to the preceding clear point. The seat adds 0.6 to Y to compensate for the rider attachment.

## Controls and equipment

- W recenters the body on a new forward press. Sprint with the sprint key or double-tap W. The mannequin handles collision, drag, gravity and jumping; movement is server-side and cannot reproduce client prediction.
- Armor is saved by player UUID under `piertotum_locomotor:armor players` before removal. The wheel restores it on exit or disable. If a slot is occupied, free it and the saved piece will return on the next one-second retry. Do not delete that storage with armor pending.
- To recover a stuck rig, set `/scoreboard players set @s piertotum_locomotor.config.player_animations_enabled 0`. Close and reopen the wheel after re-enabling it.

## Casting

All four wheel slots use `function piertotum_locomotor:at_cast_origin {function:"namespace:path"}`. It preserves the caster as `@s`, including inventory and cooldowns. With the camera active, relative positions start at the mannequin. An explicit `at @s` inside a spell overrides the origin. Delayed functions need to enter through the same wrapper again.

Trails spawned at the rig's eye with the caster's proxy ID aim at the first surface or hitbox on the camera ray. The ray ignores the caster's body. An empty ray converges 52 blocks out; actual range still comes from the spell. Cover between the rig and the target can stop a shot.

## Private functions

- `rig/`: lifecycle, owner checks, root and joint rotation.
- `camera/`: shoulder clearance, display seat, and sneak fallback.
- `body/` and `movement/`: mannequin health, steering, jump and animation state.
- `hand/`: third-person display, model mapping and bounded arm-pose cache.
- `armor/` and `casting/`: equipment recovery and crosshair targeting.
- `footsteps/`: the 26.4 block list and its 11 matching bit tags in `tags/block/footsteps/`. Keep the table and tags together; each tag encodes one bit of the block's list index.
- `animation/`: named clip playback and tweening.
