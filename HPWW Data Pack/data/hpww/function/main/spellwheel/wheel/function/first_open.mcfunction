execute unless function hpww:main/spellwheel/wheel/function/give_wands_main run return fail
dialog show @s hpww:spell_wheel_tutorial
scoreboard players set @s HasPreset 1

function hpww:main/spellwheel/wheel/function/save_preset

data remove storage pdb:main in
data remove storage pdb:main out
function pdb:get_me_cached
data modify storage pdb:main in set from storage pdb:main out


data modify storage pdb:main in.spell_wheel_data.spells.page_1.slot_1 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_1.slot_2 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_1.slot_3 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_1.slot_4 set from storage hpww:gobal_spell_data blank

data modify storage pdb:main in.spell_wheel_data.spells.page_2.slot_1 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_2.slot_2 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_2.slot_3 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_2.slot_4 set from storage hpww:gobal_spell_data blank

data modify storage pdb:main in.spell_wheel_data.spells.page_3.slot_1 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_3.slot_2 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_3.slot_3 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_3.slot_4 set from storage hpww:gobal_spell_data blank

data modify storage pdb:main in.spell_wheel_data.spells.page_4.slot_1 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_4.slot_2 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_4.slot_3 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_4.slot_4 set from storage hpww:gobal_spell_data blank

data modify storage pdb:main in.spell_wheel_data.spells.page_5.slot_1 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_5.slot_2 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_5.slot_3 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_5.slot_4 set from storage hpww:gobal_spell_data blank

data modify storage pdb:main in.spell_wheel_data.spells.page_6.slot_1 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_6.slot_2 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_6.slot_3 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_6.slot_4 set from storage hpww:gobal_spell_data blank

data modify storage pdb:main in.spell_wheel_data.spells.page_7.slot_1 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_7.slot_2 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_7.slot_3 set from storage hpww:gobal_spell_data blank
data modify storage pdb:main in.spell_wheel_data.spells.page_7.slot_4 set from storage hpww:gobal_spell_data blank

function pdb:save_me
function hpww:main/spellwheel/wheel/function/cache/queue_refresh
function hpww:main/spellwheel/wheel/function/cache/refresh_if_dirty
