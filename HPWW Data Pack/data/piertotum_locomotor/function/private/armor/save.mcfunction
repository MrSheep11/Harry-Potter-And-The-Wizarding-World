# Cache just the four visible armor slots. Never touch saddle, hands or hotbar.
data remove storage uuid:out plain
function mcfentitymap:internal/uuid/get_uuid
execute unless data storage uuid:out plain run return fail
data modify storage piertotum_locomotor:armor snapshot set from entity @s equipment
function piertotum_locomotor:private/armor/save_slots with storage uuid:out
data remove storage piertotum_locomotor:armor snapshot
