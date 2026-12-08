$data modify storage hpww:spell_wheel_runtime bindings set from storage hpww:spell_wheel_runtime players.p$(owner).page_$(page).draw_data
$data modify storage hpww:spell_wheel_runtime bindings.owner set value $(owner)
function hpww:main/spells/function/api/spell_cooldown/icons/render_page with storage hpww:spell_wheel_runtime bindings
