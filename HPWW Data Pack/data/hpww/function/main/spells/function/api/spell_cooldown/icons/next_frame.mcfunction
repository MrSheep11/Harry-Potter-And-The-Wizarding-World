# Invert the stage formula to skip draws until the next possible glyph change.
scoreboard players operation #cd.next cooldown_api = #cd.stage cooldown_api
scoreboard players operation #cd.next cooldown_api *= #cd.span cooldown_api
scoreboard players add #cd.next cooldown_api 24
scoreboard players operation #cd.next cooldown_api /= #25 cooldown_api
scoreboard players operation #cd.next cooldown_api -= #cd.elapsed cooldown_api
scoreboard players operation #cd.next cooldown_api > #1 cooldown_api
scoreboard players operation #cd.delay cooldown_api < #cd.next cooldown_api
