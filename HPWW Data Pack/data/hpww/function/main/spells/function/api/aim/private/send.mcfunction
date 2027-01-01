# Reserved full-bright trail colours identify normal targets, large bodies and display anchors.
$execute if entity @s[type=minecraft:item_display] run return run particle minecraft:trail{target:$(Pos),color:14774285,duration:2} ~ ~ ~ 0 0 0 0 1 force @a[tag=hpww.aim.viewer,limit=1]
$execute if entity @s[type=minecraft:block_display] run return run particle minecraft:trail{target:$(Pos),color:14774285,duration:2} ~ ~ ~ 0 0 0 0 1 force @a[tag=hpww.aim.viewer,limit=1]
$execute if entity @s[type=minecraft:text_display] run return run particle minecraft:trail{target:$(Pos),color:14774285,duration:2} ~ ~ ~ 0 0 0 0 1 force @a[tag=hpww.aim.viewer,limit=1]
$execute if entity @s[type=#hpww:aim/large_body] run return run particle minecraft:trail{target:$(Pos),color:2746637,duration:2} ~ ~ ~ 0 0 0 0 1 force @a[tag=hpww.aim.viewer,limit=1]
$particle minecraft:trail{target:$(Pos),color:862697,duration:2} ~ ~ ~ 0 0 0 0 1 force @a[tag=hpww.aim.viewer,limit=1]
