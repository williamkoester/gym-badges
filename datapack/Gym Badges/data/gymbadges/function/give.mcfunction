# Give a gym badge. The lore says "Gym Leader: <giver>" and "Awarded to <player>".
#   /function gymbadges:give {badge:"jungle", player:"Steve"}
#   /function gymbadges:give {badge:"jungle", player:"@p"}
# "badge" is the loot table name in data/gymbadges/loot_table/badge/
# Whoever runs this (or the leader using /trigger givebadge) is named as the Gym Leader.
tag @s[type=player] add gymbadges.giver
$execute as $(player) at @s run loot give @s loot gymbadges:badge/$(badge)
$execute as $(player) at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
tag @s remove gymbadges.giver
