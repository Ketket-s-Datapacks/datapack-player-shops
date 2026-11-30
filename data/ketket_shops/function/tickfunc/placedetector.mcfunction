scoreboard players set #legacy_placed ps.frame_place 0
execute as @s[y_rotation=136..225] at @s run function ketket_shops:tickfunc/direction/north
execute as @s[y_rotation=-134..-45] at @s run function ketket_shops:tickfunc/direction/east
execute as @s[y_rotation=-44..44] at @s run function ketket_shops:tickfunc/direction/south
execute as @s[y_rotation=45..135] at @s run function ketket_shops:tickfunc/direction/west
execute at @e[type=marker,tag=detector,distance=..7,sort=nearest] unless score #legacy_placed ps.frame_place matches 1 run function ketket_shops:tickfunc/markerfunc
kill @e[type=marker,tag=detector,distance=..7]
