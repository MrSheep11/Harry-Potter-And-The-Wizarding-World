# The sweep already picked this victim. Do not select nearby entities a second time.
execute unless entity @s[tag=levioso_active] run function hpww:main/spells/function/levioso/function/main
