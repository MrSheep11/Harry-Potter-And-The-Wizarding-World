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

## Player display

Set `/scoreboard players set @s piertotum_locomotor.config.player_animations_enabled 1` and open the wheel. Set it to 0 or close the wheel to stop. The display follows the player, who controls movement and takes damage normally. The head uses SPD channel 16 (Y offset -16384) for camera-local hiding within 0.6 blocks. Use the matching resource pack.
