# Only the four bindings on the selected page are candidates for animated glyphs.
$execute if data storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(slot_1)"}] run function hpww:main/spells/function/api/spell_cooldown/icons/render_slot {owner:$(owner),spell:"$(slot_1)",slot:1}
$execute if data storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(slot_2)"}] run function hpww:main/spells/function/api/spell_cooldown/icons/render_slot {owner:$(owner),spell:"$(slot_2)",slot:2}
$execute if data storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(slot_3)"}] run function hpww:main/spells/function/api/spell_cooldown/icons/render_slot {owner:$(owner),spell:"$(slot_3)",slot:3}
$execute if data storage hpww:cooldown_state players.p$(owner).spells[{spell:"$(slot_4)"}] run function hpww:main/spells/function/api/spell_cooldown/icons/render_slot {owner:$(owner),spell:"$(slot_4)",slot:4}
$execute if data storage hpww:cooldown_state players.p$(owner).spells[{spell:"protego"}] run function hpww:main/spells/function/api/spell_cooldown/icons/protego_badge {owner:$(owner),spell:"protego"}
