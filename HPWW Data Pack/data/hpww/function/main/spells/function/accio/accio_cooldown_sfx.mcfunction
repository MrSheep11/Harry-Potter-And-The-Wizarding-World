function hpww:main/spells/function/api/spell_cooldown/read_cooldown {spell:"accio"}
tellraw @s [{"text":"Accio ","color":"#a187c8"},{"text":"is on cooldown for ","color":"white"},{"score":{"name":"@s","objective":"cooldown_api"},"color":"green"},{"text":"s","color":"green"}]
playsound block.vault.insert_item_fail master @s ~ ~ ~ 1
