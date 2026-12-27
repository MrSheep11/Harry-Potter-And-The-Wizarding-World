# Resolve models once per equip or repair without modifying the saved hotbar.
execute unless score @s SpellWheelStatus matches 1 run return fail
function pdb:get_me_cached
execute unless data storage pdb:main out.hotbar run return fail
execute unless data storage pdb:main out.wands.first_open.data.wand_wood run return fail
execute unless data storage pdb:main out.wands.first_open.data.wand_core run return fail
data modify storage hpww:spell_wheel_items args set from storage pdb:main out.wands.first_open.data
execute unless data storage hpww:spell_wheel_items args.lore run data modify storage hpww:spell_wheel_items args.lore set value []
data merge storage hpww:spell_wheel_items {args:{wand_namespace:"wands",field_guide_model:"hpww_items:field_guide",exit_model:"hpww:exit_wheel_button"}}
execute if score @s piertotum_locomotor.config.player_animations_enabled matches 1 if score @s piertotum_locomotor.rig_active matches 1 run data merge storage hpww:spell_wheel_items {args:{wand_namespace:"wands_invisible",field_guide_model:"wands_invisible:field_guide",exit_model:"wands_invisible:exit_wheel_button"}}
return 1
