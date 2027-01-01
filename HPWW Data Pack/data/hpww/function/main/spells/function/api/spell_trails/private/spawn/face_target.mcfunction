# Aim once from the actual launch point. Subsequent movement and bounces use the trail rotation.
$rotate @s facing entity @e[distance=..16,nbt={UUID:$(target)},limit=1] eyes
