# ===== GYM LIST (part 1 of 2) =====
# One line per gym:  number  ->  leader tag  ->  badge
# Gives the badge if the leader typed that gym's number and leads that gym.
execute if score @s givebadge matches 3 if entity @s[tag=gym.jungle] run return run function gymbadges:award {badge:"jungle"}

# No match: show the leader a clickable list of their gyms.
function gymbadges:menu
