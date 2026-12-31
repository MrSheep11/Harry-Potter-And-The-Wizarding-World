# Record even silent casts so they break a consecutive sequence.
$execute if data storage hpww:spell_chat players.p$(owner){last:"$(spell)"} run return 0
$data modify storage hpww:spell_chat players.p$(owner).last set value "$(spell)"
# Accio announces its actual hit from the raycast callback.
execute if data storage hpww:spell_chat cast{spell:"accio"} run return run tag @s add hpww.spell_chat.accio_pending
$execute unless data storage hpww:gobal_spell_data "$(spell)".display_name run return 0
$execute if data storage hpww:gobal_spell_data "$(spell)"{chat_silent:1b} run return 0
$data modify storage hpww:spell_chat cast.name set from storage hpww:gobal_spell_data "$(spell)".display_name
$data modify storage hpww:spell_chat cast.color set from storage hpww:gobal_spell_data "$(spell)".chat_color
$data modify storage hpww:spell_chat cast.radius set from storage hpww:gobal_spell_data "$(spell)".chat_radius
execute at @s run function hpww:main/spells/function/api/spell_cooldown/chat/show with storage hpww:spell_chat cast
