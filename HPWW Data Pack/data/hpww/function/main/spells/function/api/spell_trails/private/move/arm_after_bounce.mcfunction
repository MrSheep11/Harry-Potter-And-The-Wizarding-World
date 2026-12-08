# A reflection can return to the caster during this very sweep.
tag @s add hpww.trail.owner_armed
$execute as $(owner) run tag @s remove hpww.trail.caster
