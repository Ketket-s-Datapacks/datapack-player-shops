# These direction tags were used by the old placement detectors.
kill @e[type=minecraft:marker,tag=detector,tag=north,limit=1024]
kill @e[type=minecraft:marker,tag=detector,tag=east,limit=1024]
kill @e[type=minecraft:marker,tag=detector,tag=south,limit=1024]
kill @e[type=minecraft:marker,tag=detector,tag=west,limit=1024]
kill @e[type=minecraft:marker,tag=sumshop,limit=1024]
schedule function ketket_placement:cleanup_detectors 1s replace
