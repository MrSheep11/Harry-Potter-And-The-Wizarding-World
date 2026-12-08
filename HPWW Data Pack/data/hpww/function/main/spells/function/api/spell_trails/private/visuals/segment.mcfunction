$data modify storage hpww:trail_runtime motion.length set value $(length)
execute store result score #hpww.trail.visual_step spell_trail_motion run data get storage hpww:trail_runtime motion.length 1000
execute if score #hpww.trail.visual_step spell_trail_motion matches ..799 run return run function hpww:main/spells/function/api/spell_trails/private/visuals/head with storage hpww:trail_runtime motion
execute store result storage hpww:trail_runtime motion.first double .001 run scoreboard players operation #hpww.trail.visual_step spell_trail_motion /= #hpww.trail.three spell_trail_motion
execute store result storage hpww:trail_runtime motion.second double .001 run scoreboard players operation #hpww.trail.visual_step spell_trail_motion += #hpww.trail.visual_step spell_trail_motion
function hpww:main/spells/function/api/spell_trails/private/visuals/gap with storage hpww:trail_runtime motion
function hpww:main/spells/function/api/spell_trails/private/visuals/head with storage hpww:trail_runtime motion
