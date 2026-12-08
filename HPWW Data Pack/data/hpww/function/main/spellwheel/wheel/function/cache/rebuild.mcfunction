# Rebuild the cached page data stored in each player's PDB storage.
execute unless score @s hpww.cd.owner matches 1.. run function hpww:main/spells/function/api/spell_cooldown/state/init_owner
data remove storage pdb:main in
data remove storage pdb:main out
function pdb:get_me_cached
data modify storage pdb:main in set from storage pdb:main out
data modify storage pdb:main in.spell_wheel_cache set value {}

data modify storage hpww:spell_wheel_cache_context copy_page set value {page:1}
function hpww:main/spellwheel/wheel/function/cache/copy_page with storage hpww:spell_wheel_cache_context copy_page
data modify storage hpww:spell_wheel_cache_context copy_page set value {page:2}
function hpww:main/spellwheel/wheel/function/cache/copy_page with storage hpww:spell_wheel_cache_context copy_page
data modify storage hpww:spell_wheel_cache_context copy_page set value {page:3}
function hpww:main/spellwheel/wheel/function/cache/copy_page with storage hpww:spell_wheel_cache_context copy_page
data modify storage hpww:spell_wheel_cache_context copy_page set value {page:4}
function hpww:main/spellwheel/wheel/function/cache/copy_page with storage hpww:spell_wheel_cache_context copy_page
data modify storage hpww:spell_wheel_cache_context copy_page set value {page:5}
function hpww:main/spellwheel/wheel/function/cache/copy_page with storage hpww:spell_wheel_cache_context copy_page
data modify storage hpww:spell_wheel_cache_context copy_page set value {page:6}
function hpww:main/spellwheel/wheel/function/cache/copy_page with storage hpww:spell_wheel_cache_context copy_page
data modify storage hpww:spell_wheel_cache_context copy_page set value {page:7}
function hpww:main/spellwheel/wheel/function/cache/copy_page with storage hpww:spell_wheel_cache_context copy_page

execute store result storage hpww:spell_wheel_cache_context owner.owner int 1 run scoreboard players get @s hpww.cd.owner
function hpww:main/spellwheel/wheel/function/cache/store_render with storage hpww:spell_wheel_cache_context owner
function pdb:save_me
scoreboard players set @s spell_wheel_cache_dirty 0
