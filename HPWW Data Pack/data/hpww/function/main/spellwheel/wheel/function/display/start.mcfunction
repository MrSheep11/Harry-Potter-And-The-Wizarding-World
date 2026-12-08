# Refresh once per second when static, well before the actionbar starts fading.
scoreboard players set #cd.redraw cooldown_api 20
execute if score @s SelectedSlot matches 0..6 run function hpww:main/spellwheel/wheel/function/display/prepare_page
# Overlay callers only want the components, not a second display timer update.
execute if data storage hpww:gui_api refresh_base_only run return 1
scoreboard players operation @s spell_wheel_display_timer = #cd.redraw cooldown_api
scoreboard players set @s spell_wheel_display_dirty 0
