# Keep each target linked to the player who cast Accio.
execute unless score @a[tag=hpww.spells.accio.caster,limit=1] hpww.cd.owner matches 1.. run return fail
scoreboard players operation @s hpww.accio.owner = @a[tag=hpww.spells.accio.caster,limit=1] hpww.cd.owner
scoreboard players set @s hpww.accio.age 0
tag @s add hpww.accio.flying
return 1
