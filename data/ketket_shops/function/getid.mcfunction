execute if score @s unique_shopid matches 0.. run return 0
scoreboard players operation @s unique_shopid = #unique_shopid unique_shopid
scoreboard players add #unique_shopid unique_shopid 1