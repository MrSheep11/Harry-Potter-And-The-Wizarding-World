# Sample all four corners at the feet and head. Use three levels to cover the standing player hitbox.
execute unless block ~-0.3 ~ ~-0.3 #bs.hitbox:can_pass_through run return fail
execute unless block ~-0.3 ~ ~0.3 #bs.hitbox:can_pass_through run return fail
execute unless block ~0.3 ~ ~-0.3 #bs.hitbox:can_pass_through run return fail
execute unless block ~0.3 ~ ~0.3 #bs.hitbox:can_pass_through run return fail
execute unless block ~-0.3 ~0.9 ~-0.3 #bs.hitbox:can_pass_through run return fail
execute unless block ~-0.3 ~0.9 ~0.3 #bs.hitbox:can_pass_through run return fail
execute unless block ~0.3 ~0.9 ~-0.3 #bs.hitbox:can_pass_through run return fail
execute unless block ~0.3 ~0.9 ~0.3 #bs.hitbox:can_pass_through run return fail
execute unless block ~-0.3 ~1.79 ~-0.3 #bs.hitbox:can_pass_through run return fail
execute unless block ~-0.3 ~1.79 ~0.3 #bs.hitbox:can_pass_through run return fail
execute unless block ~0.3 ~1.79 ~-0.3 #bs.hitbox:can_pass_through run return fail
execute unless block ~0.3 ~1.79 ~0.3 #bs.hitbox:can_pass_through run return fail
return 1
