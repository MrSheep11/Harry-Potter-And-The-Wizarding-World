tag @s remove piertotum.cast_runner
$function $(function)
# Only newly launched trails at the body need convergence; sustained effects skip the raycast.
execute anchored eyes positioned ^ ^ ^ anchored feet if entity @e[type=minecraft:marker,tag=hpww.trail,tag=!piertotum.aimed,distance=..0.1,limit=1] run function piertotum_locomotor:private/casting/aim
return 1
