# The normal case needs no player-data lookup.
execute if items entity @s hotbar.0 test_instance_block if items entity @s hotbar.1 test_instance_block if items entity @s hotbar.2 test_instance_block if items entity @s hotbar.3 test_instance_block if items entity @s hotbar.4 test_instance_block if items entity @s hotbar.5 test_instance_block if items entity @s hotbar.6 test_instance_block if items entity @s hotbar.7 test_instance_block if items entity @s hotbar.8 test_instance_block run return 0

execute unless function hpww:main/spellwheel/wheel/function/give_wands/prepare_items run return fail
execute unless items entity @s hotbar.0 test_instance_block run function hpww:main/spellwheel/wheel/function/give_wands/replace/slot_0 with storage hpww:spell_wheel_items args
execute unless items entity @s hotbar.1 test_instance_block run function hpww:main/spellwheel/wheel/function/give_wands/replace/slot_1 with storage hpww:spell_wheel_items args
execute unless items entity @s hotbar.2 test_instance_block run function hpww:main/spellwheel/wheel/function/give_wands/replace/slot_2 with storage hpww:spell_wheel_items args
execute unless items entity @s hotbar.3 test_instance_block run function hpww:main/spellwheel/wheel/function/give_wands/replace/slot_3 with storage hpww:spell_wheel_items args
execute unless items entity @s hotbar.4 test_instance_block run function hpww:main/spellwheel/wheel/function/give_wands/replace/slot_4 with storage hpww:spell_wheel_items args
execute unless items entity @s hotbar.5 test_instance_block run function hpww:main/spellwheel/wheel/function/give_wands/replace/slot_5 with storage hpww:spell_wheel_items args
execute unless items entity @s hotbar.6 test_instance_block run function hpww:main/spellwheel/wheel/function/give_wands/replace/slot_6 with storage hpww:spell_wheel_items args
execute unless items entity @s hotbar.7 test_instance_block run function hpww:main/spellwheel/wheel/function/give_wands/replace/slot_7 with storage hpww:spell_wheel_items args
execute unless items entity @s hotbar.8 test_instance_block run function hpww:main/spellwheel/wheel/function/give_wands/replace/slot_8 with storage hpww:spell_wheel_items args
