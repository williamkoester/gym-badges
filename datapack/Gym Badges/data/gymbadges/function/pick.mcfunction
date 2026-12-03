# ===== GYM LIST (part 1 of 2) =====
# One line per gym:  number  ->  leader tag  ->  badge
# Gives the badge if the leader typed that gym's number and leads that gym.
execute if score @s givebadge matches 1 if entity @s[tag=gym.ember] run return run function gymbadges:award {badge:"ember"}
execute if score @s givebadge matches 2 if entity @s[tag=gym.tide] run return run function gymbadges:award {badge:"tide"}

# No match: show the leader a clickable list of their gyms.
function gymbadges:menu
