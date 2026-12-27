# Each sample retreats to the previous safe point. Keep the lateral offset even in close quarters.
execute positioned ^0.38 ^0.06 ^-0.28 unless function piertotum_locomotor:private/camera/check_view positioned ^ ^ ^0.28 run return run function piertotum_locomotor:private/camera/tight_space
execute positioned ^0.65 ^0.17 ^-0.87 unless function piertotum_locomotor:private/camera/check_view positioned ^-0.27 ^-0.11 ^0.59 run return run function piertotum_locomotor:private/camera/move_viewer
execute positioned ^0.83 ^0.30 ^-1.50 unless function piertotum_locomotor:private/camera/check_view positioned ^-0.18 ^-0.13 ^0.63 run return run function piertotum_locomotor:private/camera/move_viewer
execute positioned ^0.95 ^0.46 ^-2.20 unless function piertotum_locomotor:private/camera/check_view positioned ^-0.12 ^-0.16 ^0.70 run return run function piertotum_locomotor:private/camera/move_viewer
execute positioned ^1.02 ^0.60 ^-2.95 unless function piertotum_locomotor:private/camera/check_view positioned ^-0.07 ^-0.14 ^0.75 run return run function piertotum_locomotor:private/camera/move_viewer
execute positioned ^1.07 ^0.75 ^-3.70 unless function piertotum_locomotor:private/camera/check_view positioned ^-0.05 ^-0.15 ^0.75 run return run function piertotum_locomotor:private/camera/move_viewer
execute positioned ^1.07 ^0.75 ^-3.70 run function piertotum_locomotor:private/camera/move_viewer
