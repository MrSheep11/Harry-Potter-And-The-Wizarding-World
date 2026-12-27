# Prefer a side view when a wall is immediately behind the rig.
execute if function piertotum_locomotor:private/camera/check_view run return run function piertotum_locomotor:private/camera/move_viewer
execute positioned ^-0.38 ^-0.06 ^ run function piertotum_locomotor:private/camera/move_viewer
