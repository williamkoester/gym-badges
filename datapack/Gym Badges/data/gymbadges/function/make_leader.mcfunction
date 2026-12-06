# Admin helper:  /function gymbadges:make_leader {player:"Alex", gym:"jungle"}
# Run it again with another gym to make someone the leader of several gyms.
$tag $(player) add gymleader
$tag $(player) add gym.$(gym)
$tellraw $(player) [{"text":"You are now the leader of the ","color":"gold"},{"text":"$(gym)","color":"yellow"},{"text":" gym! Stand next to a challenger who beat you and type /trigger givebadge","color":"gold"}]
