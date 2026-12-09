scoreboard players set @s ps.convert 0
execute if predicate ketket_shops:legacy/held_item run return run function ketket_shops:legacy/convert_held
tellraw @s {"text":"Hold a legacy Shopcase in your main hand.","color":"yellow"}
