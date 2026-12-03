# Lets everyone use /trigger givebadge, and handles it when they do.
scoreboard players enable @a givebadge
execute as @a[scores={givebadge=1..}] at @s run function gymbadges:leader_give
scoreboard players set @a[scores={givebadge=1..}] givebadge 0
