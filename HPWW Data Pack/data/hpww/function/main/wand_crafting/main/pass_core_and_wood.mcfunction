# Runs as and at the wand crafting table marker.
execute unless entity @a[distance=..2.5,limit=1] run return fail
data modify storage hpww:wand_crafting ingredients set value {}
execute if items entity @e[type=item,distance=..0.5] contents minecraft:repeating_command_block[count=1,minecraft:custom_data~{wand_core:"dragon_heartstring"}] run data modify storage hpww:wand_crafting ingredients merge value {core_type:"dragon_heartstring",core_item:"minecraft:repeating_command_block"}
execute if items entity @e[type=item,distance=..0.5] contents minecraft:command_block[count=1,minecraft:custom_data~{wand_core:"phoenix_feather"}] run data modify storage hpww:wand_crafting ingredients merge value {core_type:"phoenix_feather",core_item:"minecraft:command_block"}
execute if items entity @e[type=item,distance=..0.5] contents minecraft:chain_command_block[count=1,minecraft:custom_data~{wand_core:"unicorn_hair"}] run data modify storage hpww:wand_crafting ingredients merge value {core_type:"unicorn_hair",core_item:"minecraft:chain_command_block"}
execute unless data storage hpww:wand_crafting ingredients.core_type run return fail

# Let the nearest supported piece of wood take priority.
execute as @e[type=item,distance=..0.5,sort=furthest] if items entity @s contents *[count=1] run function hpww:main/wand_crafting/main/detect_wood
execute unless data storage hpww:wand_crafting ingredients.wood_type run return fail

data remove storage pdb:main in
function pdb:get_me
data modify storage pdb:main in set from storage pdb:main out
data modify storage pdb:main in.wand_crafting set from storage hpww:wand_crafting ingredients
function pdb:save_me
function hpww:main/wand_crafting/main/craft with storage pdb:main in.wand_crafting
