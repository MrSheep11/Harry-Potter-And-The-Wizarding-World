# Legacy games have no air drag attribute. Use an owned modifier so release preserves other effects.
execute as @e[tag=levioso_active] run attribute @s minecraft:movement_speed modifier add hpww:levioso_freeze -1 add_multiplied_total
