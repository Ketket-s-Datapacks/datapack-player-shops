tag @s add ps.legacy_notice
tellraw @s [{"text":"This item is from an older version of Player Shops. Use ","color":"yellow"},{"text":"/trigger ps.convert","color":"aqua","click_event":{"action":"suggest_command","command":"/trigger ps.convert"}},{"text":" to update it.","color":"yellow"}]
