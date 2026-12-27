execute unless entity @s[tag=piertotum.armor_pending] run tellraw @s {text:"Your armor is saved. Free the occupied armor slots to restore it.",color:"yellow"}
tag @s add piertotum.armor_pending
