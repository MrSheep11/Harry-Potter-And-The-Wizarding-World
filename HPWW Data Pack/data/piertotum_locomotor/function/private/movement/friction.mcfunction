# Ground acceleration scales by (0.6 / friction)^3 on low-friction blocks.
scoreboard players set #traction pi.camera.work 2295
execute if block ~ ~-0.5 ~ minecraft:blue_ice run scoreboard players set #traction pi.camera.work 2240
execute if block ~ ~-0.5 ~ minecraft:slime_block run scoreboard players set #traction pi.camera.work 4219
scoreboard players operation #speed pi.camera.work *= #traction pi.camera.work
scoreboard players operation #speed pi.camera.work /= #ten_thousand pi.camera.work
