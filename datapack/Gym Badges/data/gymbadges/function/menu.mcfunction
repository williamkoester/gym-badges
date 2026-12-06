# ===== GYM LIST (part 2 of 2) =====
# One clickable line per gym. Use the same number as in pick.mcfunction.
tellraw @s {"text":"Which badge do you want to give? Click one:","color":"gold"}
execute if entity @s[tag=gym.jungle] run tellraw @s {"text":"  [3] Jungle Gym Badge","color":"dark_green","clickEvent":{"action":"run_command","value":"/trigger givebadge set 3"},"hoverEvent":{"action":"show_text","contents":"/trigger givebadge set 3"}}
