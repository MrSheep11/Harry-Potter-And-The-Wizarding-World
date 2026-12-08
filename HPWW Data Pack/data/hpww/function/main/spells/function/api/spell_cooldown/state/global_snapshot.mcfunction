$execute if data storage hpww:cooldown_state players.p$(owner).pause run return run data modify storage hpww:cooldown_api work.global set from storage hpww:cooldown_state players.p$(owner).pause
execute if data storage hpww:cooldown_api work.global run data remove storage hpww:cooldown_api work.global
