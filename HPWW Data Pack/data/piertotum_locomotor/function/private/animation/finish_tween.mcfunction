# A zero-tick tween snaps now; AJ restores its usual frame interpolation next tick.
execute if score @s aj.tween_duration matches 0 run scoreboard players set @s aj.tween_duration 1
return 1
