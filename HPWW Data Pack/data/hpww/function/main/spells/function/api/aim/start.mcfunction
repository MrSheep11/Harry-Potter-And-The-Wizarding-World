#summon a probe 7 blocks ahead of the player fixed to the x axis rotation
#check if there is a entity in a 7 block range of the probe
    # if true, if its in a 5 block range of the player then highlight that entity,
    # otherwise highlight the nearest entity to the probe that is not in the 5 block range of the player.

    # this ensures entitys closest to the player infront of them takes aim priority.



execute if score @s SpellWheelStatus matches 1 run function hpww:main/spells/function/api/aim/private/update_player