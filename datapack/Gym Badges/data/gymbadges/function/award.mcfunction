# Runs as the leader (tagged gymbadges.giver). Gives $(badge) to the nearest other player within 5 blocks.
execute unless entity @a[tag=!gymbadges.giver,distance=..5] run return run tellraw @s {"text":"Stand within 5 blocks of the challenger and try again.","color":"red"}
$function gymbadges:give {badge:"$(badge)", player:"@p[tag=!gymbadges.giver,distance=..5]"}
tellraw @s {"text":"Badge awarded!","color":"gold"}
