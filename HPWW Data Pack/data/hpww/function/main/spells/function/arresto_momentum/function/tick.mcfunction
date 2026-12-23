execute at @s run function hpww:main/spells/function/arresto_momentum/function/vfx
execute at @s if score @s hpww.arresto_momentum.effects_life matches 1 run return run function hpww:main/spells/function/arresto_momentum/function/end
scoreboard players remove @s hpww.arresto_momentum.effects_life 1

execute at @s unless block ~ ~-0.01 ~ air run return run function hpww:main/spells/function/arresto_momentum/function/end

