# Existing casts spawn one block above the supplied execution position.
# Pass dynamic_light:true for a Chroma light tinted from color_1, or false for particles only.
execute if score @s lumos_activated matches 1 run function hpww:main/spells/function/lumos/lumos_cooldown
$data modify storage hpww:trail_spawn input set value {owner:"00000000-0000-0000-0000-000000000000",color_1:$(color_1),color_2:$(color_2),trail_color:{particle_colors:{particle_color_1:$(color_1),particle_color_2:$(color_2)}},trail_end_function:{namespace:"$(end_function_namespace)",end_function:"$(end_function)"},trail_life_speed:{life_ticks:$(life_ticks),speed:$(speed)},dynamic_light:$(dynamic_light)}
# Each invocation gets a fresh aim context, including casts with no player owner.
data remove storage hpww:trail_spawn aim
execute if entity @s run function hpww:main/spells/function/api/spell_trails/private/spawn/owner
$execute positioned ~ ~1 ~ anchored feet summon minecraft:marker run function hpww:main/spells/function/api/spell_trails/private/spawn/init {color:"$(color)",speed:$(speed),life:$(life_ticks)}
