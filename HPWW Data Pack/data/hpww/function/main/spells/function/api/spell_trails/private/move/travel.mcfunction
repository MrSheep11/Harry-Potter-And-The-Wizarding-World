# Sample the traveled segment, never draw past the hit or spawn a particle anchor.
$execute if entity @a[distance=..64,limit=1] run function hpww:main/spells/function/api/spell_trails/private/visuals/segment {length:$(length)}
$tp @s ^ ^ ^$(length)
