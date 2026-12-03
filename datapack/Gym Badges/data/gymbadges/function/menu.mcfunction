# ===== GYM LIST (part 2 of 2) =====
# One clickable line per gym. Use the same number as in pick.mcfunction.
tellraw @s {"text":"Which badge do you want to give? Click one:","color":"gold"}
execute if entity @s[tag=gym.ember] run tellraw @s {"text":"  [1] Ember Badge","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger givebadge set 1"},"hoverEvent":{"action":"show_text","contents":"/trigger givebadge set 1"}}
execute if entity @s[tag=gym.tide] run tellraw @s {"text":"  [2] Tide Badge","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger givebadge set 2"},"hoverEvent":{"action":"show_text","contents":"/trigger givebadge set 2"}}
