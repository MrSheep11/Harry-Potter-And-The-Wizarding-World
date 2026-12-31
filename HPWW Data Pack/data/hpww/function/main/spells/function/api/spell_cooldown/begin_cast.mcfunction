# Like read_cooldown, but a successful cast also ends the caster's other toggles.
# Use only on a cast that passed any non-cooldown requirements.
execute unless entity @s[type=minecraft:player] run return fail
$function hpww:main/spells/function/api/spell_cooldown/read_cooldown {spell:"$(spell)"}
execute if score @s cooldown_api matches 1.. run return 0
function hpww:main/spells/function/api/spell_cooldown/toggle/interrupt with storage hpww:cooldown_api context
# Deactivation callbacks are allowed to read or start their own cooldowns.
scoreboard players set @s cooldown_api 0
# Track successful casts per player. Spell definitions supply the announcement text.
tag @s remove hpww.spell_chat.accio_pending
$data modify storage hpww:spell_chat cast set value {spell:"$(spell)",color:"white",radius:25}
execute store result storage hpww:spell_chat cast.owner int 1 run scoreboard players get @s hpww.cd.owner
function hpww:main/spells/function/api/spell_cooldown/chat/announce with storage hpww:spell_chat cast
return 1
