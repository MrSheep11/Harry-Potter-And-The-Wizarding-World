execute if entity @s[tag=hpww.aim.viewer] run data remove entity @e[type=minecraft:marker,tag=hpww.aim.current,distance=..0.01,limit=1] data.aim_target
posteffect remove @s hpww:aim
tag @s remove hpww.aim.outline
