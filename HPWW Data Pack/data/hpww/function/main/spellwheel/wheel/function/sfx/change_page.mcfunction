# Read the page from the held item, not the player NBT or its hotbar position.
# Settings, exit, and other items leave the current page alone.
execute if items entity @s weapon.mainhand minecraft:music_disc_11[custom_data~{"type":"spell_wheel_page","page":0b}] run return run function hpww:main/spellwheel/wheel/function/sfx/select_page {slot:0,page:1}
execute if items entity @s weapon.mainhand minecraft:music_disc_11[custom_data~{"type":"spell_wheel_page","page":1b}] run return run function hpww:main/spellwheel/wheel/function/sfx/select_page {slot:1,page:2}
execute if items entity @s weapon.mainhand minecraft:music_disc_11[custom_data~{"type":"spell_wheel_page","page":2b}] run return run function hpww:main/spellwheel/wheel/function/sfx/select_page {slot:2,page:3}
execute if items entity @s weapon.mainhand minecraft:music_disc_11[custom_data~{"type":"spell_wheel_page","page":3b}] run return run function hpww:main/spellwheel/wheel/function/sfx/select_page {slot:3,page:4}
execute if items entity @s weapon.mainhand minecraft:music_disc_11[custom_data~{"type":"spell_wheel_page","page":4b}] run return run function hpww:main/spellwheel/wheel/function/sfx/select_page {slot:4,page:5}
execute if items entity @s weapon.mainhand minecraft:music_disc_11[custom_data~{"type":"spell_wheel_page","page":5b}] run return run function hpww:main/spellwheel/wheel/function/sfx/select_page {slot:5,page:6}
execute if items entity @s weapon.mainhand minecraft:music_disc_11[custom_data~{"type":"spell_wheel_page","page":6b}] run return run function hpww:main/spellwheel/wheel/function/sfx/select_page {slot:6,page:7}
