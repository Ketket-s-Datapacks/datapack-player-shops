function ketket_shops:place/quarantine

##> click checkers
execute as @e[tag=playershop,tag=main,type=interaction] at @s run function ketket_shops:tickshop

##> fixers
execute as @a[nbt={Inventory:[{components:{"minecraft:custom_data":{ketket_shop:1b}}}]}] run function ketket_shops:menu/guicleaner


execute as @e[nbt={Item:{components:{"minecraft:custom_data":{ketket_shop:1b}}}},type=item] at @s run kill @s
execute as @e[type=player,scores={Sneaking_ps=1..}] run scoreboard players set @s Sneaking_ps 0

execute as @a[scores={ps.convert=1..}] run function ketket_shops:legacy/convert
scoreboard players enable @a ps.convert
tag @a[tag=ps.legacy_notice,predicate=!ketket_shops:legacy/held_item] remove ps.legacy_notice
execute as @a[tag=!ps.legacy_notice,predicate=ketket_shops:legacy/held_item] run function ketket_shops:legacy/notify
