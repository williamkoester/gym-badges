# Runs as a player who typed /trigger givebadge (score 1) or /trigger givebadge set <gym number>.
execute unless entity @s[tag=gymleader] run return run tellraw @s {"text":"Only gym leaders can give badges.","color":"red"}

tag @s add gymbadges.giver
function gymbadges:pick
tag @s remove gymbadges.giver
