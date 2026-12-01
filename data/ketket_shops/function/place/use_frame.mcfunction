advancement revoke @s only ketket_shops:place/frame
# The block-use advancement can also fire when vanilla has placed no frame.
execute store result score #frames ps.frame_place if entity @e[tag=ps.frame_pending,distance=..7,type=minecraft:item_frame,nbt={data:{shopcase:1b}}]
execute if score #frames ps.frame_place matches 2.. run return run function ketket_shops:place/quarantine
execute unless score #frames ps.frame_place matches 1 run return 0
execute as @e[tag=ps.frame_pending,distance=..7,type=minecraft:item_frame,nbt={data:{shopcase:1b}},limit=1] if data entity @s Item run return run function ketket_shops:place/quarantine
execute as @e[tag=ps.frame_pending,distance=..7,type=minecraft:item_frame,nbt={data:{shopcase:1b}},limit=1] run function ketket_shops:place/read_anchor
scoreboard players set #placed ps.frame_place 0
execute unless entity @e[tag=ps.frame_pending,distance=..7,type=minecraft:item_frame,limit=1,nbt={data:{shopcase:1b},Facing:0b}] store result score #placed ps.frame_place run function ketket_shops:place/at_anchor with storage ketket_shops:frame_placement
kill @e[tag=ps.frame_pending,distance=..7,type=minecraft:item_frame,nbt={data:{shopcase:1b}},limit=1]
execute if score #placed ps.frame_place matches 1 run advancement grant @s only ketket_shops:sp_adv_3
execute if score #placed ps.frame_place matches 0 unless entity @s[gamemode=creative] run function ketket_shops:place/refund
data remove storage ketket_shops:frame_placement x
data remove storage ketket_shops:frame_placement y
data remove storage ketket_shops:frame_placement z
