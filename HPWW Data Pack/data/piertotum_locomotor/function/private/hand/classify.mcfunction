execute if items entity @s weapon.mainhand *[minecraft:custom_data~{type:"spell_wheel_page"}] run return 1
execute if items entity @s weapon.mainhand *[minecraft:item_model="wands_invisible:field_guide"] run return 2
execute if items entity @s weapon.mainhand *[minecraft:item_model="wands_invisible:exit_wheel_button"] run return 3
return 0
