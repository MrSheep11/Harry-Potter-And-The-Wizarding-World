advancement revoke @s only hpww:pages/page_wands_rc
execute unless score @s SpellWheelStatus matches 1 run return 0
# Held use can retry after the main wand is replaced. Wait for six quiet ticks.
execute if score @s hpww.wheel.open_use matches 1.. run return run scoreboard players set @s hpww.wheel.open_use 6
execute if score @s right_click_timer matches 0 run scoreboard players set @s right_click_timer 5

execute unless score @s right_click_advancement_cooldown matches 1.. anchored eyes run scoreboard players add @s right_click_count 1

advancement revoke @s only hpww:pages/rc_cooldown
scoreboard players set @s right_click_advancement_cooldown 2



