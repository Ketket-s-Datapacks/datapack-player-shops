execute if entity @e[type=minecraft:interaction,distance=..0.45] run return 0
execute unless function ketket_shops:shopplace run return 0
setblock ~ ~ ~ minecraft:air
scoreboard players set #legacy_placed ps.frame_place 1
advancement grant @s only ketket_shops:sp_adv_3
return 1
