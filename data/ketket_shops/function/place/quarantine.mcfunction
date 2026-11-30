# Leave ambiguous or already occupied frames in the world.
tag @e[tag=ps.frame_pending,distance=0..] add ps.frame_unresolved
tag @e[tag=ps.frame_pending,distance=0..] remove ps.frame_pending
