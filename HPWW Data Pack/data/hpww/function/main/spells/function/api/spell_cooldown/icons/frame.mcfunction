# Linear progress with frame 1 at the start and frame 26 on the last live tick.
execute store result score #cd.span cooldown_api run data get storage hpww:cooldown_api work.entry.duration
scoreboard players operation #cd.elapsed cooldown_api = #cd.span cooldown_api
scoreboard players operation #cd.elapsed cooldown_api -= #cd.left cooldown_api
scoreboard players remove #cd.span cooldown_api 1
scoreboard players operation #cd.span cooldown_api > #1 cooldown_api

scoreboard players operation #cd.stage cooldown_api = #cd.elapsed cooldown_api
scoreboard players operation #cd.stage cooldown_api > #0 cooldown_api
scoreboard players operation #cd.stage cooldown_api *= #25 cooldown_api
scoreboard players operation #cd.stage cooldown_api /= #cd.span cooldown_api
execute store result storage hpww:spell_wheel_runtime frame.stage int 1 run scoreboard players add #cd.stage cooldown_api 1

# If held indefinitely, or past the next regular redraw, there is no early frame to schedule.
execute if score #cd.wait cooldown_api matches ..-1 run return 0
execute if score #cd.wait cooldown_api >= #cd.redraw cooldown_api run return 0
scoreboard players operation #cd.delay cooldown_api = #cd.left cooldown_api
execute if score #cd.stage cooldown_api matches ..25 run function hpww:main/spells/function/api/spell_cooldown/icons/next_frame
scoreboard players operation #cd.delay cooldown_api += #cd.wait cooldown_api
scoreboard players operation #cd.redraw cooldown_api < #cd.delay cooldown_api
